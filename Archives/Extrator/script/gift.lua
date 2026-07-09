local ItemCfg = require("input.ItemCfg")
local HeroCfg = require("input.HeroCfg")
local HeroRecordCfg = require("input.HeroRecordCfg")

local cjson = require("cjson")

-- 解决控制台中文乱码
os.execute("chcp 65001")

if ItemCfg == nil or HeroCfg == nil or HeroRecordCfg == nil then return print('The loaded module was not found or nil') end

local giftTable = {}

function giftTable:new()
    return self:getGiftInfo()
end

function giftTable:getHeroName(hero_id_table)
    local hero_name_result = ''
    for i,v in ipairs(hero_id_table) do
        local hero_name = HeroCfg[v]['name']..HeroCfg[v]['suffix']
        if hero_name_result == '' then
            hero_name_result = hero_name_result..hero_name
        else
            hero_name_result = hero_name_result..'、'..hero_name
        end
    end
    return hero_name_result
end

function giftTable:getHeroGift()
    local data_table = {}
    for index,value in ipairs(HeroRecordCfg.all) do
        if HeroRecordCfg[value]['gift_like_id1'] ~= nil and HeroRecordCfg[value]['gift_like_id1'][1] ~= nil then
            local temp = {}
            temp['id'] = HeroRecordCfg[value]['gift_like_id1'][1]
            temp['hero'] = self:getHeroName(HeroRecordCfg[value]['hero_id'])
            table.insert(data_table, temp)
        end
    end
    return data_table
end

function giftTable:isExit(value, data_table)
    for i,v in ipairs(data_table) do
        if v['id'] == value then
            return true
        end
    end
    return false
end

function giftTable:getGiftInfo()
    local dataTable = self:getHeroGift()
    local result = {}

    print('==========执行：提取礼物信息.lua 开始！==========')
    for i1,v1 in ipairs(ItemCfg.get_id_list_by_type[10]) do
        print('提取礼物信息： ', ItemCfg[v1]['id'], ItemCfg[v1]['name'])
        local gift_table = {}
        if self:isExit(ItemCfg[v1]['id'], dataTable) then
            for i2,v2 in ipairs(dataTable) do
                if ItemCfg[v1]['id'] == v2['id'] then
                    gift_table['id'] = ItemCfg[v1]['id']
                    gift_table['name'] = ItemCfg[v1]['name']
                    gift_table['desc'] = ItemCfg[v1]['desc']
                    gift_table['rare'] = ItemCfg[v1]['display_rare']
                    gift_table['exclusive'] = true
                    gift_table['hero'] = v2['hero']
                end
            end
        else
            gift_table['id'] = ItemCfg[v1]['id']
            gift_table['name'] = ItemCfg[v1]['name']
            gift_table['desc'] = ItemCfg[v1]['desc']
            gift_table['rare'] = ItemCfg[v1]['display_rare']
            gift_table['exclusive'] = false
            gift_table['hero'] = ''
        end
        table.insert(result, gift_table)
    end

    print('==========执行：提取礼物信息.lua 结束！==========')
    return result
end

local gift_table = giftTable:new()

local output = io.open("output/gift/all.json", "w+")
if output ~= nil then
    output:write(cjson.encode(gift_table))
    output:close()
end
os.execute("python ./library/format.py output/gift")