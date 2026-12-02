local make_entry = require "telescope.make_entry"
local sorters = require "telescope.sorters"

describe("gen_from_apropos", function()
  it("finds every displayed alias without changing the page opened", function()
    local entry = make_entry.gen_from_apropos { sections = { "ALL" } } "pclose(3), popen(3) - process I/O"
    local sorter = sorters.get_generic_fuzzy_sorter()

    assert.is_true(sorter:scoring_function("pclose", entry.ordinal) >= 0)
    assert.is_true(sorter:scoring_function("popen", entry.ordinal) >= 0)
    assert.are.same("pclose", entry.value)
    assert.are.same("3", entry.section)
  end)

  it("still filters sections and accepts a single search name", function()
    local make = make_entry.gen_from_apropos { sections = { "1" } }
    local entry = make "printf (1) - format and print data"
    local sorter = sorters.get_generic_fuzzy_sorter()

    assert.is_true(sorter:scoring_function("printf", entry.ordinal) >= 0)
    assert.is_nil(make "printf (3) - formatted output conversion")
  end)
end)
