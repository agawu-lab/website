-- {{< last-updated >}}: month and year of the most recent commit that changed
-- page content (*.qmd files or data/). Falls back to today's date if git is
-- unavailable. Needs full history in CI (fetch-depth: 0 in publish.yml).

return {
  ["last-updated"] = function()
    local ok, out = pcall(pandoc.pipe, "git", {
      "log", "-1", "--format=%cd", "--date=format:%B %Y",
      "--", "*.qmd", "data/"
    }, "")
    local date = ok and out:gsub("%s+$", "") or ""
    if date == "" then date = os.date("%B %Y") end
    return pandoc.Str(date)
  end
}
