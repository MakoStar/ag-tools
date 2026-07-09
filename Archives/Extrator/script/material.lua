local ItemCfg = require("input.ItemCfg")
local cjson = require("cjson")

os.execute("chcp 65001")

local function ConvertItemRare(rare)
    if rare ~= nil then return nil end
    if rare == 1 or rare == '1' then
        return '1星'
    elseif rare == 2 or rare == '2' then
        return '2星'
    elseif rare == 3 or rare == '3' then
        return '3星'
    elseif rare == 4 or rare == '4' then
        return '4星'
    elseif rare == 5 or rare == '5' then
        return '5星'
    else
        return rare
    end
end

-- 材料类型说明
-- 1 = 普通材料
-- 2 = 角色信息
-- 3 = 角色情报
-- 4 = 冷却剂与货币(有些带时限)
-- 5 = 一些礼包与刻印套装包
-- 6 = 一些突破、赋能、权钥升级的材料等
-- 7 = 刻印信息
-- 8 = 换装材料
-- 9 = 钥从信息
-- 10 = 礼物信息
-- 11 = 获得某某物品提示信息
-- 12 = 一些纪念礼包与合约奖励、创作者激励啥的
-- 13 = 一些活动白嫖的东西与成就给的
-- 14 = 换装兑换券
-- 15 = 一些家居信息
-- 16 = 一些后宅相关的
-- 17 = 一些公会材料什么的

if ItemCfg == nil or cjson == nil then return print('No file: ItemCfg.lua or cjson not loaded') end

print('==========执行：提取材料信息.lua 开始！==========')
local itemTable = {}

for i,v in ipairs(ItemCfg.get_id_list_by_type) do
    itemTable[i] = {}
    for j,k in ipairs(v) do
        print('提取材料信息： 材料id='..ItemCfg[k]['id']..' 材料名称='..ItemCfg[k]['name'].. ' 材料类型='.. i .. ' 材料稀有度='.. ItemCfg[k]['display_rare'])
        table.insert(itemTable[i], ItemCfg[k])
    end
end

local output = io.open("output/material/all.json", "w+")
if output ~= nil then
    output:write(cjson.encode(itemTable))
    output:close()
end

-- 格式化
os.execute("python library/format.py output/material")
print('==========执行：提取材料信息.lua 结束！==========')
