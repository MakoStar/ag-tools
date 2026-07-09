local cjson = require("cjson")

local MatrixItemCfg = require("input.MatrixItemCfg")
local MatrixEffectCfg = require("input.MatrixEffectCfg")
local AffixTypeCfg = require("input.AffixTypeCfg")
local DescriptionCfg = require("input.DescriptionCfg")

-- 解决控制台中文乱码
os.execute("chcp 65001")

if MatrixItemCfg ~= nil then
    print('==========执行：提取记忆珍宝.lua 开始！==========')
    local MatrixAffixTable = {}
    for index, value in ipairs(MatrixItemCfg.get_id_list_by_matrix_item_type[5]) do
        if MatrixItemCfg[value]["show_altas"] == true then
            print('记忆珍宝：  ['..MatrixItemCfg[value]["name"]..']')
            local affixItem = {}
            -- name
            affixItem["name"] = MatrixItemCfg[value]["name"]
            -- icon
            affixItem["icon"] = MatrixItemCfg[value]["icon"]
            -- rare
            if MatrixItemCfg[value]["rare"] ~= nil and MatrixItemCfg[value]["rare"] == 1 then
                affixItem["rare"] = '蓝'
            elseif MatrixItemCfg[value]["rare"] ~= nil and MatrixItemCfg[value]["rare"] == 2 then
                affixItem["rare"] = '紫'
            elseif MatrixItemCfg[value]["rare"] ~= nil and MatrixItemCfg[value]["rare"] == 3 then
                affixItem["rare"] = '金'
            end
            -- desc
            affixItem["desc"] = DescriptionCfg[AffixTypeCfg[MatrixEffectCfg[MatrixItemCfg[value]["params"][1]]['params'][1]]['description'][1]].description
            table.insert(MatrixAffixTable, affixItem)
        end
    end

    local output = io.open("output/matrixAffix/all.json", "w+")
    if output ~= nil then
        output:write(cjson.encode(MatrixAffixTable))
        output:close()
    end
    os.execute("python ./library/format.py output/matrixAffix")
    print('==========执行：提取记忆珍宝.lua 结束！==========')
else
    print('No file: MatrixItemCfg.lua')
end