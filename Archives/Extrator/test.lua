local cjson = require("cjson")
local DrawPoolCfg = require("input.DrawPoolCfg")
local DrawItemCfg = require("input.DrawItemCfg")
local ExchangeCfg = require("input.ExchangeCfg")
local HeroCfg = require("input.HeroCfg")
local TipsCfg = require("input.TipsCfg")
local ItemCfg = require("input.ItemCfg")

local PoolDataTable = {}

-- new
function PoolDataTable:new(itemId, selectId)
    local poolDataTable = self:getAllPoolData()
    local goodsConfigTable = self:getAllPoolGoodsConfigTable(poolDataTable)
    local goodsItemTable = self:getAllPoolGoodsItemTable(goodsConfigTable)
    local dataT = self:getPoolGoodsByPoolId(10121, goodsItemTable)

    for i,v in ipairs(dataT) do
        print(v["id"], v["name"])
    end
    
    -- local poolId = self:getPoolIdByItemId(itemId, selectId)
    -- local itemList = self:getItemListByPoolId(poolId)
    -- local goodsTable = self:getGoodsByItemIdList(itemList)
    -- local goodsNameTable = self:getGoodsNameByGoodsTable(goodsTable)
    -- print(cjson.encode(poolDataTable))
end

-- 获取所有卡池数据对象
function PoolDataTable:getAllPoolData()
    local poolDataTable = {}
    for i,v in pairs(DrawPoolCfg) do
        if i ~= "all" or v["pool_type"] ~= nil then
            table.insert(poolDataTable, {
                poolId = i,
                poolName = DrawPoolCfg[i]["name"],
                poolType = DrawPoolCfg[i]["pool_type"],
                poolChange = DrawPoolCfg[i]["pool_change"],
                poolOrder = DrawPoolCfg[i]["order"],
                poolExchangeId = DrawPoolCfg[i]["exchange_id"],
                poolSelectedType = DrawPoolCfg[i]["pool_selected_type"]
            })
        end
    end
    return poolDataTable
end

-- 获取所有卡池货物配置表
function PoolDataTable:getAllPoolGoodsConfigTable(poolTable)
    local goodsConfigTable = {}
    for i, v in ipairs(poolTable) do
        local goodsItemConfigTable = {}
        if v["poolType"] == 2 then
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_FIVE_WEAPON",
                poolId = v["poolId"]
            })
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_FOUR_WEAPON",
                poolId = v["poolId"]
            })
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_THREE_WEAPON",
                poolId = v["poolId"]
            })
        else
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_S",
                poolId = v["poolId"]
            })
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_A",
                poolId = v["poolId"]
            })
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_B",
                poolId = v["poolId"]
            })
            table.insert(goodsItemConfigTable, {
                define = "DRAW_POOL_PROBABILITY_C",
                poolId = v["poolId"]
            })
        end
        table.insert(goodsConfigTable, goodsItemConfigTable)
    end
    return goodsConfigTable
end

-- 获取卡池所有货物
function PoolDataTable:getAllPoolGoodsItemTable(goodsConfigTable)
    local allPoolGoodsTable = {}
    for i, v in ipairs(goodsConfigTable) do
        local itemListTable  = {}
        for _i, _v in ipairs(v) do
            if _v["define"] == "DRAW_POOL_PROBABILITY_S" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[101]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_s_id = DrawItemCfg[_v_]["item_id"]
                    local role_s_name = ItemCfg[role_s_id]["name"]
                    table.insert(itemListTable, {
                        id = role_s_id,
                        name = role_s_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_A" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[201]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_a_id = DrawItemCfg[_v_]["item_id"]
                    local role_a_name = ItemCfg[role_a_id]["name"]
                    table.insert(itemListTable, {
                        id = role_a_id,
                        name = role_a_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_B" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[301]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_b_id = DrawItemCfg[_v_]["item_id"]
                    local role_b_name = ItemCfg[role_b_id]["name"]
                    table.insert(itemListTable, {
                        id = role_b_id,
                        name = role_b_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_C" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[1003]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_c_id = DrawItemCfg[_v_]["item_id"]
                    local role_c_name = ItemCfg[role_c_id]["name"]
                    table.insert(itemListTable, {
                        id = role_c_id,
                        name = role_c_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_FIVE_WEAPON" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[1001]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_five_id = DrawItemCfg[_v_]["item_id"]
                    local role_five_name = ItemCfg[role_five_id]["name"]
                    table.insert(itemListTable, {
                        id = role_five_id,
                        name = role_five_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_FOUR_WEAPON" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[1002]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_four_id = DrawItemCfg[_v_]["item_id"]
                    local role_four_name = ItemCfg[role_four_id]["name"]
                    table.insert(itemListTable, {
                        id = role_four_id,
                        name = role_four_name
                    })
                end
            end
            if _v["define"] == "DRAW_POOL_PROBABILITY_THREE_WEAPON" then
                local role_s_list = DrawItemCfg.get_id_list_by_pool_id[1003]
                for _i_, _v_ in ipairs(role_s_list) do
                    local role_three_id = DrawItemCfg[_v_]["item_id"]
                    local role_three_name = ItemCfg[role_three_id]["name"]
                    table.insert(itemListTable, {
                        id = role_three_id,
                        name = role_three_name
                    })
                end
            end
            local goodsItemTable = {
                id = _v["poolId"],
                data = itemListTable
            }
            table.insert(allPoolGoodsTable, goodsItemTable)
        end
    end
    return allPoolGoodsTable
end

-- 通过卡池id获取卡池货物列表
function PoolDataTable:getPoolGoodsByPoolId(poolId, poolGoodsTable)
    for i, v in ipairs(poolGoodsTable) do
        if v["id"] == poolId then
            return v["data"]
        end
    end
end

PoolDataTable:new()


