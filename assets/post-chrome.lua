local authors_cache = nil

local function load_authors()
  if authors_cache ~= nil then
    return authors_cache
  end
  local project_dir = quarto.project.directory or "."
  local path = project_dir .. "/assets/authors.json"
  local f = io.open(path, "r")
  if not f then
    authors_cache = {}
    return authors_cache
  end
  local content = f:read("*a")
  f:close()
  authors_cache = quarto.json.decode(content) or {}
  return authors_cache
end

local function html_escape(s)
  if not s then return "" end
  return (s:gsub("&", "&amp;")
           :gsub("<", "&lt;")
           :gsub(">", "&gt;")
           :gsub('"', "&quot;"))
end

local months = {
  "January", "February", "March", "April", "May", "June",
  "July", "August", "September", "October", "November", "December"
}

local function format_date(date_str)
  local y, m, d = date_str:match("^(%d%d%d%d)%-(%d%d)%-(%d%d)")
  if not y then
    return date_str
  end
  local mi = tonumber(m)
  local di = tonumber(d)
  if mi and months[mi] then
    return string.format("%s %d, %s", months[mi], di, y)
  end
  return date_str
end

function Pandoc(doc)
  local meta = doc.meta

  -- 1. Breadcrumbs (HOME > ARCHIVE / BONUS)
  local cat = nil
  if meta.categories then
    if type(meta.categories) == "table" and #meta.categories > 0 then
      cat = pandoc.utils.stringify(meta.categories[1])
    else
      cat = pandoc.utils.stringify(meta.categories)
    end
  end

  if cat and (cat == "archive" or cat == "bonus") then
    local cat_label = cat:gsub("^%l", string.upper)
    local bc_html = string.format(
      '<nav class="dd-breadcrumbs" aria-label="Breadcrumb">' ..
      '<a href="../../index.html">Home</a>' ..
      '<span class="dd-breadcrumbs-sep">&rsaquo;</span>' ..
      '<a href="../../%s/index.html">%s</a>' ..
      '</nav>',
      cat, html_escape(cat_label)
    )
    table.insert(doc.blocks, 1, pandoc.RawBlock("html", bc_html))
  end

  -- 2. Author Bio Card + Publication Date Footer
  local authors = load_authors()
  local author_id = meta["author-id"] and pandoc.utils.stringify(meta["author-id"]) or "ilya"
  local info = authors[author_id] or authors["ilya"]

  local parts = {}
  table.insert(parts, '<div class="dd-post-footer-wrap">')
  table.insert(parts, '<hr />')
  table.insert(parts, '<footer class="dd-post-footer">')

  if info then
    local avatar_html = ""
    if info.avatar and info.avatar ~= "" then
      avatar_html = string.format(
        '<img class="dd-author-avatar" src="../../images/authors/%s" alt="%s">',
        html_escape(info.avatar),
        html_escape(info.name or "")
      )
    end
    local name_html = html_escape(info.name or "")
    if info.web and info.web ~= "" then
      name_html = string.format('<a href="%s" target="_blank" rel="noopener">%s</a>', html_escape(info.web), name_html)
    end
    local bio_html = info.bio and info.bio ~= "" and string.format('<p class="dd-author-bio">%s</p>', html_escape(info.bio)) or ""

    table.insert(parts, string.format(
      '<div class="dd-author-card">%s<div class="dd-author-info"><h3 class="dd-author-name">Автор: %s</h3>%s</div></div>',
      avatar_html, name_html, bio_html
    ))
  end

  if meta.date then
    local date_str = pandoc.utils.stringify(meta.date)
    local formatted = format_date(date_str)
    table.insert(parts, string.format('<p class="dd-post-date"><time datetime="%s">%s</time></p>', html_escape(date_str), html_escape(formatted)))
  end

  table.insert(parts, '</footer>')
  table.insert(parts, '</div>')
  table.insert(doc.blocks, pandoc.RawBlock("html", table.concat(parts, "\n")))

  return doc
end
