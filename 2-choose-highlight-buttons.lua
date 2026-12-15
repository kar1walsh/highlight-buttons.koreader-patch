--[[
Choose which buttons show in the highlight popup.
v1.0.0

Menu: Taps and gestures > Long-press on text > Popup buttons
--]]

local ReaderHighlight = require("apps/reader/modules/readerhighlight")
local ffiUtil = require("ffi/util")
local _ = require("gettext")

local SETTING = "highlight_popup_hidden_buttons"

local function getHidden()
    return G_reader_settings:readSetting(SETTING) or {}
end

-- Sorted button ids, including ones added by plugins
local function getButtonIds(highlight)
    local ids = {}
    for id in pairs(highlight._highlight_buttons) do
        if id ~= "__orderedIndex" then
            table.insert(ids, id)
        end
    end
    table.sort(ids)
    return ids
end

-- Use the button's own label, or its id if the label can't be read here
local function getLabel(highlight, id)
    local ok, label = pcall(function()
        local button = highlight._highlight_buttons[id](highlight)
        return button.text or (button.text_func and button.text_func())
    end)
    if ok and label then return label end
    return (id:gsub("^%d+_", ""):gsub("_", " "))
end

local orig_onShowHighlightMenu = ReaderHighlight.onShowHighlightMenu

function ReaderHighlight:onShowHighlightMenu(...)
    local all_buttons = self._highlight_buttons
    local hidden = getHidden()
    local shown = {}
    for _i, id in ipairs(getButtonIds(self)) do
        if not hidden[id] then
            shown[id] = all_buttons[id]
        end
    end
    -- Never show an empty popup: if everything is unticked, show everything
    if not next(shown) then
        return orig_onShowHighlightMenu(self, ...)
    end
    self._highlight_buttons = shown
    local ok, result = pcall(orig_onShowHighlightMenu, self, ...)
    self._highlight_buttons = all_buttons
    if not ok then error(result, 0) end
    return result
end

local orig_addToMainMenu = ReaderHighlight.addToMainMenu

function ReaderHighlight:addToMainMenu(menu_items)
    orig_addToMainMenu(self, menu_items)
    if not menu_items.long_press then return end
    local highlight = self
    table.insert(menu_items.long_press.sub_item_table, {
        text = _("Popup buttons"),
        sub_item_table_func = function()
            local items = {}
            for _i, id in ipairs(getButtonIds(highlight)) do
                table.insert(items, {
                    text = getLabel(highlight, id),
                    checked_func = function()
                        return not getHidden()[id]
                    end,
                    callback = function()
                        local hidden = getHidden()
                        hidden[id] = not hidden[id] or nil
                        G_reader_settings:saveSetting(SETTING, hidden)
                    end,
                })
            end
            return items
        end,
    })
end
