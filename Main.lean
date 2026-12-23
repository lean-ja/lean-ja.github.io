import LeanJa.Home
import LeanJa.Links
import LeanJa.About
import LeanJa.Theme

open Verso Genre Blog Site Syntax

def leanJa : Site := site LeanJa.Home /
  "links" LeanJa.Links
  "about" LeanJa.About
  static "lean_ja.svg" ← "static/lean_ja.svg"
  static "favicon.png" ← "static/favicon.png"
  static "style.css" ← "static/style.css"
  static "toc.js" ← "static/toc.js"
  static "robots.txt" ← "static/robots.txt"
  static "sitemap.xml" ← "static/sitemap.xml"

def main (args : List String) : IO UInt32 :=
  blogMain LeanJa.theme leanJa (options := "--output" :: "public" :: args)
