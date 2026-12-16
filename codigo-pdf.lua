local function esc(s)
  s = s:gsub("\\_", "_")
  s = s:gsub("_", "\\_")
  return s
end
local function arreglar(el)
  if el.format == "latex" or el.format == "tex" then
    el.text = el.text:gsub("<code>(.-)</code>", function(c) return "\\texttt{" .. esc(c) .. "}" end)
    return el
  end
end
RawBlock = arreglar
RawInline = arreglar
