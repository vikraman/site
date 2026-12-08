-- collapsible proofs
function Div(el)
  if not el.classes:includes('proof') or not quarto.doc.is_format('html') then
    return nil
  end
  local open = el.classes:includes('open') and ' open' or ''
  local blocks = pandoc.List({
    pandoc.RawBlock('html', '<details class="proof"' .. open .. '><summary>Proof</summary>')
  })
  blocks:extend(el.content)
  blocks:insert(pandoc.RawBlock('html', '</details>'))
  return blocks
end
