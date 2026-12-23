import VersoBlog

open Verso Genre Blog Template Output Html
open Lean (Html)

namespace LeanJa

private def navigation : Template := do
  let .page _ _ dirs := (← read).site | return .empty
  let links := dirs.filterMap fun
    | .page name .. => some html%{<a href={name ++ "/"}>{name.capitalize}</a>{" "}}
    | _ => none
  return html%{
    <nav>{links}<a href="https://github.com/lean-ja">Github</a></nav>
  }

private def hero (title : String) : Html := html%{
  <div class="hero">
    <section>
      <img src="lean_ja.svg" alt=""/>
      <h1>{title}</h1>
    </section>
    <a class="explore-more" href="#features">Explore More ⇩</a>
  </div>
}

-- Verso の base 要素はサイトのルートを指すため、目次のリンクにはページのパスも含める。
private partial def tocItems (path : Multi.Path) : Html → Html
  | .seq nodes => .seq (nodes.map (tocItems path))
  | .element "section" _ children => tocItems path children
  | .element "h2" attrs title =>
    match attrs.find? (·.1 == "id") with
    | some (_, id) => html%{<a href={path.relativeLink (some id)}>{title}</a>}
    | none => .empty
  | _ => .empty

private def page : Template := do
  let path ← currentPath
  let title : String ← param "title"
  let content : Html ← param "content"
  let items := tocItems path content
  let toc := if items.isEmpty then Html.empty else html%{
    <aside class="toc"><nav aria-label="目次">{items}</nav></aside>
  }
  let heading := if path.isEmpty then html%{<span id="features"></span>}
                 else html%{<h1>{title}</h1>}
  return html%{
    <main>
      {toc}
      <div class="content">{heading}{content}</div>
    </main>
  }

private def layout : Template := do
  let path ← currentPath
  let title := (path.back?.map fun name => name.capitalize ++ " | ").getD "" ++ "LEAN JA"
  let heading : String ← param "title"
  let banner := if path.isEmpty then hero heading else Html.empty
  return html%{
    <html lang="ja">
      <head>
        <meta charset="UTF-8"/>
        <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no"/>
        <title>{title}</title>
        {← builtinHeader}
        <link rel="icon" type="image/png" href="favicon.png"/>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Alfa+Slab+One&amp;display=swap"/>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Fira+Sans:400,500,600&amp;display=swap"/>
        <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Noto+Sans+JP:wght@400;500;700&amp;display=swap"/>
        <link rel="stylesheet" href="style.css"/>
        <script defer="defer" src="toc.js"></script>
      </head>
      <body class={if path.isEmpty then "home" else "page"}>
        <header>
          <a class="logo" href="./"><img src="lean_ja.svg" alt=""/>LEAN JA</a>
          {← navigation}
        </header>
        {banner}
        {← param "content"}
        <footer><small>Maintained by the lean-ja</small></footer>
      </body>
    </html>
  }

def theme : Theme := { Theme.default with primaryTemplate := layout, pageTemplate := page }

end LeanJa
