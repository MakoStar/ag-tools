local cjson = require("cjson")

local CollectMonsterCfg = require("input.CollectMonsterCfg")

-- 解决控制台中文乱码
os.execute("chcp 65001")
if CollectMonsterCfg ~= nil then
    print('==========执行：提取敌方信息.lua 开始！==========')
    for i,v in ipairs(CollectMonsterCfg.all) do
        print('敌方：  ['..CollectMonsterCfg[v].name..']')
        -- CollectMonsterCfg[v]
        local output = io.open("output/monster/" .. CollectMonsterCfg[v].id .. ".json", "w+")
        if output ~= nil then
            output:write(cjson.encode(CollectMonsterCfg[v]))
            output:close()
        end
    end
    -- 格式化
    os.execute("python library/format.py output/monster")
    print('==========执行：提取敌方信息.lua 结束！==========')
else
    print('No file: CollectMonsterCfg.lua')
end
