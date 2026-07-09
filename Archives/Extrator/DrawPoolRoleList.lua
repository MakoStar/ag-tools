-- 导入卡池详情 lua table
local DrawPoolCfg = require("input.DrawPoolCfg")
local DrawInfoCfg = require("input.DrawInfoCfg")
local ItemCfg = require("input.ItemCfg")

local cjson = require("cjson")

os.execute("chcp 65001")

local PoolDataTable = {}

function PoolDataTable:New(poolId)
    self:Init()
    return self:GetPoolGoodsByPoolId(poolId)
end

function PoolDataTable:Init()
    self:GetPoolInfoList()
    self:GetPoolRoleList()
end

function PoolDataTable:GetPoolInfoList()
    self.poolInfo = {}
    for index, value in pairs(DrawPoolCfg) do
        local poolInfo = {}
        poolInfo["id"] = value.id
        poolInfo["name"] = value.name
        poolInfo["order"] = value.order
        poolInfo["pool_type"] = value.pool_type
        poolInfo["exchange_id"] = value.exchange_id
        poolInfo["pool_selected_type"] = value.pool_selected_type
        table.insert(self.poolInfo, poolInfo)
    end
end

function PoolDataTable:GetPoolRoleList()
    self.poolGoodsList = {}
    for idx, val in ipairs(self.poolInfo) do
        if val.id ~= nil then
            self.poolGoodsList[tostring(val.id)] = {}
        end
        for i, v in pairs(DrawInfoCfg) do
           if v.pool_id == val.id and v.goods ~= nil then
                table.insert(self.poolGoodsList[tostring(val.id)], ItemCfg[v.goods[1]].name)
           end
        end
    end
end

function PoolDataTable:GetPoolGoodsByPoolId(poolId)
    return self.poolGoodsList[poolId]
end

local goodsList = PoolDataTable:New("10113")
print(cjson.encode(goodsList))