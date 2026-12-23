module

import VersoSlides
import Aulas.Aula1
import Aulas.Aula2

open VersoSlides

/-- Open Sans e a identidade dos decks anteriores (dama-2026). -/
def customCss : CssFile where
  filename := "custom.css"
  contents := ⟨include_str "static/custom.css"⟩

/-- Config comum aos decks: 16:9, slides alinhados à esquerda, tema claro. -/
def baseConfig : Config := {
  theme       := "white",
  center      := false,
  margin      := 0,
  width       := 1280,
  height      := 720,
  slideNumber := true,
  transition  := "fade",
  extraCss    := #[customCss]
}

/-- O slide de título, como no dama-2026 (layout do deck FROCON 2026 de Leo de
Moura): logo em faixa branca, depois a faixa azul com título, nome e local.
O Verso não emite esse markup, então `main` troca o primeiro slide de quebra
de seção do deck renderizado por este. O primeiro slide de cada
`Aulas/AulaN.lean` tem o mesmo texto e é o que aparece se a troca falhar. -/
def titleSlide (lecture : String) : String :=
  "<section class=\"title-slide\" data-background-gradient=\"" ++
  "linear-gradient(to bottom, #ffffff 0%, #ffffff 25%, transparent 25%), " ++
  "linear-gradient(135deg, #0891b2 5%, #0073A3 55%, #005a80 100%)\">\n" ++
  "  <div class=\"top-area\"><img class=\"logo\" src=\"lean-logo.png\" alt=\"Lean\"></div>\n" ++
  "  <div class=\"title-band\">\n" ++
  "    <h1>Introdução ao Lean: programas, teoremas e provas com IA</h1>\n" ++
  "    <div class=\"meta\"><strong>" ++ lecture ++ "</strong><br>" ++
  "Alexandre Rademaker — FGV/EMAp</div>\n" ++
  "    <div class=\"date\"><a href=\"https://www.sbmac.org.br/comissao-especial-para-matematica-e-inteligencia-artificial/\" class=\"url\">" ++
  "Comissão Especial para Matemática e IA</a> | 2026-2027</div>\n" ++
  "  </div>\n" ++
  "</section>"

/-- Como abre todo slide de quebra de seção no HTML renderizado. -/
def breakOpen : String := "<section data-background-gradient=\""

/-- Troca o primeiro slide de quebra de seção de `html` por `title`. -/
def swapTitleSlide (title html : String) : Except String String :=
  match html.splitOn breakOpen with
  | before :: first :: rest =>
    match first.splitOn "</section>" with
    | _ :: after@(_ :: _) =>
      let tail := "</section>".intercalate after
      .ok (before ++ title ++ tail ++ String.join (rest.map (breakOpen ++ ·)))
    | _ => .error "the first section break has no closing tag"
  | _ => .error "no section break found for the title slide"

/-- Cabeçalho dos slides comuns: o logo seguido de uma linha
(`.slide-header` em `static/custom.css`). -/
def slideHeader (logo alt : String) : String :=
  "<div class=\"slide-header\"><img src=\"" ++ logo ++ "\" alt=\"" ++ alt ++ "\"></div>"

/-- Põe `header` no topo de todo slide comum de `html`: um `<section>` simples
cujo primeiro elemento é o título, `<h2>` (ou `<h3>` num grupo vertical).
Quebras de seção carregam atributos e grupos verticais abrem com um
`<section>` aninhado, então nenhum dos dois é tocado. -/
def insertHeaders (header html : String) : String :=
  match html.splitOn "<section>" with
  | [] => html
  | first :: rest =>
    first ++ String.join (rest.map fun piece =>
      let start := piece.dropWhile Char.isWhitespace
      if start.startsWith "<h2>" || start.startsWith "<h3>" then
        "<section>" ++ header ++ piece
      else "<section>" ++ piece)

/-- Links externos em nova aba, para não navegar para fora do deck durante a
gravação. O Verso emite todo link Markdown como `<a href="…">`; só os
absolutos `http(s)` são tocados. -/
def externalLinksInNewTab (html : String) : String :=
  html.replace "<a href=\"http" "<a target=\"_blank\" rel=\"noopener\" href=\"http"

/-- Renderiza um deck em `_slides/<dir>/` e aplica o pós-processamento. -/
def renderDeck (dir lecture : String) (doc : Verso.Doc.Part Slides) : IO UInt32 := do
  let config := { baseConfig with outputDir := "_slides" / dir }
  let rc ← slidesMain (config := config) (doc := doc)
  if rc != 0 then return rc
  let out := config.outputDir
  IO.FS.writeBinFile (out / "lean-logo.png")
    (← IO.FS.readBinFile "static/images/lean-logo.png")
  -- `include_str` acima só é relido quando este arquivo recompila; uma edição
  -- de CSS sozinha empacotaria uma folha velha. Copia a atual.
  IO.FS.writeFile (out / customCss.filename) (← IO.FS.readFile "static/custom.css")
  let htmlPath := out / "index.html"
  match swapTitleSlide (titleSlide lecture) (← IO.FS.readFile htmlPath) with
  | .ok html =>
    let html := insertHeaders (slideHeader "lean-logo.png" "Lean") html
    IO.FS.writeFile htmlPath (externalLinksInNewTab html)
    return 0
  | .error e => IO.eprintln s!"post-processing ({dir}): {e}"; return 1

public def main : IO UInt32 := do
  let rc ← renderDeck "aula1" "Aula 1: Por que o Lean está nas notícias?"
    (%doc Aulas.Aula1)
  if rc != 0 then return rc
  renderDeck "aula2" "Aula 2: Tipos e termos" (%doc Aulas.Aula2)
