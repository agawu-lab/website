-- Project pages: appends the Funding table (from `study.awards`) and the list of
-- abstracts and posters linked to this project (from data/posters.yml).

local function str(x)
  if x == nil then return nil end
  local v = pandoc.utils.stringify(x)
  if v == "" then return nil end
  return v
end

local function esc(t)
  return (t:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"))
end

local function bold_pi(authors)
  return (esc(authors):gsub("Agawu A", "<strong>Agawu A</strong>"))
end

local function read_yaml_list(path, key)
  local f = io.open(path, "r")
  if not f then return {} end
  local content = f:read("a"):gsub("\r", "")
  f:close()
  local indented = ("\n" .. content):gsub("\n", "\n  ")
  local doc = pandoc.read("---\n" .. key .. ":" .. indented .. "\n---\n", "markdown")
  return doc.meta[key] or {}
end

local function slug_of_input()
  local path = quarto.doc.input_file or ""
  return path:match("([^/\\]+)%.qmd$")
end

function Pandoc(doc)
  local study = doc.meta.study
  if not study then return doc end

  -- Funding table (the Number and Amount columns appear only when some award has one)
  local awards = study.awards
  if awards and #awards > 0 then
    local show_number, show_amount = false, false
    for _, a in ipairs(awards) do
      if str(a.number) then show_number = true end
      if str(a.amount) then show_amount = true end
    end
    local rows = {}
    for _, a in ipairs(awards) do
      local row = "<tr><td data-label=\"Type\">" .. esc(str(a.type) or "")
        .. "</td><td data-label=\"Source\">" .. esc(str(a.source) or "") .. "</td>"
      if show_number then
        row = row .. "<td class=\"award-number\" data-label=\"Number\">" .. esc(str(a.number) or "") .. "</td>"
      end
      if show_amount then
        row = row .. "<td class=\"award-amount\" data-label=\"Amount\">" .. esc(str(a.amount) or "") .. "</td>"
      end
      rows[#rows + 1] = row .. "</tr>"
    end
    local head = "<tr><th>Type</th><th>Source</th>"
      .. (show_number and "<th>Number</th>" or "")
      .. (show_amount and "<th class=\"award-amount\">Amount</th>" or "") .. "</tr>"
    doc.blocks:insert(pandoc.Header(2, "Funding", pandoc.Attr("funding")))
    doc.blocks:insert(pandoc.RawBlock("html",
      "<div class=\"table-responsive\"><table class=\"table study-awards stack-on-phone\"><thead>" .. head
      .. "</thead><tbody>" .. table.concat(rows, "\n") .. "</tbody></table></div>"))
  end

  -- Abstracts and posters linked to this project
  local slug = str(study.slug) or slug_of_input()
  local posters = read_yaml_list(quarto.project.directory .. "/data/posters.yml", "posters")
  local items = {}
  for _, p in ipairs(posters) do
    if str(p.project) == slug then
      local line = bold_pi(str(p.authors) or "") .. ". " .. esc(str(p.title) or "") .. ". <em>"
        .. esc(str(p.venue) or "") .. "</em>, " .. esc(str(p.year) or "") .. "."
      if str(p.status) then
        line = line .. " <span class=\"output-status\">" .. esc(str(p.status)) .. "</span>"
      end
      if str(p.pdf) then
        line = line .. " <a href=\"../" .. str(p.pdf) .. "\">Poster (PDF)</a>"
      end
      items[#items + 1] = "<li>" .. line .. "</li>"
    end
  end
  if #items > 0 then
    doc.blocks:insert(pandoc.Header(2, "Abstracts and posters", pandoc.Attr("abstracts-and-posters")))
    doc.blocks:insert(pandoc.RawBlock("html",
      "<ul class=\"output-list\">" .. table.concat(items, "\n") .. "</ul>"
      .. "<p><a href=\"../posters.html\">All abstracts and posters</a></p>"))
  end

  return doc
end
