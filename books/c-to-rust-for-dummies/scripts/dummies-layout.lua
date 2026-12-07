-- Wiley Classic Print For Dummies EPUB3 structural filter for Pandoc

local function has_class(el, name)
  for _, c in ipairs(el.classes) do
    if c == name then return true end
  end
  return false
end

local ICON_MAP = {
  remember = "icon-remember.svg",
  tip = "icon-tip.svg",
  warning = "icon-warning.svg",
  tech = "icon-tech.svg",
}

function Header(el)
  local txt = pandoc.utils.stringify(el)

  -- Part opener: H1 starting with 제N부.
  -- Keep kicker inside H1 so Pandoc --split-level=2 keeps PART N on the part's own page.
  if el.level == 1 then
    local part_num = txt:match("^제(%d+)부%.")
    if part_num then
      table.insert(el.classes, "part-heading")
      local wrapped = {
        pandoc.RawInline("html", '<span class="part-kicker">PART ' .. part_num .. '</span><span class="part-title-text">')
      }
      for _, inl in ipairs(el.content) do
        table.insert(wrapped, inl)
      end
      table.insert(wrapped, pandoc.RawInline("html", '</span>'))
      el.content = wrapped
      return el
    else
      table.insert(el.classes, "front-heading")
      return el
    end
  end

  -- Chapter opener: H2 starting with N장.
  if el.level == 2 then
    local ch_num = txt:match("^(%d+)장%.")
    if ch_num then
      table.insert(el.classes, "chapter-heading")
      local wrapped = {
        pandoc.RawInline("html", '<span class="chapter-kicker">CHAPTER ' .. ch_num .. '</span><span class="chapter-title-text">')
      }
      for _, inl in ipairs(el.content) do
        table.insert(wrapped, inl)
      end
      table.insert(wrapped, pandoc.RawInline("html", '</span>'))
      el.content = wrapped
      return el
    end
  end

  -- Part of Tens numbered item: H3 starting with N. (1..10)
  if el.level == 3 then
    local num = txt:match("^(%d+)%.%s+")
    if num then
      local n = tonumber(num)
      if n and n >= 1 and n <= 10 then
        local padded = string.format("%02d", n)
        table.insert(el.classes, "ten-heading")
        local new_inlines = {
          pandoc.RawInline("html", '<span class="ten-num-badge">' .. padded .. '</span><span class="ten-title-text">')
        }
        local stripped = false
        for i, inl in ipairs(el.content) do
          if not stripped and inl.t == "Str" and inl.text:match("^%d+%.$") then
            stripped = true
          elseif stripped and i == 2 and inl.t == "Space" then
            -- skip space right after "N."
          else
            table.insert(new_inlines, inl)
          end
        end
        table.insert(new_inlines, pandoc.RawInline("html", '</span>'))
        el.content = new_inlines
        return el
      end
    end
  end

  return el
end

function Div(el)
  -- Transform For Dummies icon callouts: inject circular line-art SVG icon via Pandoc Image
  if has_class(el, "callout") then
    local kind = "remember"
    for k, _ in pairs(ICON_MAP) do
      if has_class(el, k) then
        kind = k
        break
      end
    end
    local icon_file = ICON_MAP[kind]
    local icon_img = pandoc.Image({}, icon_file, "")
    icon_img.classes = { "dummies-icon-img" }
    local icon_div = pandoc.Div({ pandoc.Plain({ icon_img }) }, pandoc.Attr("", { "dummies-icon-col" }))
    local body_div = pandoc.Div(el.content, pandoc.Attr("", { "dummies-body-col" }))
    return pandoc.Div({ icon_div, body_div }, pandoc.Attr(el.identifier, el.classes))
  end

  -- Transform editorial sidebars: group opening <p class="sidebar-title"> ... </p> cleanly into sidebar-head
  if has_class(el, "sidebar") then
    local head_blocks = {}
    local body_blocks = {}
    local in_head = true
    for i, blk in ipairs(el.content) do
      if in_head then
        table.insert(head_blocks, blk)
        if blk.t == "RawBlock" and blk.text:match("</p>") then
          in_head = false
        elseif i == 1 and blk.t ~= "RawBlock" then
          in_head = false
        end
      else
        table.insert(body_blocks, blk)
      end
    end
    local head_div = pandoc.Div(head_blocks, pandoc.Attr("", { "sidebar-head" }))
    local body_div = pandoc.Div(body_blocks, pandoc.Attr("", { "sidebar-body" }))
    return pandoc.Div({ head_div, body_div }, pandoc.Attr(el.identifier, el.classes))
  end

  return el
end
