-- Pasechnik / Пасечник 2.0.0 | original source in src/ | no external loaders

local Core = (function()
-- Pure Lua policy/configuration code; no Roblox globals.
local Core = {NAME = "Пасечник", VERSION = "2.0.0", FORMAT = "BSSAutoProgress", SCHEMA_VERSION = 1}

local function leaf(kind, default, min, max, values)
    return {kind = kind, default = default, min = min, max = max, values = values}
end
local function bool(v) return leaf("boolean", v) end
local function num(v, lo, hi) return leaf("number", v, lo, hi) end
local function str(v) return leaf("string", v) end
local function enum(v, values) return leaf("enum", v, nil, nil, values) end
local function list(v) return leaf("strings", v) end
local function map(v) return leaf("numbers", v) end

Core.Catalog = {
    {Item="Jar", Category="Backpack", Cost=650, MinBees=0, Rank=1},
    {Item="Rake", Category="Collector", Cost=800, MinBees=0, Rank=1},
    {Item="Backpack", Category="Backpack", Cost=5500, MinBees=0, Rank=2},
    {Item="Magnet", Category="Collector", Cost=5500, MinBees=0, Rank=3},
    {Item="Canister", Category="Backpack", Cost=22000, MinBees=0, Rank=3},
    {Item="Vacuum", Category="Collector", Cost=14000, MinBees=0, Rank=4},
    {Item="Mega-Jug", Category="Backpack", Cost=50000, MinBees=10, Rank=4},
    {Item="Super-Scooper", Category="Collector", Cost=40000, MinBees=10, Rank=5},
    {Item="Compressor", Category="Backpack", Cost=160000, MinBees=10, Rank=5},
    {Item="Pulsar", Category="Collector", Cost=125000, MinBees=10, Rank=6},
    {Item="Elite Barrel", Category="Backpack", Cost=650000, MinBees=10, Rank=6},
    {Item="Electro-Magnet", Category="Collector", Cost=300000, MinBees=10, Rank=7},
    {Item="Port-O-Hive", Category="Backpack", Cost=1250000, MinBees=10, Rank=7},
    {Item="Honey Dipper", Category="Collector", Cost=1500000, MinBees=10, Rank=9},
    {Item="Golden Rake", Category="Collector", Cost=20000000, MinBees=25, Rank=10},
    {Item="Porcelain Dipper", Category="Collector", Cost=150000000, MinBees=25, Rank=12},
    {Item="Porcelain Port-O-Hive", Category="Backpack", Cost=250000000, MinBees=25, Rank=10},
}
Core.ItemRanks = {
    Collector={Scooper=0,Rake=1,Clippers=2,Magnet=3,Vacuum=4,["Super-Scooper"]=5,
        Pulsar=6,["Electro-Magnet"]=7,Scissors=8,["Honey Dipper"]=9,
        ["Bubble Wand"]=9,Scythe=9,["Golden Rake"]=10,["Spark Staff"]=11,
        ["Porcelain Dipper"]=12,["Petal Wand"]=13,["Tide Popper"]=14,
        ["Dark Scythe"]=14,Gummyballer=14},
    Backpack={Pouch=0,Jar=1,Backpack=2,Canister=3,["Mega-Jug"]=4,Compressor=5,
        ["Elite Barrel"]=6,["Port-O-Hive"]=7,["Red Port-O-Hive"]=8,
        ["Blue Port-O-Hive"]=8,["Porcelain Port-O-Hive"]=10,["Coconut Canister"]=11},
}
Core.FieldInfo = {
    ["Sunflower Field"]={0,"White"},["Dandelion Field"]={0,"White"},
    ["Mushroom Field"]={0,"Red"},["Blue Flower Field"]={0,"Blue"},["Clover Field"]={0,"White"},
    ["Spider Field"]={5,"White"},["Bamboo Field"]={5,"Blue"},["Strawberry Field"]={5,"Red"},
    ["Pineapple Patch"]={10,"White"},["Stump Field"]={10,"Blue"},
    ["Cactus Field"]={15,"Mixed"},["Pumpkin Patch"]={15,"White"},
    ["Pine Tree Forest"]={15,"Blue"},["Rose Field"]={15,"Red"},
    ["Mountain Top Field"]={25,"Mixed"},["Coconut Field"]={35,"White"},["Pepper Patch"]={35,"Red"},
}
Core.NPCMinBees = { ["Black Bear"]=0,["Mother Bear"]=0,["Brown Bear"]=0,
    ["Panda Bear"]=5,["Science Bear"]=10,["Polar Bear"]=15,["Onett"]=30,
    ["Spirit Bear"]=35,["Bucko Bee"]=10,["Riley Bee"]=15 }
Core.AccessoryRanks = {Helmet=1,["Propeller Hat"]=2,["Beekeeper's Mask"]=3,
    ["Honey Mask"]=4,["Bubble Mask"]=4,["Fire Mask"]=4,["Gummy Mask"]=6,["Diamond Mask"]=6,["Demon Mask"]=6}
Core.FreeToys = {}
for _,name in ipairs({"Wealth Clock","Treat Dispenser","Strawberry Dispenser","Blueberry Dispenser",
    "Free Royal Jelly Dispenser","Free Ant Pass Dispenser","Coconut Dispenser","Glue Dispenser",
    "Field Booster","Blue Field Booster","Red Field Booster","Samovar","Stockings",
    "Honeyday Candles","Onett's Lid Art","Beesmas Feast","Gingerbread House"}) do Core.FreeToys[name]=true end

Core.Schema = {
    Progression={Enabled=bool(true),Color=enum("Mixed",{"Mixed","Blue","Red"}),
        FarmWindow=num(90,15,600),TravelRetry=num(180,15,1800),
        MaxFeedLevel=num(15,1,25),PreserveMixedUntilSSA=bool(true),
        DesiredBees=map({}),GearGoals=list({"Porcelain Dipper","Porcelain Port-O-Hive","Honey Mask","Coconut Canister","Petal Belt"}),ReserveForGoal=bool(true)},
    General={AutoStart=bool(false),TickSeconds=num(0.3,0.15,3),StatsInterval=num(1,0.5,10),
        RemoteTimeout=num(12,2,60),ErrorPauseAfter=num(6,1,30),UIKey=str("RightShift"),PanicKey=str("F8"),
        AntiIdle=bool(true),SaveRuntime=bool(true),RuntimeSaveSeconds=num(60,15,600)},
    Travel={Mode=enum("Walk",{"Tween","Teleport","Walk"}),Speed=num(70,8,250),
        Height=num(3,1,8),Tolerance=num(5,1,12),Timeout=num(25,3,90),StuckSeconds=num(4,1,15)},
    Farm={Enabled=bool(true),FieldMode=enum("Quest",{"Quest","Selected","Rotation","Best"}),
        Field=str("Dandelion Field"),Strategy=enum("Balanced",{"Balanced","EarlyBlue","EarlyRed","Honey"}),
        Pattern=enum("Snake",{"Snake","Circle","Random","Center"}),Radius=num(22,3,60),
        LaneSpacing=num(7,2,20),DigSeconds=num(0.8,0.3,5),SwitchSeconds=num(35,5,600),
        RotationSeconds=num(600,30,7200),Rotation=list({"Dandelion Field","Sunflower Field","Clover Field"}),
        Exclude=list({"Stump Field","Coconut Field","Pepper Patch","Ant Field"}),
        Weights=map({}),MinBees=map({}),Sprinklers=bool(true),SprinklerSeconds=num(300,30,3600),
        Bubbles=bool(true),Clouds=bool(false),Balloons=bool(false),Flames=bool(false),
        Sparkles=bool(false),SparkleRetrySeconds=num(12,2,120),EffectMaxHeight=num(80,10,150)},
    Convert={Enabled=bool(true),AtPercent=num(95,20,100),ResumePercent=num(2,0,20),
        Timeout=num(180,15,900),StallSeconds=num(25,5,120),BalloonSeconds=num(0,0,180),
        MicroConverters=bool(false),MicroReserve=num(20,0,10000),MicroInterval=num(30,15,600)},
    Tokens={Enabled=bool(true),Radius=num(55,5,150),Detour=num(30,3,90),
        AttemptSeconds=num(1.4,0.3,5),RetrySeconds=num(8,1,60),MaxScan=num(350,25,1500),
        Priorities=map({}),Ignore=list({})},
    Quests={Enabled=bool(true),Accept=bool(true),Repeatable=bool(true),NPCSeconds=num(40,10,600),
        DialogTimeout=num(45,3,120),Focus=str(""),Goo=bool(false),
        NPCWeights=map({["Black Bear"]=100,["Mother Bear"]=70,["Brown Bear"]=55,
            ["Panda Bear"]=65,["Science Bear"]=90,["Polar Bear"]=50,["Spirit Bear"]=95,
            ["Onett"]=80,["Bucko Bee"]=35,["Riley Bee"]=35}),
        FeedForQuests=bool(true),UseToys=bool(true)},
    Hive={Claim=bool(true),Hatch=bool(true),TargetBees=num(50,1,50),
        Eggs=list({"Basic","Silver"}),Reserves=map({Gold=5,Diamond=5,Star=99,RoyalJelly=0,
            StarJelly=10,Treat=100,Ticket=500,SuperSmoothie=99,Glitter=25}),
        Feed=bool(true),TargetLevel=num(7,1,25),Food=enum("Treat",{"Treat","SunflowerSeed","Strawberry","Blueberry","Pineapple","MoonCharm","Bitterberry","Neonberry","GingerbreadBear","AgedGingerbreadBear"}),FeedBatch=num(5,1,100),
        FeedInterval=num(15,3,300),MaxFoodSession=num(5000,0,1000000),
        Reroll=bool(false),RerollMaxSession=num(20,1,10000),RerollInterval=num(10,2,120),
        ReplaceTypes=list({"Basic","Brave"}),KeepTypes=map({Basic=1,Brave=1}),PreserveGifted=bool(true)},
    Shop={Enabled=bool(true),Interval=num(20,5,600),HoneyReserve=num(0,0,1e15),
        ReservePercent=num(5,0,95),MaxSinglePurchase=num(300000000,0,1e15),
        MaxSessionHoney=num(0,0,1e15),BuyBasicEggs=bool(true),MaxEggPrice=num(10000000,1000,10000000),
        EggPriceOverride=num(0,0,10000000),EggStock=num(1,1,50),
        AllowEstimatedGearPrice=bool(false),VisitShop=bool(true),CustomPlan=leaf("purchases",{})},
    Toys={Enabled=bool(true),ScanSeconds=num(35,10,600),LootSeconds=num(4,0,30),
        Cooldowns=map({["Wealth Clock"]=3605,["Treat Dispenser"]=3605,
            ["Strawberry Dispenser"]=14405,["Blueberry Dispenser"]=14405,
            ["Free Royal Jelly Dispenser"]=79205,["Free Ant Pass Dispenser"]=7205}),
        MinBees=map({["Wealth Clock"]=5,["Treat Dispenser"]=0,["Strawberry Dispenser"]=0,
            ["Blueberry Dispenser"]=0,["Free Royal Jelly Dispenser"]=10,["Free Ant Pass Dispenser"]=20})},
    Combat={Enabled=bool(true),QuestOnly=bool(true),MinBees=num(5,1,50),
        MinAverageLevel=num(3,1,25),MaxSeconds=num(45,5,300),RetreatPercent=num(35,5,90),
        ResumePercent=num(80,40,100),Allowed=list({"Ladybug","Rhino","Rhino Beetle","Spider","Scorpion","Mantis"}),
        RetrySeconds=num(180,30,3600),LootSeconds=num(5,0,30)},
    Planters={Enabled=bool(false),CheckSeconds=num(45,15,600),HarvestPercent=num(100,25,100),
        MaxActive=num(3,1,3),Cycles=leaf("cycles",{
            {Planter="Paper Planter",Fields={"Sunflower Field","Dandelion Field"}},
            {Planter="Plastic Planter",Fields={"Blue Flower Field","Clover Field"}}})},
    Consumables={Enabled=bool(false),Interval=num(30,5,600),
        Rules=leaf("consumables",{}),GumdropsInterval=num(3,1,30)},
}

function Core.copy(v)
    if type(v) ~= "table" then return v end
    local out = {}; for k,x in pairs(v) do out[k]=Core.copy(x) end; return out
end
function Core.defaults(schema)
    local out={}; for k,s in pairs(schema or Core.Schema) do
        if s.kind then out[k]=Core.copy(s.default) else out[k]=Core.defaults(s) end
    end; return out
end
function Core.finite(n) return type(n)=="number" and n==n and n~=math.huge and n~=-math.huge end
local function dense(t, limit)
    if type(t)~="table" or getmetatable(t) then return false end
    local n=0; for k in pairs(t) do
        if type(k)~="number" or k<1 or k%1~=0 then return false end; n=n+1
    end
    return n<=limit and n==#t
end
local function text(v, max) return type(v)=="string" and #v<=(max or 160) and not v:find("%z") end
local function checkMap(t)
    if type(t)~="table" or getmetatable(t) then return false end
    local n=0; for k,v in pairs(t) do
        n=n+1; if n>128 or not text(k,120) or not Core.finite(v) or v<0 or v>1e15 then return false end
    end; return true
end
local function stringList(t)
    if not dense(t,128) then return false end
    for _,v in ipairs(t) do if not text(v,160) or #v==0 then return false end end; return true
end
local function only(t, allowed)
    if type(t)~="table" or getmetatable(t) then return false end
    for k in pairs(t) do if not allowed[k] then return false end end; return true
end
function Core.checkLeaf(s,v)
    if s.kind=="boolean" then return type(v)=="boolean" end
    if s.kind=="number" then return Core.finite(v) and v>=s.min and v<=s.max end
    if s.kind=="string" then return text(v) end
    if s.kind=="enum" then for _,x in ipairs(s.values) do if v==x then return true end end; return false end
    if s.kind=="strings" then return stringList(v) end
    if s.kind=="numbers" then return checkMap(v) end
    if s.kind=="purchases" then
        if not dense(v,100) then return false end
        for _,p in ipairs(v) do
            if not only(p,{Item=true,Category=true,Cost=true,MinBees=true,Rank=true,Materials=true})
                or not text(p.Item) or #p.Item==0 or not text(p.Category)
                or not ({Collector=true,Backpack=true,Accessory=true})[p.Category]
                or not Core.finite(p.Cost) or p.Cost<=0 or p.Cost>1e15
                or not Core.finite(p.MinBees) or p.MinBees<0 or p.MinBees>50
                or not Core.finite(p.Rank) or p.Rank<1 or p.Rank>1000
                or (p.Materials~=nil and not checkMap(p.Materials)) then return false end
        end; return true
    end
    if s.kind=="cycles" then
        if not dense(v,3) then return false end
        for _,c in ipairs(v) do
            if not only(c,{Planter=true,Fields=true}) or not text(c.Planter) or #c.Planter==0
                or not stringList(c.Fields) or #c.Fields<1 then return false end
        end; return true
    end
    if s.kind=="consumables" then
        if not dense(v,32) then return false end
        for _,r in ipairs(v) do
            if not only(r,{Item=true,Every=true,Reserve=true,Field=true}) or not text(r.Item)
                or #r.Item==0 or not Core.finite(r.Every) or r.Every<10 or r.Every>86400
                or not Core.finite(r.Reserve) or r.Reserve<0 or r.Reserve>1e9
                or (r.Field~=nil and not text(r.Field)) then return false end
        end; return true
    end
    return false
end
function Core.validate(input)
    local errors={}
    local function walk(schema,t,path)
        if type(t)~="table" or getmetatable(t) then errors[#errors+1]=path..": expected object"; return Core.defaults(schema) end
        local out=Core.defaults(schema)
        for k,v in pairs(t) do
            local s=schema[k]; local p=path=="" and tostring(k) or path.."."..tostring(k)
            if not s then errors[#errors+1]=p..": unknown setting"
            elseif s.kind then
                if Core.checkLeaf(s,v) then out[k]=Core.copy(v) else errors[#errors+1]=p..": invalid value ("..s.kind..")" end
            else out[k]=walk(s,v,p) end
            if #errors>=40 then break end
        end; return out
    end
    local out=walk(Core.Schema,input,"")
    if out.Convert.ResumePercent>=out.Convert.AtPercent then errors[#errors+1]="Convert.ResumePercent must be below AtPercent" end
    if out.Combat.ResumePercent<=out.Combat.RetreatPercent then errors[#errors+1]="Combat.ResumePercent must exceed RetreatPercent" end
    if #errors>0 then return nil,table.concat(errors,"\n") end
    return out
end
function Core.envelope(config,name)
    return {Format=Core.FORMAT,Version=Core.SCHEMA_VERSION,Name=name or "profile",Config=Core.copy(config)}
end
function Core.unpackProfile(t)
    if not only(t,{Format=true,Version=true,Name=true,Config=true}) then return nil,"Invalid profile envelope" end
    if t.Format~=Core.FORMAT or t.Version~=Core.SCHEMA_VERSION then return nil,"Unsupported format/version" end
    if not text(t.Name or "",64) then return nil,"Invalid profile name" end
    return Core.validate(t.Config)
end
function Core.profileName(name)
    return type(name)=="string" and #name>=1 and #name<=48 and name:match("^[%w_%-]+$")~=nil
end
function Core.contains(a,v) for _,x in ipairs(a or {}) do if x==v then return true end end; return false end
function Core.number(v)
    if Core.finite(v) then return v end
    if type(v)~="string" then return nil end
    local clean=v:gsub(",",""):gsub("%s","")
    local n,s=clean:match("^([%d%.]+)([kKmMbBtT]?)$")
    n=tonumber(n); if not Core.finite(n) then return nil end
    return n*(({k=1e3,m=1e6,b=1e9,t=1e12})[(s or ""):lower()] or 1)
end
function Core.format(n)
    if not Core.finite(n) then return "?" end
    for _,r in ipairs({{1e12,"T"},{1e9,"B"},{1e6,"M"},{1e3,"K"}}) do
        if math.abs(n)>=r[1] then return string.format("%.2f%s",n/r[1],r[2]) end
    end; return string.format("%.0f",n)
end
function Core.budget(config,honey,spent)
    if not Core.finite(honey) then return 0 end
    local s=config.Shop
    local available=math.max(0,honey-math.max(s.HoneyReserve,honey*s.ReservePercent/100))
    if s.MaxSessionHoney>0 then available=math.min(available,math.max(0,s.MaxSessionHoney-(spent or 0))) end
    return math.min(available,s.MaxSinglePurchase)
end
function Core.canAfford(config,cost,honey,spent,inventory,materials)
    if not Core.finite(cost) or cost<=0 or cost>Core.budget(config,honey,spent) then return false end
    for item,n in pairs(materials or {}) do
        if (inventory[item] or 0)-n<(config.Hive.Reserves[item] or 0) then return false end
    end; return true
end
function Core.fieldScore(config,field,bees,tasks)
    if field.Unreachable then return nil end
    local known=Core.FieldInfo[field.Name]
    local min=config.Farm.MinBees[field.Name] or field.MinBees or (known and known[1])
    if min==nil or bees<min or Core.contains(config.Farm.Exclude,field.Name) then return nil end
    local score=(config.Farm.Weights[field.Name] or 0)+math.min(min,25)*0.3
    if field.Name==config.Farm.Field then score=score+2 end
    if config.Farm.Strategy=="EarlyBlue" and field.Color=="Blue" then score=score+12 end
    if config.Farm.Strategy=="EarlyRed" and field.Color=="Red" then score=score+12 end
    if config.Farm.FieldMode=="Quest" then
        for _,t in ipairs(tasks or {}) do
            if t.Type=="Collect Pollen" or (t.Type=="Collect Goo" and config.Quests.Goo) then
                local w=(config.Quests.NPCWeights[t.NPC] or 0)/20
                if t.Zone==field.Name then score=score+40+w
                elseif not t.Zone and t.Color==field.Color then score=score+10+w
                elseif not t.Zone and not t.Color then score=score+1+w/10 end
            end
        end
    end
    return score
end
function Core.selectField(config,fields,bees,tasks,rotationIndex)
    local best,bestScore
    for _,f in ipairs(fields) do
        local score=Core.fieldScore(config,f,bees,tasks)
        if score then
            if config.Farm.FieldMode=="Selected" and f.Name~=config.Farm.Field then score=nil end
            if config.Farm.FieldMode=="Rotation" and #config.Farm.Rotation>0 then
                local target=config.Farm.Rotation[((rotationIndex or 1)-1)%#config.Farm.Rotation+1]
                if f.Name==target then score=score+100 end
            end
            if score and (not bestScore or score>bestScore or (score==bestScore and f.Name<best.Name)) then best,bestScore=f,score end
        end
    end; return best
end
function Core.effectInField(x,y,z,halfX,halfZ,maxHeight)
    return Core.finite(x) and Core.finite(y) and Core.finite(z)
        and math.abs(x)<=halfX and math.abs(z)<=halfZ and y>=-10 and y<=maxHeight
end
function Core.pattern(kind,step,radius,spacing)
    if kind=="Center" then return 0,0 end
    if kind=="Circle" then local angle=(step%16)*math.pi/8; return math.cos(angle)*radius,math.sin(angle)*radius end
    if kind=="Random" then return (math.random()*2-1)*radius,(math.random()*2-1)*radius end
    local lanes=math.max(2,math.floor(radius*2/spacing)+1)
    local row=math.floor(step/2)%lanes; local right=(step%2==0)
    if row%2==1 then right=not right end
    return right and radius or -radius,-radius+row*(radius*2/(lanes-1))
end
function Core.equipmentName(v)
    if type(v)=="table" then v=v.Type or v.Name end
    if type(v)~="string" or v=="" then return nil end
    return v
end
function Core.questOption(text)
    if type(text)~="string" then return false end
    local t=text:lower()
    for _,word in ipairs({"buy","purchase","ticket","robux","купить","билет","skip","cancel","abandon","decline","quit","reset","delete","reroll","replace","give up","отмен","пропуст"}) do
        if t:find(word,1,true) then return false end
    end
    return t:find("talk to",1,true)~=nil or t:find("quest",1,true)~=nil
        or t:find("claim reward",1,true)~=nil or t:find("поговор",1,true)~=nil
        or t:find("задани",1,true)~=nil
end
function Core.npcName(name)
    if type(name)~="string" then return "" end
    return (name:gsub("^Gifted ",""))
end
function Core.activeQuestNames(active)
    local names={};local seen={}
    for key,v in pairs(type(active)=="table" and active or {}) do
        local name=type(v)=="table" and v.Name or type(v)=="string" and v or (v==true and type(key)=="string" and key)
        if type(name)=="string" and not seen[name] then names[#names+1]=name;seen[name]=true end
    end
    table.sort(names);return names
end
function Core.questIdentity(quests)
    if type(quests)~="table" then return "unavailable" end
    local completed={}
    for key,v in pairs(type(quests.Completed)=="table" and quests.Completed or {}) do
        if v~=false then completed[#completed+1]=type(v)=="table" and (v.Name or tostring(key)) or type(v)=="string" and v or tostring(key) end
    end
    table.sort(completed)
    return table.concat(Core.activeQuestNames(quests.Active),"|").."/"..table.concat(completed,"|")
end
function Core.goalStatus(plan,recipes,inventory)
    local out={}
    for _,item in ipairs(plan.Goals or {}) do
        local recipe=recipes[item];local status={Automatic=recipe~=nil,Missing={}}
        if recipe then
            status.Honey=recipe.Cost
            for key,n in pairs(recipe.Materials) do if (inventory[key] or 0)<n then status.Missing[key]=n-(inventory[key] or 0) end end
        else status.Reason="Ручной шаг: рецепт или маршрут не подтверждён" end
        out[item]=status
    end
    return out
end
function Core.upgradeRank(category,equipped,owned)
    local ranks=Core.ItemRanks[category];if not ranks then return nil end
    local name=Core.equipmentName(equipped);local current=name and ranks[name]
    if not current then return nil end -- Unknown late-game gear is never assumed to be starter gear.
    for item,has in pairs(owned or {}) do
        if has==true and ranks[item] then current=math.max(current,ranks[item]) end
    end
    return current
end
function Core.stage(bees)
    if bees>=35 then return "35+ пчёл: текущая сборка и квесты"
    elseif bees>=25 then return "25–34 пчелы: верхние поля"
    elseif bees>=15 then return "15–24 пчелы: средние поля"
    elseif bees>=10 then return "10–14 пчёл"
    elseif bees>=5 then return "5–9 пчёл" end
    return "Начало: до 5 пчёл"
end
function Core.preset(name)
    local c=Core.defaults()
    if name=="early_blue" or name=="early_red" or name=="blue_progression" or name=="red_progression" then
        local blue=name=="early_blue" or name=="blue_progression"
        c.Progression.Color=blue and "Blue" or "Red"
        c.Progression.GearGoals=blue and {"Porcelain Dipper","Porcelain Port-O-Hive","Bubble Mask","Diamond Mask","Coconut Canister","Petal Belt","Tide Popper"}
            or {"Porcelain Dipper","Porcelain Port-O-Hive","Fire Mask","Demon Mask","Coconut Canister","Petal Belt","Dark Scythe"}
        c.Progression.DesiredBees=blue and {Music=3,Baby=2,Carpenter=3,Bubble=4,Frosty=3,Bucko=1,Commander=1,Looker=1,Ninja=1,Diamond=1,Tadpole=8,Buoyant=12}
            or {Music=3,Baby=2,Carpenter=3,Riley=1,Rage=1,Commander=1,Looker=1,Shy=2,Fire=3,Precise=8,Spicy=10,Vector=2}
        c.Farm.Strategy=blue and "EarlyBlue" or "EarlyRed"
        c.Farm.Field=blue and "Blue Flower Field" or "Mushroom Field"
        c.Quests.NPCWeights["Bucko Bee"]=blue and 70 or 35
        c.Quests.NPCWeights["Riley Bee"]=blue and 35 or 70
        c.Farm.Bubbles=blue;c.Farm.Flames=not blue
        c.Hive.Eggs={"Basic"};c.Hive.Reroll=false;c.Hive.Feed=true;c.Quests.FeedForQuests=true
        c.Hive.Reserves.Diamond=5;c.Hive.Reserves.Star=99;c.Hive.Reserves.Gold=5
        c.Hive.Reserves.SuperSmoothie=99;c.Hive.Reserves.Glitter=100
        c.Hive.Reserves.Glue=100;c.Hive.Reserves.Oil=150;c.Hive.Reserves.Enzymes=150
        c.Hive.Reserves.BlueExtract=250;c.Hive.Reserves.RedExtract=250
        c.Hive.Reserves.Stinger=500;c.Hive.Reserves.TropicalDrink=150
        c.Quests.NPCSeconds=120;c.Toys.ScanSeconds=180;c.Hive.FeedInterval=120;c.Shop.Interval=120
        c.Planters.Cycles=blue and {{Planter="Paper Planter",Fields={"Blue Flower Field","Bamboo Field","Pine Tree Forest"}}}
            or {{Planter="Paper Planter",Fields={"Mushroom Field","Strawberry Field","Rose Field"}}}
        c.Convert.AtPercent=blue and 92 or 85;c.Farm.Clouds=blue;c.Farm.Balloons=blue
        c.Shop.HoneyReserve=0;c.Shop.ReservePercent=15
        c.Shop.MaxSinglePurchase=30000000000
    elseif name=="quests" then c.Quests.NPCSeconds=25;c.Farm.SwitchSeconds=20
    elseif name=="honey" then c.Farm.FieldMode="Best";c.Farm.Strategy="Honey";c.Combat.Enabled=false;c.Quests.Enabled=false
    elseif name=="manual_budget" then c.Shop.Enabled=false;c.Hive.Feed=false;c.Hive.Reroll=false;c.Quests.FeedForQuests=false
    elseif name~="balanced" then return nil,"Unknown preset" end
    return c
end
-- Evidence and policy are independent of Roblox/executor APIs.
function Core.validServerStats(t)
    return type(t)=="table" and Core.finite(t.Honey) and t.Honey>=0
        and type(t.Eggs)=="table" and Core.equipmentName(t.EquippedCollector)~=nil
        and Core.equipmentName(t.EquippedBackpack)~=nil
end
function Core.cellEvidence(serverOK,bee,visibleType,previous,sequence)
    local occupied=type(visibleType)=="string" and visibleType~="" and visibleType~="Empty" and visibleType~="None"
    if type(bee)=="table" and Core.equipmentName(bee.Type) then
        return {Known=true,Bee=Core.copy(bee),Empty=false,Sequence=sequence}
    end
    local visibleEmpty=visibleType=="" or visibleType=="Empty" or visibleType=="None"
    local candidate=serverOK and bee==nil and visibleEmpty and not occupied
    local confirmed=candidate and previous and ((previous.Candidate and previous.Sequence<sequence) or previous.Empty)
    return {Known=confirmed==true,Bee=occupied and {Type=visibleType} or nil,
        Empty=confirmed==true,Candidate=candidate==true,Sequence=sequence}
end
function Core.reserveSpend(session,config,cost,honey,inventory,materials)
    if not Core.canAfford(config,cost,honey,session.Spent,inventory,materials) then return false end
    session.Spent=session.Spent+cost -- Charged before dispatch; ambiguous results never refund automatically.
    return true
end
function Core.purchasePolicy(config,plan,item,materials,goalCost)
    local policy=Core.copy(config)
    if not config.Progression.Enabled or not config.Progression.ReserveForGoal then return policy end
    local primary=plan and plan.Goals and plan.Goals[1]
    if item==primary then
        -- These materials were saved for this explicit goal, and may now be used for its recipe.
        for key in pairs(materials or {}) do policy.Hive.Reserves[key]=0 end
    elseif plan and (plan.Stage=="Spirit" or plan.Stage=="Specialize" or plan.Stage=="Endgame") and Core.finite(goalCost) then
        policy.Shop.HoneyReserve=math.max(policy.Shop.HoneyReserve,goalCost)
    end
    return policy
end
function Core.questFingerprint(quests)
    local function walk(t,depth)
        if type(t)~="table" then return type(t)..":"..tostring(t) end
        if depth==0 then return "depth-limit" end
        local out={};for k,v in pairs(t) do if type(v)~="function" then out[#out+1]=tostring(k).."="..walk(v,depth-1) end end
        table.sort(out);return "{"..table.concat(out,"|").."}"
    end
    return walk(quests,6)
end
function Core.plan(config,snapshot,stats,owned)
    local s=snapshot or {};stats=stats or {};owned=owned or {}
    local n=s.Bees or 0;local collector=Core.ItemRanks.Collector[s.Collector];local bag=Core.ItemRanks.Backpack[s.Backpack]
    local counts,gifted={},{};local totalLevel,levels=0,0
    for _,cell in ipairs(s.Cells or {}) do if cell.Bee then
        local b=cell.Bee;local name=type(b.Type)=="string" and b.Type:gsub("Bee$","")
        if name then counts[name]=(counts[name] or 0)+1;if b.Gifted==true then gifted[name]=true end end
        local lv=tonumber(b.Lvl or b.Level);if lv then totalLevel=totalLevel+lv;levels=levels+1 end
    end end
    local unique=0;for _ in pairs(gifted) do unique=unique+1 end
    local star=stats.StarAmulet or (type(stats.Amulets)=="table" and stats.Amulets.Star)
    local starName=Core.equipmentName(star);local ssa=starName=="Supreme" or starName=="Supreme Star Amulet"
    local stage="Starter"
    if collector and bag then
        if n>=35 and collector>=12 and bag>=10 then stage="Spirit"
        elseif n>=25 and collector>=9 and bag>=7 then stage="Porcelain"
        elseif n>=10 and collector>=3 then stage="Foundation" end
        if ssa and n>=40 and collector>=12 and bag>=10 then stage="Specialize" end
        if ssa and n>=45 and collector>=14 and bag>=10 then stage="Endgame" end
    else stage="Unknown" end
    local targets={Starter=3,Foundation=6,Porcelain=8,Spirit=10,Specialize=12,Endgame=15,Unknown=1}
    local p={Stage=stage,Color=config.Progression.Color,SSA=ssa,GiftedTypes=unique,Bees=counts,
        TargetLevel=math.min(targets[stage],config.Progression.MaxFeedLevel),MissingBees={},Goals={},
        AverageLevel=levels>0 and totalLevel/levels or nil,Blockers={}}
    p.Specialized=ssa and n>=40 and stage~="Unknown"
    if config.Progression.PreserveMixedUntilSSA and not ssa then
        p.Blockers[#p.Blockers+1]="SSA не подтверждён: сохраняем смешанный улей и уникальные gifted-типы"
    end
    local desired=p.Specialized and config.Progression.DesiredBees or {Music=2,Baby=1,Carpenter=2,Commander=1,Looker=1,Rage=1,Bucko=1,Riley=1}
    for name,amount in pairs(desired) do if (counts[name] or 0)<amount then p.MissingBees[name]=amount-(counts[name] or 0) end end
    for _,item in ipairs(config.Progression.GearGoals) do
        local has=owned[item]==true or s.Collector==item or s.Backpack==item
        local category=Core.ItemRanks.Collector[item] and "Collector" or Core.ItemRanks.Backpack[item] and "Backpack"
        if category and Core.upgradeRank(category,s[category]) and Core.upgradeRank(category,s[category])>=Core.ItemRanks[category][item] then has=true end
        if not has then p.Goals[#p.Goals+1]=item end
    end
    if stage=="Unknown" then p.Blockers[#p.Blockers+1]="Экипировка не распознана: траты и перестройка улья остановлены" end
    if n>=25 and #(s.Cells or {})<=n and n<50 then p.Blockers[#p.Blockers+1]="Нужна новая ячейка улья: купить вручную в игре" end
    p.NextGoal=p.Goals[1] or (n<25 and "Доступные ячейки, квесты и снаряжение" or "Квесты, уровни пчёл и материалы")
    if p.AverageLevel and p.AverageLevel<p.TargetLevel then p.NextGoal="Уровень улья "..p.TargetLevel.."; затем "..p.NextGoal end
    if stage=="Spirit" and not ssa then p.NextGoal="Spirit Bear / уникальные gifted-типы / SSA; "..p.NextGoal end
    return p
end
return Core

end)()

local Runtime = (function()
-- Roblox integration. All game-specific calls are isolated here.
local Runtime = {}
local unpackArgs = table.unpack or unpack
local function keys(t)
    local out={}; for k in pairs(t or {}) do out[#out+1]=tostring(k) end; table.sort(out); return out
end
local function value(obj)
    if obj and obj:IsA("ValueBase") then return obj.Value end
    return nil
end
local function position(obj)
    if typeof(obj)=="Vector3" then return obj end
    if typeof(obj)=="CFrame" then return obj.Position end
    if typeof(obj)~="Instance" then return nil end
    if obj:IsA("BasePart") then return obj.Position end
    if obj:IsA("Model") then local p=obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart",true);return p and p.Position end
    if obj:IsA("ValueBase") then return position(obj.Value) end
    return nil
end
local function get(t,...)
    for _,k in ipairs({...}) do if type(t)~="table" then return nil end;t=t[k] end;return t
end

function Runtime.new(Core,config,env)
    local app={Core=Core,Config=Core.copy(config),Env=env,Running=false,Unloaded=false,
        Generation=0,Connections={},Log={},Modules={},Busy={},Rate={},Next={},Blocked={},
        Snapshot={Inventory={},Bees=0,Tasks={}},SnapshotAt=-math.huge,Stats={},
        Profile="balanced",MemoryProfiles={},GearFloor={},TokenAttempts=setmetatable({},{__mode="k"}),
        SparkleTargets={},SparkleAttempts=setmetatable({},{__mode="k"}),CellEvidence={},RouteFailures={},FieldFailures={},Owned={},
        State={Toys={},PlanterSteps={},Consumables={}},Session={Spent=0,Food=0,Rerolls=0,
            Started=os.clock(),Earned=0,Tokens=0,Conversions=0,Deaths=0},
        LastFieldAt=0,Field=nil,PatternStep=0,RotationIndex=1,LastRotation=os.clock(),LastMaintenanceAt=os.clock(),
        Status="Остановлен",TaskName="—",Errors=0,Retreating=false}
    local S={};app.Services=S
    for _,name in ipairs({"Players","ReplicatedStorage","TweenService","PathfindingService",
        "UserInputService","HttpService","VirtualUser","VirtualInputManager","TeleportService","CoreGui","GuiService"}) do
        S[name]=game:GetService(name)
    end
    local player=S.Players.LocalPlayer;app.Player=player
    app.RootPath="BSS_AutoProgress/"..tostring(player.UserId)
    local api={};app.Files=api
    local globalFiles={readfile=readfile,writefile=writefile,makefolder=makefolder,isfolder=isfolder,
        isfile=isfile,listfiles=listfiles,delfile=delfile,setclipboard=setclipboard}
    for _,name in ipairs({"readfile","writefile","makefolder","isfolder","isfile","listfiles","delfile","setclipboard"}) do
        api[name]=env[name] or _G[name] or globalFiles[name]
    end
    app.HasFiles=type(api.readfile)=="function" and type(api.writefile)=="function" and type(api.makefolder)=="function"

    function app:log(level,message)
        self.Log[#self.Log+1]={Time=os.date("%H:%M:%S"),Level=level,Message=tostring(message)}
        if #self.Log>200 then table.remove(self.Log,1) end
        if level=="ERROR" then warn("[Пасечник] "..tostring(message)) end
    end
    function app:block(key,message)
        if self.Blocked[key]~=message then self.Blocked[key]=message;self:log("INFO",key..": "..message) end
    end
    function app:clearBlock(key) self.Blocked[key]=nil end
    function app:identityCall(fn,...)
        local getter=env.getthreadidentity or env.getidentity or getthreadidentity or getidentity
        local setter=env.setthreadidentity or env.setidentity or setthreadidentity or setidentity
        local old
        if type(getter)=="function" then pcall(function() old=getter() end) end
        if old and type(setter)=="function" then pcall(setter,2) end
        local result={pcall(fn,...)}
        if old and type(setter)=="function" then pcall(setter,old) end
        return unpackArgs(result)
    end
    function app:guard(key,fn,timeout,ctx)
        if self.Busy[key] then return false,"Previous call still in flight: "..key end
        local count=0;for _ in pairs(self.Busy) do count=count+1 end
        if count>=6 then return false,"Too many calls in flight" end
        local token={done=false};self.Busy[key]=token
        task.spawn(function()
            if ctx and not ctx:valid() then token.result={false,"cancelled"};token.done=true;self.Busy[key]=nil;return end
            token.result={self:identityCall(fn)};token.done=true
            if self.Busy[key]==token then self.Busy[key]=nil end
        end)
        local deadline=os.clock()+(timeout or self.Config.General.RemoteTimeout)
        while not token.done and os.clock()<deadline do
            if self.Unloaded or (ctx and not ctx:valid()) then return false,"cancelled" end
            task.wait(0.05)
        end
        if not token.done then return false,"Timeout: "..key.." (no duplicate request will be sent while it is in flight)" end
        return unpackArgs(token.result)
    end
    local paths={
        ClientStatCache={"ClientStatCache"},Quests={"Quests"},StatTools={"StatTools"},
        EggTypes={"EggTypes"},BeeTypes={"BeeTypes"},Collectors={"Collectors"},Backpacks={"Backpacks"},
        Accessories={"Accessories"},PlanterTypes={"PlanterTypes"},LocalPlanters={"LocalPlanters"},
        ClientMonsterTools={"ClientMonsterTools"},OsTime={"OsTime"},Events={"Events"},
        CollectorPackage={"ItemPackages","Collector"},BackpackPackage={"ItemPackages","Backpack"},
        AccessoryPackage={"ItemPackages","Accessory"},
        NPCs={"Activatables","NPCs"},ToyActivation={"Activatables","Toys"},
    }
    function app:module(name)
        if self.Modules[name]~=nil then return self.Modules[name] or nil end
        if os.clock()<(self.Next["module:"..name] or 0) then return nil end
        local obj=S.ReplicatedStorage
        for _,part in ipairs(paths[name] or {name}) do obj=obj and obj:FindFirstChild(part) end
        if not obj or not obj:IsA("ModuleScript") then self.Next["module:"..name]=os.clock()+15;return nil end
        local ok,result=self:guard("require:"..name,function() return require(obj) end,8)
        if ok then self.Modules[name]=result;return result end
        self.Next["module:"..name]=os.clock()+30;self:block("module:"..name,tostring(result));return nil
    end
    function app:remote(name,args,ctx,gap)
        if ctx and not ctx:valid() then return false,"cancelled" end
        local now=os.clock()
        if now-(self.Rate[name] or -math.huge)<(gap or 0.6) then return false,"rate limited: "..name end
        if self.Busy["remote:"..name] then return false,"in flight: "..name end
        self.Rate[name]=now
        local events=S.ReplicatedStorage:FindFirstChild("Events")
        local event=events and events:FindFirstChild(name)
        local function send()
            if ctx and not ctx:valid() then error("cancelled before dispatch") end
            if event and event:IsA("RemoteEvent") then event:FireServer(unpackArgs(args));return true end
            if event and event:IsA("RemoteFunction") then return event:InvokeServer(unpackArgs(args)) end
            local wrapper=self:module("Events")
            if type(wrapper)=="table" and type(wrapper.ClientCall)=="function" then
                return wrapper.ClientCall(name,unpackArgs(args))
            end
            error("Missing remote/interface: "..name)
        end
        local ok,result=self:guard("remote:"..name,send,self.Config.General.RemoteTimeout,ctx)
        if ok and result==false then ok=false;result="server rejected request" end
        if not ok then self:block("remote:"..name,tostring(result)) else self:clearBlock("remote:"..name) end
        return ok,result
    end
    function app:character()
        local c=player.Character;local h=c and c:FindFirstChildOfClass("Humanoid")
        local r=c and c:FindFirstChild("HumanoidRootPart")
        if h and r and h.Health>0 then return c,h,r end
        return nil
    end
    function app:cancelMove()
        if self.Tween then pcall(function() self.Tween:Cancel() end);self.Tween=nil end
        local _,h,r=self:character();if h and r then h:MoveTo(r.Position) end
    end
    function app:pause(reason)
        self.Running=false;self.Generation=self.Generation+1;self:cancelMove()
        self.TaskName="—";self.Status=reason or "Пауза"
    end
    function app:resetDisplayStats()
        -- Spending/food/reroll budgets deliberately survive a display reset.
        self.InitialTotal=get(self.Stats,"Totals","Honey")
        self.Session.Started=os.clock();self.Session.Earned=0;self.Session.Tokens=0
        self.Session.Conversions=0;self.Session.Deaths=0
        self:log("INFO","Статистика сброшена; лимиты расходов сохранены")
    end
    function app:start()
        if self.Unloaded then return false,"Script unloaded" end
        if self.PendingTransaction then return false,"Неподтверждённая трата: проверь Диагностику и состояние в игре" end
        self.Generation=self.Generation+1;self.Running=true;self.Errors=0;self.DigWatch=nil;self.Status="Запуск";return true
    end
    function app:setConfig(c,pause)
        local clean,err=Core.validate(c);if not clean then return false,err end
        if pause then self:pause("Конфиг загружен; нажми Старт") else self.Generation=self.Generation+1;self:cancelMove() end
        self.Config=clean;self.Field=nil;self.LastFieldAt=0;self.PatternStep=0
        return true
    end
    function app:context(seconds,ignoreHealth)
        local ctx={app=self,generation=self.Generation,deadline=os.clock()+seconds,ignoreHealth=ignoreHealth}
        function ctx:valid()
            local a=self.app
            if a.Unloaded or not a.Running or a.Generation~=self.generation or os.clock()>self.deadline then return false end
            local _,h=a:character();if not h then return false end
            if not self.ignoreHealth and h.Health/h.MaxHealth*100<a.Config.Combat.RetreatPercent then return false end
            return true
        end
        function ctx:wait(seconds)
            local untilTime=os.clock()+seconds
            while os.clock()<untilTime do if not self:valid() then return false end;task.wait(math.min(0.1,untilTime-os.clock())) end
            return self:valid()
        end
        return ctx
    end
    function app:move(dest,ctx,localMove)
        if not dest or not ctx:valid() then return false end
        local _,h,r=self:character();if not r then return false end
        local target=dest;local distance=(target-r.Position).Magnitude
        local routeKey=string.format("route:%d:%d:%d",math.floor(target.X/5),math.floor(target.Y/5),math.floor(target.Z/5))
        if os.clock()<(self.RouteFailures[routeKey] or 0) then return false end
        local function failed()
            self.RouteFailures[routeKey]=os.clock()+self.Config.Progression.TravelRetry
            self:block(routeKey,"Маршрут недоступен; повтор отложен");self:cancelMove();return false
        end
        if distance<=self.Config.Travel.Tolerance then return true end
        self:cancelMove()
        local mode=localMove and "Walk" or self.Config.Travel.Mode
        local timeout=math.min(self.Config.Travel.Timeout,math.max(3,distance/math.max(h.WalkSpeed,1)+4))
        local deadline=os.clock()+timeout
        if mode=="Teleport" then
            r.CFrame=CFrame.new(target);return ctx:wait(0.2)
        elseif mode=="Tween" then
            local duration=math.max(0.1,distance/self.Config.Travel.Speed)
            local tween=S.TweenService:Create(r,TweenInfo.new(duration,Enum.EasingStyle.Linear),{CFrame=CFrame.new(target)})
            self.Tween=tween;tween:Play()
            while ctx:valid() and os.clock()<deadline do
                if (r.Position-target).Magnitude<=self.Config.Travel.Tolerance then tween:Cancel();self.Tween=nil;return true end
                task.wait(0.08)
            end
            tween:Cancel();self.Tween=nil;return failed()
        end
        local points={target}
        if not localMove and distance>25 then
            local path=S.PathfindingService:CreatePath({AgentRadius=2,AgentHeight=5,AgentCanJump=true})
            local ok=self:guard("path",function() path:ComputeAsync(r.Position,target) end,5,ctx)
            if ok and path.Status==Enum.PathStatus.Success then
                points={};for _,p in ipairs(path:GetWaypoints()) do points[#points+1]=p end
            else return failed() end
        end
        for _,p in ipairs(points) do
            if not ctx:valid() then break end
            local point=typeof(p)=="Vector3" and p or p.Position
            if typeof(p)~="Vector3" and p.Action==Enum.PathWaypointAction.Jump then h.Jump=true end
            h:MoveTo(point)
            local last=r.Position;local lastMove=os.clock()
            while ctx:valid() and os.clock()<deadline and (r.Position-point).Magnitude>self.Config.Travel.Tolerance do
                if (r.Position-last).Magnitude>1 then last=r.Position;lastMove=os.clock() end
                if os.clock()-lastMove>self.Config.Travel.StuckSeconds then
                    h.Jump=true;return failed()
                end
                task.wait(0.1)
            end
            if os.clock()>=deadline then break end
        end
        local reached=ctx:valid() and (r.Position-target).Magnitude<=self.Config.Travel.Tolerance+1
        self:cancelMove();if reached then self:clearBlock(routeKey);return true end
        return failed()
    end
    function app:ownHive()
        local ref=player:FindFirstChild("Honeycomb");local hive=value(ref)
        if typeof(hive)=="Instance" and hive.Parent then return hive end
        local folder=workspace:FindFirstChild("Honeycombs")
        for _,v in ipairs(folder and folder:GetChildren() or {}) do if value(v:FindFirstChild("Owner"))==player then return v end end
        return nil
    end
    function app:hivePosition()
        local p=position(player:FindFirstChild("SpawnPos"));if p then return p end
        local hive=self:ownHive();return hive and (position(hive:FindFirstChild("SpawnPos")) or position(hive:FindFirstChild("Platform")))
    end
    function app:beeCells(stats)
        local hive=self:ownHive();local cells=hive and hive:FindFirstChild("Cells");local out={}
        local tools=self:module("StatTools")
        for _,cell in ipairs(cells and cells:GetChildren() or {}) do
                local x,y=cell.Name:match("^C(%d+),(%d+)$")
            if x then
                x,y=tonumber(x),tonumber(y);local bee,serverOK
                if type(tools)=="table" and type(tools.GetBeeFile)=="function" and type(stats)=="table" then
                    local ok,b=self:identityCall(tools.GetBeeFile,stats,x,y)
                    if ok and (b==nil or type(b)=="table") then bee=b;serverOK=self.ServerStats==stats and self.LastServerAt and os.clock()-self.LastServerAt<8 end
                end
                local tag=cell:FindFirstChild("CellType") or cell:FindFirstChild("BeeType")
                local evidence=Core.cellEvidence(serverOK,bee,value(tag),self.CellEvidence[cell.Name],self.ServerSequence or 0)
                self.CellEvidence[cell.Name]=evidence
                out[#out+1]={X=x,Y=y,Known=evidence.Known,Bee=evidence.Bee,Empty=evidence.Empty,Cell=cell}
            end
        end
        table.sort(out,function(a,b) return a.Y==b.Y and a.X<b.X or a.Y<b.Y end)
        return out
    end
    function app:fields()
        local folder=workspace:FindFirstChild("FlowerZones");local out={}
        for _,p in ipairs(folder and folder:GetChildren() or {}) do
            if p:IsA("BasePart") then
                local info=Core.FieldInfo[p.Name];local color=value(p:FindFirstChild("ColorGroup"))
                out[#out+1]={Name=p.Name,Part=p,Color=color or (info and info[2]) or "White",MinBees=info and info[1],
                    Unreachable=os.clock()<(self.FieldFailures[p.Name] or 0)}
            end
        end;table.sort(out,function(a,b) return a.Name<b.Name end);return out
    end
    function app:atField(pos,field,margin)
        if not pos or not field or not field.Part.Parent then return false end
        local p=field.Part.CFrame:PointToObjectSpace(pos);local size=field.Part.Size
        return math.abs(p.X)<=size.X/2+(margin or 0) and math.abs(p.Z)<=size.Z/2+(margin or 0)
            and math.abs(p.Y)<25
    end
    function app:nearestField(pos)
        local best,dist
        for _,f in ipairs(self:fields()) do
            if self:atField(pos,f,3) then return f end
            local d=(f.Part.Position-pos).Magnitude;if not dist or d<dist then best,dist=f,d end
        end;return best
    end
    function app:readQuests(stats)
        local out={};if not self.Config.Quests.Enabled then return out end
        local q=self:module("Quests")
        if type(q)~="table" or type(q.Get)~="function" or type(q.Progress)~="function" then
            self:block("quests","Quests.Get / Progress unavailable");return out
        end
        local failures=0
        for _,name in ipairs(Core.activeQuestNames(get(stats,"Quests","Active"))) do
            if name then
                local ok,data=self:identityCall(q.Get,q,name)
                if not ok or type(data)~="table" then ok,data=self:identityCall(q.Get,name) end
                local good,progress=self:identityCall(q.Progress,q,name,stats)
                if not good or type(progress)~="table" then good,progress=self:identityCall(q.Progress,name,stats) end
                if not ok or not good or type(data)~="table" or type(progress)~="table" then failures=failures+1 end
                if ok and good and type(data)=="table" and type(progress)=="table" and not data.Hidden
                    and (self.Config.Quests.Repeatable or not data.Repeatable)
                    and (self.Config.Quests.NPCWeights[Core.npcName(data.NPC)] or 0)>0
                    and (self.Config.Quests.Focus=="" or name==self.Config.Quests.Focus) then
                    for i,t in ipairs(type(data.Tasks)=="table" and data.Tasks or {}) do
                        local p=progress[i];local fraction=type(p)=="table" and tonumber(p[1])
                        if fraction and fraction<1 then
                            local description=t.Description
                            if type(description)=="function" then
                                local good,text=self:identityCall(description,stats);description=good and text or ""
                            end
                            local taskInfo={Name=name,NPC=Core.npcName(data.NPC),Type=t.Type,Zone=t.Zone,Color=t.Color,
                                MonsterType=t.MonsterType,Item=t.Item,Toy=t.Toy,Amount=t.Amount,
                                Done=tonumber(p[2]) or 0,Description=type(description)=="string" and description or ""}
                            out[#out+1]=taskInfo
                        end
                    end
                end
            end
        end
        if failures>0 then self:block("quests","Не удалось прочитать "..failures.." активных заданий; экспортируй диагностику")
        else self:clearBlock("quests") end
        return out
    end
    function app:authoritative(ctx)
        local ok,stats=self:remote("RetrievePlayerStats",{},ctx,0.2)
        if not ok or not Core.validServerStats(stats) then
            self:block("server-stats","Нет подтверждённого снимка сервера: траты запрещены")
            return false
        end
        self.ServerStats=stats;self.ServerSequence=(self.ServerSequence or 0)+1;self.LastServerAt=os.clock()
        self:clearBlock("server-stats");self.SnapshotAt=-math.huge;self:refresh(true)
        return true
    end
    function app:beginMutation(label,ctx,cost,materials,policy)
        if not ctx:valid() or self.PendingTransaction then return false end
        if self.Progress and self.Progress.Stage=="Unknown" then self:block("transaction","Экипировка не распознана: изменения остановлены");return false end
        if not self.LastServerAt or os.clock()-self.LastServerAt>3 then
            self:block("transaction","Снимок сервера устарел; операция отменена");return false
        end
        if cost and not Core.reserveSpend(self.Session,policy or self.Config,cost,self.Snapshot.Honey,self.Snapshot.Inventory,materials) then return false end
        self.PendingTransaction={Label=label,Cost=cost or 0,Sequence=self.ServerSequence,At=os.time()}
        self:saveState() -- Retain budget and ambiguous operation across re-injection.
        return true
    end
    function app:refresh(force)
        if not force and os.clock()-self.SnapshotAt<self.Config.General.StatsInterval then return self.Snapshot end
        self.SnapshotAt=os.clock()
        local stats;local cache=self:module("ClientStatCache")
        if type(cache)=="table" and type(cache.Get)=="function" then
            local ok,s=self:identityCall(cache.Get,cache)
            if ok and type(s)=="table" then stats=s end
        end
        if self.ServerStats and self.LastServerAt and os.clock()-self.LastServerAt<=8 then stats=self.ServerStats end
        -- Reading a client cache never advances authoritative freshness.
        if stats==self.ServerStats and self.LastServerAt then self.LastDataAt=self.LastServerAt end
        stats=stats or self.Stats;self.Stats=stats
        local core=player:FindFirstChild("CoreStats")
        local function stat(name)
            local v=value(core and core:FindFirstChild(name));return Core.number(v) or Core.number(stats[name])
        end
        local pollen,capacity=stat("Pollen"),stat("Capacity")
        local character=player.Character
        local label=character and character:FindFirstChild("ProgressLabel",true)
        if label and (label:IsA("TextLabel") or label:IsA("TextBox")) then
            local left,right=label.Text:match("([^/]+)/([^/]+)")
            pollen=pollen or Core.number(left);capacity=capacity or Core.number(right)
        end
        local cells=self:beeCells(stats);local count,totalLevel,levels=0,0,0
        for _,cell in ipairs(cells) do
            if cell.Bee then
                count=count+1;local lv=tonumber(cell.Bee.Lvl or cell.Bee.Level)
                if lv then totalLevel=totalLevel+lv;levels=levels+1 end
            end
        end
        local inventory={};for k,v in pairs(type(stats.Eggs)=="table" and stats.Eggs or {}) do
            if type(k)=="string" and Core.finite(v) then inventory[k]=v end
        end
        local honey=stat("Honey");local total=get(stats,"Totals","Honey")
        if Core.finite(honey) then self.LastHoney=honey end
        if Core.finite(total) then self.InitialTotal=self.InitialTotal or total;self.Session.Earned=math.max(0,total-self.InitialTotal) end
        self.Snapshot={Honey=honey,TotalHoney=total,Pollen=pollen,Capacity=capacity,Inventory=inventory,
            Bees=count,Cells=cells,AverageLevel=levels>0 and totalLevel/levels or nil,
            Collector=Core.equipmentName(stats.EquippedCollector),Backpack=Core.equipmentName(stats.EquippedBackpack),Tasks=self:readQuests(stats)}
        self.ProgressStage=Core.stage(count)
        if self.Config.Progression.Enabled then
            self.Progress=Core.plan(self.Config,self.Snapshot,stats,self.Owned or {})
            self.Progress.GoalStatus=Core.goalStatus(self.Progress,self.GoalRecipes or {},inventory)
            self.ProgressStage=self.Progress.Stage;self.NextGoal=self.Progress.NextGoal
        end
        for _,category in ipairs({"Collector","Backpack"}) do
            local rank=Core.upgradeRank(category,self.Snapshot[category])
            if rank then self.GearFloor[category]=math.max(self.GearFloor[category] or 0,rank) end
        end
        if not capacity or capacity<=0 or pollen==nil then self:block("capacity","Cannot read pollen/capacity; export diagnostics")
        else self:clearBlock("capacity") end
        return self.Snapshot
    end
    function app:due(key,seconds)
        local now=os.clock();if now<(self.Next[key] or 0) then return false end
        self.Next[key]=now+seconds;return true
    end
    function app:verify(label,ctx,send,predicate)
        local ok,err=send()
        if not ok then
            self:log("ERROR",label..": "..tostring(err))
            if self.PendingTransaction then self:pause("Операция не подтверждена; проверь состояние в игре") end
            return false
        end
        local untilTime=os.clock()+8
        while ctx:valid() and os.clock()<untilTime do
            if not ctx:wait(0.5) then break end
            if self:authoritative(ctx) and predicate() then
                self.PendingTransaction=nil;self:saveState();self:log("OK",label);return true
            end
        end
        self:log("INFO",label..": sent, result not confirmed by game state")
        if self.PendingTransaction then self:pause("Результат траты неизвестен; повтор запрещён") end
        return false
    end
    function app:useInventory(item,ctx,predicate,minimum)
        if not self:authoritative(ctx) then return false end
        local before=self.Snapshot.Inventory[item] or 0
        if before<=math.max(self.Config.Hive.Reserves[item] or 0,minimum or 0) then return false end
        if not self:beginMutation("Использование "..item,ctx) then return false end
        return self:verify("Использование "..item,ctx,function()
            return self:remote("PlayerActivesCommand",{{Name=item}},ctx,1)
        end,function()
            return (self.Snapshot.Inventory[item] or 0)<before and (not predicate or predicate())
        end)
    end
    function app:dig(ctx)
        if not ctx:valid() or not self:due("dig",self.Config.Farm.DigSeconds) then return end
        local c,h=self:character();if not c then return end
        local tool=c:FindFirstChildOfClass("Tool")
        local inventory=player:FindFirstChildOfClass("Backpack")
        if not tool then tool=inventory and inventory:FindFirstChildOfClass("Tool");if tool then h:EquipTool(tool) end end
        if not tool then self:block("dig","Инструмент не найден в персонаже/Backpack");return end
        local event=tool:FindFirstChild("ClickEvent",true)
        local ok,err=pcall(function()
            if event and event:IsA("RemoteEvent") then event:FireServer()
            else tool:Activate() end
        end)
        if not ok then self:block("dig",tostring(err));return end
        self.DigCommands=(self.DigCommands or 0)+1
        local core=player:FindFirstChild("CoreStats");local pollen=value(core and core:FindFirstChild("Pollen"))
        if Core.finite(pollen) and not self:shouldConvert() then
            local w=self.DigWatch
            if not w or pollen~=w.Pollen then
                if w and pollen>w.Pollen then self.DigGrowth=(self.DigGrowth or 0)+1;self:clearBlock("dig") end
                self.DigWatch={Pollen=pollen,At=os.clock(),Commands=self.DigCommands}
            elseif os.clock()-w.At>25 and self.DigCommands-w.Commands>=8 then
                self:block("dig","Команды отправляются, но пыльца не растёт 25 секунд")
                self:pause("Сбор не подтверждён; проверь инструмент и поле")
            end
        end
    end
    function app:tokens(ctx,center,radius,field,seconds)
        if not self.Config.Tokens.Enabled then return false end
        local folder=workspace:FindFirstChild("Collectibles");if not folder then return false end
        local _,_,root=self:character();if not root then return false end
        local best,bestScore;local scanned=0
        for _,p in ipairs(folder:GetChildren()) do
            scanned=scanned+1;if scanned>self.Config.Tokens.MaxScan then break end
            if p:IsA("BasePart") and p.Transparency<0.8 and os.clock()-(self.TokenAttempts[p] or -100)>self.Config.Tokens.RetrySeconds then
                local dist=(p.Position-root.Position).Magnitude
                local decal=p:FindFirstChildOfClass("Decal");local id=decal and tostring(decal.Texture):match("%d+") or ""
                if dist<=self.Config.Tokens.Detour and (p.Position-center).Magnitude<=radius
                    and math.abs(p.Position.Y-root.Position.Y)<10 and (not field or self:atField(p.Position,field,2))
                    and not Core.contains(self.Config.Tokens.Ignore,id) then
                    local score=(self.Config.Tokens.Priorities[id] or 0)*100-dist
                    if not bestScore or score>bestScore then best,bestScore=p,score end
                end
            end
        end
        if not best then return false end
        self.TokenAttempts[best]=os.clock();local deadline=os.clock()+(seconds or self.Config.Tokens.AttemptSeconds)
        local _,h,r=self:character();local dest=Vector3.new(best.Position.X,r.Position.Y,best.Position.Z)
        h:MoveTo(dest)
        while ctx:valid() and best.Parent and os.clock()<deadline do
            self:dig(ctx);if (r.Position-dest).Magnitude<2 then break end;task.wait(0.08)
        end
        self:cancelMove()
        if not best.Parent then self.Session.Tokens=self.Session.Tokens+1 end
        return true
    end
    function app:loot(ctx,pos,seconds)
        local deadline=os.clock()+seconds
        while ctx:valid() and os.clock()<deadline do
            self:tokens(ctx,pos,40,nil,0.7);ctx:wait(0.1)
        end
    end
    function app:claimHive(ctx)
        local hives=workspace:FindFirstChild("Honeycombs")
        for _,hive in ipairs(hives and hives:GetChildren() or {}) do
            if not value(hive:FindFirstChild("Owner")) then
                local id=value(hive:FindFirstChild("HiveID"));local pos=position(hive:FindFirstChild("SpawnPos"))
                if id and pos and self:move(pos,ctx) then
                    self:remote("ClaimHive",{id},ctx,2);ctx:wait(0.8)
                    if self:ownHive() then self:log("OK","Улей занят");return true end
                end
            end
        end
        self:block("hive","No confirmed free hive / ClaimHive response");return false
    end
    function app:shouldConvert()
        local s=self.Snapshot;return self.Config.Convert.Enabled and s.Capacity and s.Capacity>0 and s.Pollen
            and s.Pollen/s.Capacity*100>=self.Config.Convert.AtPercent
    end
    function app:convert(ctx)
        local s=self:refresh();local cfg=self.Config.Convert
        if cfg.MicroConverters and (s.Inventory["Micro-Converter"] or 0)>cfg.MicroReserve and self:due("micro",cfg.MicroInterval) then
            local before=s.Pollen
            if self:useInventory("Micro-Converter",ctx,function() return self.Snapshot.Pollen and self.Snapshot.Pollen<before end,cfg.MicroReserve) then return end
            if self.PendingTransaction then return end
        end
        local dest=self:hivePosition();if not dest then self:block("convert","Hive position unavailable");return end
        if not self:move(dest,ctx) then return end
        local started=os.clock();local changed=started;local last=s.Pollen;local attempts=0
        self.Status="Конвертация"
        while ctx:valid() and os.clock()-started<cfg.Timeout do
            s=self:refresh(true)
            if s.Pollen and s.Capacity and s.Pollen<=s.Capacity*cfg.ResumePercent/100 then
                if cfg.BalloonSeconds>0 then ctx:wait(cfg.BalloonSeconds) end
                self.Session.Conversions=self.Session.Conversions+1;return
            end
            if s.Pollen and last and s.Pollen<last then changed=os.clock() end
            last=s.Pollen or last
            local screen=player.PlayerGui:FindFirstChild("ScreenGui")
            local button=screen and screen:FindFirstChild("ActivateButton")
            local label=button and button:FindFirstChild("TextBox")
            local textValue=label and label.Text or ""
            local converting=textValue:lower():find("stop making honey",1,true)~=nil
            if not converting and os.clock()-changed>2 and attempts<3 and self:due("honey-toggle",5) then
                self:remote("PlayerHiveCommand",{"ToggleHoneyMaking"},ctx,3);attempts=attempts+1
            end
            if os.clock()-changed>cfg.StallSeconds then
                self:block("convert","Pollen is not decreasing; inspect hive/API/ActivateButton");self.Next.convert=os.clock()+30;return
            end
            ctx:wait(0.7)
        end
    end
    function app:nextNPC()
        local folder=workspace:FindFirstChild("NPCs");local best,weight
        for _,npc in ipairs(folder and folder:GetChildren() or {}) do
            local key=Core.npcName(npc.Name)
            local w=self.Config.Quests.NPCWeights[key] or 0
            local score=w+math.min(1000,os.clock()-((self.NPCLast or {})[npc.Name] or 0))/10
            local min=Core.NPCMinBees[key]
            local platform=npc:FindFirstChild("Platform")
            local alert=platform and platform:FindFirstChild("AlertPos")
            local gui=alert and alert:FindFirstChild("AlertGui")
            local imageLabel=gui and gui:FindFirstChildWhichIsA("ImageLabel",true)
            if w>0 and min and self.Snapshot.Bees>=min and imageLabel and imageLabel.ImageTransparency<0.1
                and os.clock()>(self.Next["npc:"..npc.Name] or 0) and (not weight or score>weight) then best,weight=npc,score end
        end;return best
    end
    function app:click(button,alternate)
        if not button or not button:IsA("GuiButton") or not button.Visible then return false end
        local ancestor=button.Parent
        while ancestor do
            if ancestor:IsA("GuiObject") and not ancestor.Visible then return false end
            if ancestor:IsA("ScreenGui") and not ancestor.Enabled then return false end
            ancestor=ancestor.Parent
        end
        local mode=type(alternate)=="number" and alternate or (alternate and 1 or 0)
        local event=mode==1 and button.Activated or button.MouseButton1Click
        local signal=env.firesignal or firesignal
        if mode<2 and type(signal)=="function" then
            local ok=pcall(signal,event)
            if ok then return true end
        end
        local connections=env.getconnections or getconnections
        if mode<3 and type(connections)=="function" then
            local ok,list=pcall(connections,event);local called=false
            if ok and type(list)=="table" then for _,connection in ipairs(list) do
                if connection.Enabled~=false and type(connection.Function)=="function" then
                    local good=self:identityCall(connection.Function);called=good or called
                end
            end end
            if called then return true end
        end
        if not button.Visible or button.AbsoluteSize.X<=0 then return false end
        local point=button.AbsolutePosition+button.AbsoluteSize/2
        local screen=button:FindFirstAncestorWhichIsA("ScreenGui")
        if screen and not screen.IgnoreGuiInset then local topLeft=S.GuiService:GetGuiInset();point=point+topLeft end
        local visible=self.Gui and self.Gui.Enabled
        if self.Gui then self.Gui.Enabled=false end
        local ok=pcall(function()
            S.VirtualInputManager:SendMouseButtonEvent(point.X,point.Y,0,true,game,0)
            S.VirtualInputManager:SendMouseButtonEvent(point.X,point.Y,0,false,game,0)
        end)
        if self.Gui then self.Gui.Enabled=visible end
        return ok
    end
    function app:talk(npc,ctx)
        self.NPCLast=self.NPCLast or {};self.NPCLast[npc.Name]=os.clock()
        self.Next["npc:"..npc.Name]=os.clock()+self.Config.Quests.NPCSeconds
        local pos=position(npc:FindFirstChild("Platform"));if not pos or not self:move(pos+Vector3.new(0,3,0),ctx) then return end
        if not self:authoritative(ctx) then return end
        local beforeQuests=Core.questIdentity(self.Stats.Quests)
        local mod=self:module("NPCs")
        if type(mod)~="table" or type(mod.ButtonEffect)~="function" then self:block("npc","Activatables.NPCs.ButtonEffect unavailable");return end
        local ok,err=self:guard("npc-dialog",function() return mod.ButtonEffect(player,npc) end,6,ctx)
        if not ok then
            local screen=player.PlayerGui:FindFirstChild("ScreenGui");local dialog=screen and screen:FindFirstChild("NPC")
            -- Some implementations wait for dialogue completion inside ButtonEffect.
            if not (dialog and dialog.Visible and ctx:valid()) then self:block("npc",tostring(err));return end
        end
        ctx:wait(0.4)
        local deadline=os.clock()+self.Config.Quests.DialogTimeout
        local seen=false;local lastText;local changedAt=os.clock()
        while ctx:valid() and os.clock()<deadline do
            local screen=player.PlayerGui:FindFirstChild("ScreenGui");local dialog=screen and screen:FindFirstChild("NPC")
            if dialog and dialog.Visible then
                seen=true
                local lines={}
                for _,obj in ipairs(dialog:GetDescendants()) do
                    if obj:IsA("TextLabel") and obj.Visible then lines[#lines+1]=obj.Text end
                end
                local text=table.concat(lines,"|")
                if text~=lastText then lastText=text;changedAt=os.clock() end
                local options=dialog:FindFirstChild("OptionFrame",true);local choice;local hasOptions=false
                if options and options.Visible then for _,button in ipairs(options:GetDescendants()) do
                    if button:IsA("TextButton") and button.Visible and button.Text~="" then
                        hasOptions=true
                        if Core.questOption(button.Text) then choice=button end
                    end
                end end
                local target=choice or (not hasOptions and dialog:FindFirstChild("ButtonOverlay",true))
                local mode=math.min(3,math.floor((os.clock()-changedAt)/2))
                if not target or not self:click(target,mode) then
                    self:block("npc","Не удалось продолжить диалог: "..npc.Name)
                    self:pause("Диалог требует выбора; проверь диагностику");return
                end
            elseif seen then break end
            ctx:wait(0.15)
        end
        local screen=player.PlayerGui:FindFirstChild("ScreenGui");local dialog=screen and screen:FindFirstChild("NPC")
        if dialog and dialog.Visible then
            self.Next["npc:"..npc.Name]=os.clock()+120
            self:block("npc","Диалог не закрылся за отведённое время: "..npc.Name)
            self:pause("Незавершённый диалог; автоматизация остановлена")
        end
        if seen and not (dialog and dialog.Visible) then
            local confirmed=false
            for _=1,4 do
                if not ctx:wait(0.5) then break end
                if self:authoritative(ctx) and Core.questIdentity(self.Stats.Quests)~=beforeQuests then confirmed=true;break end
            end
            if confirmed then self:clearBlock("npc");self:log("OK","Изменение квестов подтверждено: "..npc.Name)
            else self:block("npc","Окно закрылось, но изменение квестов не подтверждено: "..npc.Name);self.Next["npc:"..npc.Name]=os.clock()+300 end
        end
        if not seen then self:block("npc","Открытие окна диалога не подтверждено: "..npc.Name);self.Next["npc:"..npc.Name]=os.clock()+300 end
        self:refresh(true)
    end
    function app:hatch(ctx)
        if not self:authoritative(ctx) then return end
        local s=self.Snapshot;local target
        if s.Bees>=self.Config.Hive.TargetBees then return end
        for _,c in ipairs(s.Cells) do if c.Known and c.Empty and not c.Bee then target=c;break end end
        if not target then
            self:block("hatch","No confirmed empty cell; new hive-slot purchases require a separate verified binding");return
        end
        for _,egg in ipairs(self.Config.Hive.Eggs) do
            local count=s.Inventory[egg] or 0
            if count>(self.Config.Hive.Reserves[egg] or 0) then
                local dest=self:hivePosition();if not dest or not self:move(dest,ctx) then return end
                if not self:authoritative(ctx) then return end
                local empty=false
                for _,c in ipairs(self.Snapshot.Cells) do if c.X==target.X and c.Y==target.Y and c.Empty then empty=true end end
                if not empty or (self.Snapshot.Inventory[egg] or 0)<= (self.Config.Hive.Reserves[egg] or 0) then return end
                count=self.Snapshot.Inventory[egg]
                if not self:beginMutation("Вылупление "..egg,ctx) then return end
                self:verify("Вылупление "..egg,ctx,function()
                    return self:remote("ConstructHiveCellFromEgg",{target.X,target.Y,egg},ctx,2)
                end,function()
                    for _,c in ipairs(self.Snapshot.Cells) do
                        if c.X==target.X and c.Y==target.Y then return c.Known and c.Bee~=nil and (self.Snapshot.Inventory[egg] or 0)<count end
                    end
                    return false
                end)
                return
            end
        end
    end
    function app:feed(ctx,questTask)
        if not self:authoritative(ctx) then return end
        local cfg=self.Config.Hive;local s=self.Snapshot
        local item=questTask and questTask.Item or cfg.Food
        if type(item)~="string" then return end
        if not Core.contains(Core.Schema.Hive.Food.values,item) then
            self:block("feed","Not a supported bee food: "..item);return
        end
        local count=s.Inventory[item] or 0;local reserve=cfg.Reserves[item] or 0
        local available=math.min(count-reserve,cfg.MaxFoodSession-self.Session.Food)
        local n=math.min(math.floor(cfg.FeedBatch),math.floor(available))
        if questTask and tonumber(questTask.Amount) then n=math.min(n,math.max(0,questTask.Amount-questTask.Done)) end
        if n<1 then return end
        local best,bestLevel
        for _,c in ipairs(s.Cells) do
            local lv=c.Bee and tonumber(c.Bee.Lvl or c.Bee.Level)
            local targetLevel=self.Config.Progression.Enabled and self.Progress and self.Progress.TargetLevel or cfg.TargetLevel
            if lv and (questTask or lv<targetLevel) and (not bestLevel or lv<bestLevel) then best,bestLevel=c,lv end
        end
        if not best then return end
        local dest=self:hivePosition();if not dest or not self:move(dest,ctx) then return end
        if not self:authoritative(ctx) then return end
        count=self.Snapshot.Inventory[item] or 0
        local currentCell
        for _,cell in ipairs(self.Snapshot.Cells) do if cell.X==best.X and cell.Y==best.Y then currentCell=cell end end
        if not currentCell or not currentCell.Known or not currentCell.Bee or currentCell.Bee.Type~=best.Bee.Type then return end
        local level=tonumber(currentCell.Bee.Lvl or currentCell.Bee.Level)
        local target=self.Config.Progression.Enabled and self.Progress and self.Progress.TargetLevel or cfg.TargetLevel
        if not questTask and (not level or level>=target) then return end
        n=math.min(n,math.floor(count-reserve),math.floor(cfg.MaxFoodSession-self.Session.Food));if n<1 then return end
        if not self:beginMutation("Кормление "..item,ctx) then return end
        self.Session.Food=self.Session.Food+n;self:saveState()
        local ok=self:verify("Кормление "..item.." x"..n,ctx,function()
            return self:remote("ConstructHiveCellFromEgg",{best.X,best.Y,item,n,false},ctx,2)
        end,function() return (self.Snapshot.Inventory[item] or 0)<count end)
    end
    function app:reroll(ctx)
        if not self:authoritative(ctx) then return end
        if self.Config.Progression.PreserveMixedUntilSSA and not (self.Progress and self.Progress.Specialized) then
            self:block("reroll","Перестройка смешанного улья до подтверждения SSA отключена");return
        end
        local cfg=self.Config.Hive;local s=self.Snapshot
        if self.Session.Rerolls>=cfg.RerollMaxSession or (s.Inventory.RoyalJelly or 0)<=(cfg.Reserves.RoyalJelly or 0) then return end
        local types=self:module("BeeTypes");local counts={}
        for _,c in ipairs(s.Cells) do if c.Bee and type(c.Bee.Type)=="string" then counts[c.Bee.Type]=(counts[c.Bee.Type] or 0)+1 end end
        for _,c in ipairs(s.Cells) do
            local b=c.Bee
            if b and Core.contains(cfg.ReplaceTypes,b.Type) and (counts[b.Type] or 0)>(cfg.KeepTypes[b.Type] or 0)
                and (not cfg.PreserveGifted or b.Gifted==false) then
                local data
                if type(types)=="table" and type(types.Get)=="function" then local ok,d=pcall(types.Get,b.Type);if ok then data=d end end
                if data and (data.Rarity=="Common" or data.Rarity=="Rare") then
                    local before=s.Inventory.RoyalJelly;local pos=self:hivePosition();if not pos or not self:move(pos,ctx) then return end
                    if not self:authoritative(ctx) then return end
                    local stillValid=false
                    for _,cell in ipairs(self.Snapshot.Cells) do
                        local bee=cell.Bee
                        if cell.X==c.X and cell.Y==c.Y and bee and bee.Type==b.Type and bee.Gifted==false then stillValid=true end
                    end
                    if not stillValid or (self.Snapshot.Inventory.RoyalJelly or 0)<=(cfg.Reserves.RoyalJelly or 0) then return end
                    if not self:beginMutation("Royal Jelly",ctx) then return end
                    self.Session.Rerolls=self.Session.Rerolls+1;self:saveState()
                    local ok=self:verify("Royal Jelly: "..b.Type,ctx,function()
                        return self:remote("ConstructHiveCellFromEgg",{c.X,c.Y,"RoyalJelly"},ctx,2)
                    end,function() return (self.Snapshot.Inventory.RoyalJelly or 0)<before end)
                    return
                end
            end
        end
        self:block("reroll","No replaceable bee with confirmed rarity and gifted status")
    end
    function app:catalog()
        local out=Core.copy(Core.Catalog)
        for _,p in ipairs(self.Config.Shop.CustomPlan) do out[#out+1]=Core.copy(p) end
        return out
    end
    function app:modulePrice(item,category)
        local mod=self:module(category=="Eggs" and "EggTypes" or category=="Collector" and "Collectors"
            or category=="Backpack" and "Backpacks" or "Accessories")
        if type(mod)~="table" then return nil end
        local data
        if type(mod.Get)=="function" then local ok,d=self:identityCall(mod.Get,item);if ok then data=d end end
        if type(data)~="table" and type(mod.GetTypes)=="function" then
            local ok,all=self:identityCall(mod.GetTypes);if ok and type(all)=="table" then data=all[item] end
        end
        if type(data)~="table" then return nil end
        for _,key in ipairs({"Cost","Price","HoneyCost"}) do
            local p=data[key]
            if type(p)=="function" then local ok,n=self:identityCall(p,self.Stats);if ok then p=n end end
            if type(p)=="table" then p=p.Honey end
            p=Core.number(p);if p and p>0 then return p end
        end
        return nil
    end
    function app:shopPosition(item)
        for _,folderName in ipairs({"Shops","Collectors","Backpacks","Accessories"}) do
            local folder=workspace:FindFirstChild(folderName)
            if folder then
                local stand=folder:FindFirstChild(item,true)
                if stand then
                    local platform=stand:FindFirstChild("Platform",true)
                    local pos=position(platform) or position(stand)
                    if pos then return pos+Vector3.new(0,self.Config.Travel.Height,0) end
                end
            end
        end
        return nil
    end
    function app:recipe(item,category)
        local mod=self:module(category=="Eggs" and "EggTypes" or category=="Collector" and "Collectors" or category=="Backpack" and "Backpacks" or "Accessories")
        if type(mod)~="table" then return nil end
        local data
        if type(mod.Get)=="function" then local ok,d=self:identityCall(mod.Get,item);if ok then data=d end end
        if type(data)~="table" and type(mod.GetTypes)=="function" then
            local ok,t=self:identityCall(mod.GetTypes);if ok and type(t)=="table" then data=t[item] end
        end
        if type(data)~="table" then return nil end
        local price=data.Cost or data.Price or data.HoneyCost;local dynamic=type(price)=="function"
        if dynamic then local ok,v=self:identityCall(price,self.Stats);if not ok then return nil end;price=v end
        if category=="Eggs" and not dynamic then return nil end
        local materials={};local complete=type(price)=="table"
        if complete then
            for key,n in pairs(price) do
                if type(key)~="string" or not Core.finite(n) or n<0 then return nil end
                if key~="Honey" then materials[key]=n end
            end
            price=price.Honey
        end
        if not Core.finite(price) or price<=0 then return nil end
        local complex=category=="Accessory" or item=="Porcelain Port-O-Hive" or item=="Coconut Canister" or item=="Petal Wand" or item=="Tide Popper" or item=="Dark Scythe"
        if complex and not complete then return nil end
        return {Cost=price,Materials=materials,Slot=data.Slot}
    end
    function app:ownedEquipment(item,category)
        local pkg=self:module(category.."Package")
        if type(pkg)~="table" or type(pkg.PlayerHas)~="function" then return nil end
        local ok,result=self:identityCall(pkg.PlayerHas,{Type=item},self.Stats)
        if ok and type(result)=="boolean" then self.Owned[item]=result;return result end
        return nil
    end
    function app:equippedItem(category,slot)
        if category=="Accessory" then return Core.equipmentName(get(self.Stats,"EquippedAccessories",slot)) end
        return self.Snapshot[category]
    end
    function app:equipConfirmed(item,category,slot,ctx)
        if not self:authoritative(ctx) or self:ownedEquipment(item,category)~=true then return false end
        return self:verify("Надеть "..item,ctx,function()
            return self:remote("ItemPackageEvent",{"Equip",{Type=item,Category=category,Mute=true}},ctx,1)
        end,function() return self:equippedItem(category,slot)==item end)
    end
    function app:shop(ctx)
        if not self:authoritative(ctx) or self.PendingTransaction then return end
        local s=self.Snapshot;local cfg=self.Config.Shop;local owned={};self.Owned=owned
        local entries=self:catalog()
        local recommendations={
            {Item="Honey Mask",Category="Accessory",Rank=4,MinBees=25},
            {Item="Bubble Mask",Category="Accessory",Rank=4,MinBees=15},
            {Item="Fire Mask",Category="Accessory",Rank=4,MinBees=15},
            {Item="Diamond Mask",Category="Accessory",Rank=6,MinBees=35},
            {Item="Demon Mask",Category="Accessory",Rank=6,MinBees=35},
            {Item="Coconut Canister",Category="Backpack",Rank=11,MinBees=35},
            {Item="Petal Wand",Category="Collector",Rank=13,MinBees=35},
            {Item="Tide Popper",Category="Collector",Rank=14,MinBees=40},
            {Item="Dark Scythe",Category="Collector",Rank=14,MinBees=40}}
        for _,e in ipairs(recommendations) do
            if Core.contains(self.Config.Progression.GearGoals,e.Item) then entries[#entries+1]=e end
        end
        for _,category in ipairs({"Collector","Backpack"}) do
            for item in pairs(Core.ItemRanks[category]) do owned[item]=self:ownedEquipment(item,category) end
        end
        for _,e in ipairs(entries) do if e.Category=="Accessory" then owned[e.Item]=self:ownedEquipment(e.Item,e.Category) end end
        self.Progress=Core.plan(self.Config,s,self.Stats,owned);self.NextGoal=self.Progress.NextGoal
        local goalCost;self.Progress.GoalStatus={};self.GoalRecipes={}
        for _,item in ipairs(self.Progress.Goals) do
            local entry;for _,e in ipairs(entries) do if e.Item==item then entry=e;break end end
            local recipe=entry and self:recipe(item,entry.Category)
            local status={Automatic=entry~=nil and recipe~=nil,Missing={}}
            if recipe then
                self.GoalRecipes[item]=recipe
                status.Honey=recipe.Cost
                for key,n in pairs(recipe.Materials) do
                    if (s.Inventory[key] or 0)<n then status.Missing[key]=n-(s.Inventory[key] or 0) end
                end
                if item==self.Progress.Goals[1] then goalCost=recipe.Cost end
            else status.Reason="Нужна ручная покупка/проверка рецепта или специального доступа" end
            self.Progress.GoalStatus[item]=status
        end
        -- Equip the best confirmed owned item first, never the first low-rank item in the catalogue.
        for _,category in ipairs({"Collector","Backpack"}) do
            local ranks=Core.ItemRanks[category];local current=ranks[s[category]]
            if current then
                local bestOwned,bestRank=nil,current
                for item,rank in pairs(ranks) do if owned[item]==true and rank>bestRank and rank>=(self.GearFloor[category] or 0) then bestOwned,bestRank=item,rank end end
                if bestOwned then self:equipConfirmed(bestOwned,category,nil,ctx);return end
            end
        end
        local ownedAccessory
        for _,e in ipairs(entries) do if e.Category=="Accessory" and owned[e.Item]==true then
            local recipe=self:recipe(e.Item,e.Category)
            local current=recipe and self:equippedItem(e.Category,recipe.Slot)
            local rank=current and Core.AccessoryRanks[current]
            if not current and recipe and recipe.Slot and type(self.Stats.EquippedAccessories)=="table" then rank=0 end
            if rank and (e.Rank>rank or (e.Rank==rank and self.Progress.Goals[1]==e.Item and current~=e.Item)) and (not ownedAccessory or e.Rank>ownedAccessory.Entry.Rank) then ownedAccessory={Entry=e,Recipe=recipe} end
        end end
        if ownedAccessory then local e=ownedAccessory.Entry;self:equipConfirmed(e.Item,e.Category,ownedAccessory.Recipe.Slot,ctx);return end
        local best;local bestScore=-math.huge
        for _,e in ipairs(entries) do
            local recipe=self:recipe(e.Item,e.Category)
            local current=self:equippedItem(e.Category,recipe and recipe.Slot)
            local ranks=Core.ItemRanks[e.Category] or Core.AccessoryRanks
            local rank=current and ranks[current]
            if not current and e.Category=="Accessory" and recipe and recipe.Slot and type(self.Stats.EquippedAccessories)=="table" then rank=0 end
            if e.Category~="Accessory" and rank then rank=math.max(rank,self.GearFloor[e.Category] or 0) end
            if rank and (e.Rank>rank or (e.Category=="Accessory" and e.Rank==rank and self.Progress.Goals[1]==e.Item and current~=e.Item)) and s.Bees>=e.MinBees then
                if owned[e.Item]==false and recipe and Core.canAfford(Core.purchasePolicy(self.Config,self.Progress,e.Item,recipe.Materials,goalCost),recipe.Cost,s.Honey,self.Session.Spent,s.Inventory,recipe.Materials) then
                    local score=e.Rank-rank
                    if self.Progress.Goals[1]==e.Item then score=score+100 end
                    if score>bestScore then best,bestScore={Entry=e,Recipe=recipe},score end
                end
            end
        end
        if best then
            local e=best.Entry
            local pos=self:shopPosition(e.Item)
            if cfg.VisitShop and (not pos or not self:move(pos,ctx)) then
                self:block("shop-route","Магазин "..e.Item.." не найден/недоступен; купить вручную");return
            end
            if not self:authoritative(ctx) then return end
            local quote=self:recipe(e.Item,e.Category)
            if e.Category=="Accessory" and (not quote or not quote.Slot or type(self.Stats.EquippedAccessories)~="table") then return end
            local current=self:equippedItem(e.Category,quote and quote.Slot)
            local ranks=Core.ItemRanks[e.Category] or Core.AccessoryRanks
            local currentRank=current and ranks[current]
            if not quote or (current and not currentRank) or (currentRank and currentRank>e.Rank) or current==e.Item then return end
            if self:ownedEquipment(e.Item,e.Category)~=false then return end
            local policy=Core.purchasePolicy(self.Config,self.Progress,e.Item,quote.Materials,goalCost)
            if not self:beginMutation("Покупка "..e.Item,ctx,quote.Cost,quote.Materials,policy) then return end
            self.Next.shop=os.clock()+120
            local bought=self:verify("Покупка "..e.Item,ctx,function()
                return self:remote("ItemPackageEvent",{"Purchase",{Type=e.Item,Category=e.Category,Amount=1,Mute=true}},ctx,1)
            end,function() return self:ownedEquipment(e.Item,e.Category)==true end)
            if bought and ctx:valid() then self:equipConfirmed(e.Item,e.Category,quote.Slot,ctx) end
            return
        end
        if cfg.BuyBasicEggs and s.Bees<self.Config.Hive.TargetBees and (s.Inventory.Basic or 0)<cfg.EggStock then
            local empty=false;for _,cell in ipairs(s.Cells) do if cell.Known and cell.Empty and not cell.Bee then empty=true end end
            if not empty then return end
            if not self:authoritative(ctx) then return end
            local quote=self:recipe("Basic","Eggs")
            if not quote then self:block("egg-price","Текущая цена яйца не подтверждена: покупка вручную");return end
            if quote.Cost>cfg.MaxEggPrice then return end
            local before=self.Snapshot.Inventory.Basic or 0
            if not self:beginMutation("Basic Egg",ctx,quote.Cost,quote.Materials) then return end
            self:verify("Покупка Basic Egg",ctx,function()
                return self:remote("ItemPackageEvent",{"Purchase",{Type="Basic",Category="Eggs",Amount=1,Mute=true}},ctx,1)
            end,function() return (self.Snapshot.Inventory.Basic or 0)>before end)
        end
    end
    function app:toyReady(name)
        if not Core.FreeToys[name] then
            self:block("toy:"..tostring(name),"Not a recognized free toy; paid toys require a separate budget adapter");return false
        end
        local folder=workspace:FindFirstChild("Toys");local toy=folder and folder:FindFirstChild(name)
        if not toy then return false end
        local minimum=self.Config.Toys.MinBees[name]
        if minimum==nil or self.Snapshot.Bees<minimum then return false end
        local cd=self.Config.Toys.Cooldowns[name];if not cd or os.time()-(self.State.Toys[name] or 0)<cd then return false end
        local m=self:module("ToyActivation")
        if type(m)~="table" or type(m.ButtonText)~="function" then self:block("toys","Toy readiness interface unavailable");return false end
        local ok,_,color=self:identityCall(m.ButtonText,nil,toy)
        return ok and color~=nil and tostring(color)~="Red",toy
    end
    function app:useToy(name,ctx)
        local ready,toy=self:toyReady(name);if not ready then return end
        local pos=position(toy:FindFirstChild("Platform"));if not pos or not self:move(pos+Vector3.new(0,3,0),ctx) then return end
        local ok=self:remote("ToyEvent",{name},ctx,2)
        if not ok then return end
        ctx:wait(0.8)
        local stillReady=self:toyReady(name)
        if not stillReady then self.State.Toys[name]=os.time();self:log("OK","Использовано: "..name)
        else self.Next["toy:"..name]=os.clock()+120;self:log("INFO",name..": use not confirmed") end
        self:loot(ctx,pos,self.Config.Toys.LootSeconds)
    end
    function app:minePlanters()
        local m=self:module("LocalPlanters");if type(m)~="table" or type(m.LoadPlanter)~="function" then return nil end
        local upvalues=env.getupvalues or getupvalues or (debug and debug.getupvalues)
        if type(upvalues)~="function" then self:block("planters","Executor does not expose getupvalues");return nil end
        local ok,uv=pcall(upvalues,m.LoadPlanter);if not ok or type(uv)~="table" then return nil end
        local out={};local seen={};local recognized=false
        for _,v in pairs(uv) do
            if type(v)=="table" then
                local scanned=0
                for _,p in pairs(v) do
                    scanned=scanned+1;if scanned>500 then break end
                    if type(p)=="table" and p.IsMine==true and p.ActorID~=nil and p.Active and not p.Collected
                        and not seen[p.ActorID] then out[#out+1]=p;seen[p.ActorID]=true;recognized=true end
                end
            end
        end
        if not recognized and type(uv[4])=="table" and next(uv[4])==nil then recognized=true end
        return recognized and out or nil
    end
    function app:planterType(name)
        local m=self:module("PlanterTypes");if type(m)~="table" or type(m.GetTypes)~="function" then return nil end
        local ok,all=pcall(m.GetTypes);if not ok or type(all)~="table" then return nil end
        for key,d in pairs(all) do if type(d)=="table" and (d.DisplayName==name or key==name) then return d end end
        return nil
    end
    function app:planters(ctx)
        local cfg=self.Config.Planters;local mine=self:minePlanters()
        if not mine then self:block("planters","Local planter data unavailable");return end
        for _,p in ipairs(mine) do
            if Core.finite(p.GrowthPercent) and p.GrowthPercent>=cfg.HarvestPercent/100 then
                local pos=position(p.PotModel) or position(p.Pos)
                if pos and self:move(pos,ctx) then
                    local ok=self:remote("PlanterModelCollect",{p.ActorID},ctx,2)
                    if ok then
                        ctx:wait(1);local remaining=self:minePlanters();local exists=false
                        for _,v in ipairs(remaining or {}) do if v.ActorID==p.ActorID then exists=true end end
                        if remaining and not exists then
                            for i,cycle in ipairs(cfg.Cycles) do
                                local d=self:planterType(cycle.Planter)
                                if d and (p.Type==d.Name or p.Type==cycle.Planter) then
                                    local slot=tostring(i);self.State.PlanterSteps[slot]=(self.State.PlanterSteps[slot] or 1)%#cycle.Fields+1
                                end
                            end
                            self:log("OK","Плантёр собран");self:loot(ctx,pos,5)
                        end
                    end;return
                end
            end
        end
        if #mine>=cfg.MaxActive then return end
        for i,cycle in ipairs(cfg.Cycles) do
            local data=self:planterType(cycle.Planter)
            if data then
                local occupied=false
                for _,p in ipairs(mine) do if p.Type==data.Name or p.Type==cycle.Planter then occupied=true end end
                local index=(self.State.PlanterSteps[tostring(i)] or 1)
                local fieldName=cycle.Fields[(index-1)%#cycle.Fields+1];local field
                for _,f in ipairs(self:fields()) do if f.Name==fieldName then field=f end end
                local eggKey=(data.Name=="Plenty" and "Plenty" or tostring(data.Name)).."Planter"
                if not occupied and field and Core.fieldScore(self.Config,field,self.Snapshot.Bees,{})
                    and (self.Snapshot.Inventory[eggKey] or 0)>(self.Config.Hive.Reserves[eggKey] or 0) then
                    if self:move(field.Part.Position+Vector3.new(0,self.Config.Travel.Height,0),ctx) then
                        if not self:authoritative(ctx) then return end
                        local before=self.Snapshot.Inventory[eggKey] or 0
                        if before<=(self.Config.Hive.Reserves[eggKey] or 0) or not self:beginMutation("Посадка "..cycle.Planter,ctx) then return end
                        self:verify("Посадка "..cycle.Planter,ctx,function()
                            return self:remote("PlayerActivesCommand",{{Name=data.DisplayName or cycle.Planter}},ctx,2)
                        end,function()
                            local list=self:minePlanters()
                            return list and #list>#mine and (self.Snapshot.Inventory[eggKey] or 0)<before
                        end)
                    end;return
                end
            end
        end
    end
    function app:serverTime()
        local m=self:module("OsTime")
        if type(m)=="function" then local ok,n=pcall(m);if ok and Core.finite(n) then return n end end
        return workspace:GetServerTimeNow()
    end
    function app:nextMonster()
        if self.Snapshot.Bees<self.Config.Combat.MinBees or not self.Snapshot.AverageLevel
            or self.Snapshot.AverageLevel<self.Config.Combat.MinAverageLevel then return nil end
        local wanted={}
        for _,t in ipairs(self.Snapshot.Tasks) do if t.Type=="Defeat Monsters" and t.MonsterType then wanted[t.MonsterType]=true end end
        local m=self:module("ClientMonsterTools");if type(m)~="table" or type(m.GetSpawnerCooldown)~="function" then return nil end
        local folder=workspace:FindFirstChild("MonsterSpawners")
        for _,p in ipairs(folder and folder:GetChildren() or {}) do
            local kind=value(p:FindFirstChild("MonsterType"))
            if Core.contains(self.Config.Combat.Allowed,kind) and (not self.Config.Combat.QuestOnly or wanted[kind])
                and os.clock()>(self.Next["monster:"..p.Name] or 0) then
                local ok,cd=pcall(m.GetSpawnerCooldown,p.Name)
                local last=get(self.Stats,"MonsterTimes",p.Name)
                if ok and Core.finite(cd) and Core.finite(last or 0) and self:serverTime()>=(last or 0)+cd+3 then
                    local territory=value(p:FindFirstChild("Territory"))
                    local pos=position(territory)
                    if not pos and typeof(territory)=="Instance" then pos=position(territory:FindFirstChild("Part") or territory:FindFirstChild("w")) end
                    if pos then
                        local field=self:nearestField(pos)
                        if field and Core.fieldScore(self.Config,field,self.Snapshot.Bees,{}) then return {Spawner=p,Position=pos,Kind=kind,Last=last or 0} end
                    end
                end
            end
        end
    end
    function app:combat(target,ctx)
        self.Next["monster:"..target.Spawner.Name]=os.clock()+self.Config.Combat.RetrySeconds
        if not self:move(target.Position+Vector3.new(0,3,0),ctx) then return end
        local deadline=os.clock()+self.Config.Combat.MaxSeconds;local step=0
        while ctx:valid() and os.clock()<deadline do
            self:refresh(true)
            if (get(self.Stats,"MonsterTimes",target.Spawner.Name) or 0)>target.Last then
                self:log("OK","Побеждён: "..target.Kind);self:loot(ctx,target.Position,self.Config.Combat.LootSeconds);return
            end
            local _,h=self:character();if not h then return end
            step=step+1;local a=step*math.pi/3
            h:MoveTo(target.Position+Vector3.new(math.cos(a)*14,3,math.sin(a)*14))
            if step%3==0 then h.Jump=true end
            self:tokens(ctx,target.Position,30,nil,0.4);ctx:wait(0.5)
        end
    end
    function app:consume(ctx)
        local s=self.Snapshot
        for _,r in ipairs(self.Config.Consumables.Rules) do
            if (not r.Field or r.Field=="" or (self.Field and self.Field.Name==r.Field))
                and (s.Inventory[r.Item] or 0)>math.max(r.Reserve,self.Config.Hive.Reserves[r.Item] or 0)
                and os.time()-(self.State.Consumables[r.Item] or 0)>=r.Every then
                local ok=self:useInventory(r.Item,ctx,nil,r.Reserve)
                self.State.Consumables[r.Item]=os.time()+(ok and 0 or 120);return
            end
        end
    end
    function app:sparkles(ctx,field)
        if not self.Config.Farm.Sparkles then return false end
        local folder=workspace:FindFirstChild("Flowers")
        if self.SparkleFolder~=folder then
            for _,c in ipairs(self.SparkleConnections or {}) do c:Disconnect() end
            self.SparkleConnections={};self.SparkleTargets={};self.SparkleFolder=folder
            if folder then
                local function add(obj)
                    if obj.Name=="Sparkles" and obj:IsA("Sparkles") then self.SparkleTargets[obj]=true end
                end
                for _,obj in ipairs(folder:GetDescendants()) do add(obj) end
                self.SparkleConnections={folder.DescendantAdded:Connect(add),folder.DescendantRemoving:Connect(function(obj)
                    self.SparkleTargets[obj]=nil
                end)}
                for _,c in ipairs(self.SparkleConnections) do self.Connections[#self.Connections+1]=c end
            end
        end
        local _,_,root=self:character();if not root then return false end
        local best,part,distance;local now=os.clock()
        for effect in pairs(self.SparkleTargets) do
            if effect.Parent and effect.Enabled then
                local flower=effect:FindFirstAncestorWhichIsA("BasePart")
                if flower and self:atField(flower.Position,field,0)
                    and now-(self.SparkleAttempts[flower] or -math.huge)>=self.Config.Farm.SparkleRetrySeconds then
                    local d=(flower.Position-root.Position).Magnitude
                    if d<=self.Config.Tokens.Detour and (not distance or d<distance) then best,part,distance=effect,flower,d end
                end
            end
        end
        if not part then return false end
        self.SparkleAttempts[part]=now
        local target=Vector3.new(part.Position.X,root.Position.Y,part.Position.Z)
        if not self:move(target,ctx,true) then return false end
        local untilTime=os.clock()+2
        while ctx:valid() and best.Parent and best.Enabled and os.clock()<untilTime do
            self:dig(ctx);ctx:wait(0.15)
        end
        return true
    end
    function app:fieldEffect(ctx,field)
        local containers={}
        if self.Config.Farm.Bubbles or self.Config.Farm.Flames then
            local p=workspace:FindFirstChild("Particles");if p then containers[#containers+1]=p end
        end
        if self.Config.Farm.Clouds then local c=workspace:FindFirstChild("Clouds");if c then containers[#containers+1]=c end end
        if self.Config.Farm.Balloons then
            local b=workspace:FindFirstChild("Balloons");local f=b and b:FindFirstChild("FieldBalloons");if f then containers[#containers+1]=f end
        end
        local _,h,r=self:character();if not r then return false end
        local best,dist
        for _,container in ipairs(containers) do
            for _,p in ipairs(container:GetChildren()) do
                local name=p.Name;local eligible=(self.Config.Farm.Bubbles and name:find("Bubble",1,true))
                    or (self.Config.Farm.Flames and name:find("Flame",1,true))
                    or (self.Config.Farm.Clouds and container.Name=="Clouds")
                    or (self.Config.Farm.Balloons and value(p:FindFirstChild("PlayerName"))==player.Name)
                local pos=eligible and (position(p:FindFirstChild("Plane") or p:FindFirstChild("BalloonRoot")) or position(p))
                local localPos=pos and field.Part.CFrame:PointToObjectSpace(pos)
                if localPos and Core.effectInField(localPos.X,localPos.Y,localPos.Z,
                    field.Part.Size.X/2,field.Part.Size.Z/2,self.Config.Farm.EffectMaxHeight) then
                    local d=Vector3.new(pos.X-r.Position.X,0,pos.Z-r.Position.Z).Magnitude
                    if d>3 and d<self.Config.Tokens.Detour and (not dist or d<dist) then best,dist=pos,d end
                end
            end
        end
        if best then h:MoveTo(Vector3.new(best.X,r.Position.Y,best.Z));ctx:wait(0.6);self:dig(ctx);return true end
        return false
    end
    function app:farm(ctx)
        local c=self.Config;local s=self.Snapshot
        if self:shouldConvert() then return end
        if os.clock()-self.LastRotation>c.Farm.RotationSeconds then self.RotationIndex=self.RotationIndex+1;self.LastRotation=os.clock() end
        if not self.Field or not self.Field.Part.Parent or os.clock()-self.LastFieldAt>c.Farm.SwitchSeconds then
            local f=Core.selectField(c,self:fields(),s.Bees,s.Tasks,self.RotationIndex)
            if not f then self:block("field","No accessible selected field; check exclusions and bee count");return end
            if not self.Field or f.Name~=self.Field.Name then self.PatternStep=0;self.DigWatch=nil;self:log("INFO","Поле: "..f.Name) end
            self.Field=f;self.LastFieldAt=os.clock()
        end
        local field=self.Field;local _,_,root=self:character();if not root then return end
        self.Status="Фарм: "..field.Name
        if not self:atField(root.Position,field,-2) then
            if not self:move(field.Part.Position+Vector3.new(0,c.Travel.Height,0),ctx) then
                self.FieldFailures[field.Name]=os.clock()+c.Progression.TravelRetry;self.Field=nil;return
            end
        end
        if c.Farm.Sprinklers and self:due("sprinkler:"..field.Name,c.Farm.SprinklerSeconds) then
            self:remote("PlayerActivesCommand",{{Name="Sprinkler Builder"}},ctx,2)
        end
        self:dig(ctx)
        if c.Quests.Goo and (s.Inventory.Gumdrops or 0)>(c.Hive.Reserves.Gumdrops or 0) then
            for _,t in ipairs(s.Tasks) do
                if t.Type=="Collect Goo" and (not t.Zone or t.Zone==field.Name) and self:due("goo",c.Consumables.GumdropsInterval) then
                    self:useInventory("Gumdrops",ctx);break
                end
            end
        end
        if self:tokens(ctx,field.Part.Position,c.Tokens.Radius,field) then return end
        if self:sparkles(ctx,field) then return end
        if self:fieldEffect(ctx,field) then return end
        local radius=math.max(2,math.min(c.Farm.Radius,field.Part.Size.X/2-3,field.Part.Size.Z/2-3))
        local x,z=Core.pattern(c.Farm.Pattern,self.PatternStep,radius,c.Farm.LaneSpacing)
        local dest=field.Part.CFrame:PointToWorldSpace(Vector3.new(x,c.Travel.Height,z))
        local _,h,r=self:character();if not r then return end
        h:MoveTo(dest);local started=os.clock()
        while ctx:valid() and os.clock()-started<1.4 and (r.Position-dest).Magnitude>4 do
            self:dig(ctx);ctx:wait(0.15)
        end
        if (r.Position-dest).Magnitude<=5 then self.PatternStep=self.PatternStep+1 end
        self:cancelMove()
    end
    function app:retreat(ctx)
        self.Retreating=true;self.Status="Возврат: мало здоровья"
        local pos=self:hivePosition();if pos then self:move(pos,ctx) end
        while ctx:valid() do
            local _,h=self:character();if not h then return end
            if h.Health/h.MaxHealth*100>=self.Config.Combat.ResumePercent then self.Retreating=false;return end
            ctx:wait(0.5)
        end
    end
    function app:ensureFolders()
        if not self.HasFiles then return end
        for _,path in ipairs({"BSS_AutoProgress",self.RootPath,self.RootPath.."/profiles"}) do
            pcall(api.makefolder,path)
        end
    end
    function app:readJSON(path)
        if not self.HasFiles then return nil end
        local ok,raw=pcall(api.readfile,path);if not ok or type(raw)~="string" or #raw>262144 then return nil end
        local good,data=pcall(S.HttpService.JSONDecode,S.HttpService,raw);if good then return data end
    end
    function app:writeJSON(path,data)
        if not self.HasFiles then return false,"File API unavailable" end
        local ok,raw=pcall(S.HttpService.JSONEncode,S.HttpService,data);if not ok then return false,tostring(raw) end
        return pcall(api.writefile,path,raw)
    end
    function app:export()
        return S.HttpService:JSONEncode(Core.envelope(self.Config,self.Profile))
    end
    function app:import(raw)
        if type(raw)~="string" or #raw>262144 then return false,"JSON is empty or exceeds 256 KiB" end
        local ok,t=pcall(S.HttpService.JSONDecode,S.HttpService,raw);if not ok then return false,"Invalid JSON: "..tostring(t) end
        local c,err=Core.unpackProfile(t);if not c then return false,err end
        return self:setConfig(c,true)
    end
    function app:save(name)
        if not Core.profileName(name) then return false,"Name: 1–48 ASCII letters, digits, _ or -" end
        local profile=Core.envelope(self.Config,name);self.MemoryProfiles[name]=profile
        if self.HasFiles then
            local path=self.RootPath.."/profiles/"..name..".json"
            local old=self:readJSON(path)
            if old then local ok,err=self:writeJSON(path..".bak",old);if not ok then return false,"Backup failed: "..tostring(err) end end
            local ok,err=self:writeJSON(path,profile);if not ok then return false,tostring(err) end
            self:writeJSON(self.RootPath.."/last-profile.json",{Name=name})
            local names=self:listProfiles();if not Core.contains(names,name) then names[#names+1]=name end
            self:writeJSON(self.RootPath.."/profiles-index.json",names)
        end
        self.Profile=name;self:log("OK","Конфиг сохранён: "..name);return true
    end
    function app:load(name)
        if not Core.profileName(name) then return false,"Invalid profile name" end
        local t=self:readJSON(self.RootPath.."/profiles/"..name..".json") or self.MemoryProfiles[name]
        if not t then return false,"Profile not found" end
        local c,err=Core.unpackProfile(t);if not c then return false,err end
        local ok,msg=self:setConfig(c,true);if ok then self.Profile=name end;return ok,msg
    end
    function app:applyPreset(name)
        local c,err=Core.preset(name);if not c then return false,err end
        local ok,msg=self:setConfig(c,true)
        if ok then self.Profile=name end
        return ok,msg
    end
    function app:listProfiles()
        local out={};local seen={}
        local function add(name) if Core.profileName(name) and not seen[name] then out[#out+1]=name;seen[name]=true end end
        for name in pairs(self.MemoryProfiles) do add(name) end
        for _,name in ipairs(self:readJSON(self.RootPath.."/profiles-index.json") or {}) do add(name) end
        if self.HasFiles and type(api.listfiles)=="function" then
            local ok,files=pcall(api.listfiles,self.RootPath.."/profiles")
            if ok then for _,path in ipairs(files) do local name=path:gsub("\\","/"):match("([^/]+)%.json$");if name then add(name) end end end
        end
        table.sort(out);return out
    end
    function app:deleteProfile(name)
        if not Core.profileName(name) then return false,"Invalid profile name" end
        local path=self.RootPath.."/profiles/"..name..".json";local old=self:readJSON(path) or self.MemoryProfiles[name]
        if self.HasFiles then
            if type(api.delfile)~="function" then return false,"delfile unavailable" end
            if old then local ok,err=self:writeJSON(path..".bak",old);if not ok then return false,tostring(err) end end
            local ok,err=pcall(api.delfile,path);if not ok then return false,tostring(err) end
        end
        self.MemoryProfiles[name]=nil
        local index=self:readJSON(self.RootPath.."/profiles-index.json") or {};local out={}
        for _,v in ipairs(index) do if v~=name then out[#out+1]=v end end
        self:writeJSON(self.RootPath.."/profiles-index.json",out);return true
    end
    function app:copyText(text)
        if type(api.setclipboard)~="function" then return false,"Clipboard unavailable; copy from JSON editor" end
        return pcall(api.setclipboard,text)
    end
    function app:saveState()
        if self.HasFiles then
            self:writeJSON(self.RootPath.."/runtime.json",{Version=1,Toys=self.State.Toys,
                PlanterSteps=self.State.PlanterSteps,Consumables=self.State.Consumables,
                Ledger={Spent=self.Session.Spent,Food=self.Session.Food,Rerolls=self.Session.Rerolls},Pending=self.PendingTransaction})
        end
    end
    function app:diagnostics()
        local report={Version=Core.VERSION,PlaceId=game.PlaceId,PlaceVersion=game.PlaceVersion,
            Files=self.HasFiles,Clipboard=type(api.setclipboard)=="function",Modules={},Remotes={},
            Blocked=Core.copy(self.Blocked),StatShape={},Fields={},Bees=self.Snapshot.Bees,
            Pollen=self.Snapshot.Pollen,Capacity=self.Snapshot.Capacity,Collector=self.Snapshot.Collector,
            Backpack=self.Snapshot.Backpack,Cells={},Log=Core.copy(self.Log),Progress=Core.copy(self.Progress),
            ServerSequence=self.ServerSequence,ServerAge=self.LastServerAt and os.clock()-self.LastServerAt,
            Pending=Core.copy(self.PendingTransaction),Ledger={Spent=self.Session.Spent,Food=self.Session.Food,Rerolls=self.Session.Rerolls},
            DigCommands=self.DigCommands,DigGrowth=self.DigGrowth}
        local function shape(t,depth)
            if type(t)~="table" or depth<=0 then return type(t) end
            local out={};local count=0
            local names={};for k in pairs(t) do names[#names+1]=k end
            table.sort(names,function(a,b) return tostring(a)<tostring(b) end)
            for _,k in ipairs(names) do
                count=count+1;if count>60 then out["..."]="truncated";break end
                local v=t[k];out[tostring(k)]=type(v)=="table" and shape(v,depth-1) or type(v)
            end;return out
        end
        report.StatShape=shape(self.Stats,3)
        for name,m in pairs(self.Modules) do
            if type(m)=="table" then local methods={};for k,v in pairs(m) do if type(v)=="function" then methods[#methods+1]=tostring(k) end end;table.sort(methods);report.Modules[name]=methods
            else report.Modules[name]=m and type(m) or "unavailable" end
        end
        local events=S.ReplicatedStorage:FindFirstChild("Events")
        for _,obj in ipairs(events and events:GetChildren() or {}) do
            if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") then report.Remotes[obj.Name]=obj.ClassName end
        end
        for _,f in ipairs(self:fields()) do report.Fields[#report.Fields+1]={Name=f.Name,Color=f.Color,MinBees=f.MinBees} end
        for _,c in ipairs(self.Snapshot.Cells) do
            report.Cells[#report.Cells+1]={X=c.X,Y=c.Y,Known=c.Known,Type=c.Bee and c.Bee.Type,
                Level=c.Bee and (c.Bee.Lvl or c.Bee.Level),Gifted=c.Bee and c.Bee.Gifted}
        end
        return S.HttpService:JSONEncode(report)
    end
    function app:rescan()
        self.Modules={};self.Blocked={};self.SnapshotAt=-math.huge;self.Field=nil
        self:log("INFO","Интерфейсы будут проверены повторно")
    end
    function app:acknowledgeTransaction()
        self:pause("Проверка состояния")
        if not self:authoritative(nil) then return false,"Нет снимка сервера" end
        self.PendingTransaction=nil;self:saveState()
        return true,"Блокировка снята после твоей проверки. Счётчики расходов сохранены; нажми Старт"
    end
    function app:unload()
        if self.Unloaded then return end
        self:pause("Выгружен");self:saveState();self.Unloaded=true
        for _,c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
        self.Connections={};if self.Gui then self.Gui:Destroy();self.Gui=nil end
    end
    function app:chooseTask()
        local c,s=self.Config,self.Snapshot;local _,h=self:character()
        if not h then return nil end
        if self.PendingTransaction then self:pause("Неподтверждённая трата: проверь результат в игре");return nil end
        if self.Retreating or h.Health/h.MaxHealth*100<c.Combat.RetreatPercent then return "retreat",30,true end
        if c.Hive.Claim and not self:ownHive() and self:due("claim",10) then return "claim",35 end
        if self:shouldConvert() and self:due("convert",3) then return "convert",c.Convert.Timeout+30 end
        local fresh=self.LastServerAt and os.clock()-self.LastServerAt<=8
        if fresh then self:clearBlock("stats-freshness")
        else self:block("stats-freshness","Нет свежего снимка сервера: изменения инвентаря остановлены") end
        if c.Farm.Enabled and os.clock()-(self.LastMaintenanceAt or os.clock())<c.Progression.FarmWindow then return "farm",c.Travel.Timeout+6 end
        local candidates={}
        local function offer(name,seconds,key,interval,payload)
            if os.clock()>=(self.Next[key] or 0) then
                candidates[#candidates+1]={Name=name,Seconds=seconds,Key=key,Interval=interval,Payload=payload}
            end
        end
        if c.Quests.Enabled and c.Quests.Accept then local npc=self:nextNPC();if npc then offer("npc",c.Quests.DialogTimeout+c.Travel.Timeout+15,"npc-scan",10,npc) end end
        local hatchable=false
        if s.Bees<c.Hive.TargetBees then for _,cell in ipairs(s.Cells or {}) do
            if cell.Known and cell.Empty and not cell.Bee then for _,egg in ipairs(c.Hive.Eggs) do
                if (s.Inventory[egg] or 0)>(c.Hive.Reserves[egg] or 0) then hatchable=true end
            end end
        end end
        if fresh and c.Hive.Hatch and hatchable then offer("hatch",60,"hatch",30) end
        if fresh and c.Shop.Enabled then offer("shop",90,"shop",c.Shop.Interval) end
        local food=(s.Inventory[c.Hive.Food] or 0)>(c.Hive.Reserves[c.Hive.Food] or 0)
        local target=c.Progression.Enabled and self.Progress and self.Progress.TargetLevel or c.Hive.TargetLevel
        if fresh and c.Hive.Feed and food and s.AverageLevel and s.AverageLevel<target and self.Session.Food<c.Hive.MaxFoodSession then offer("feed",60,"feed",c.Hive.FeedInterval) end
        if fresh and c.Quests.Enabled and c.Quests.FeedForQuests then
            for _,t in ipairs(s.Tasks) do if t.Type=="Use Items" and t.Description:find("Feed",1,true) and (s.Inventory[t.Item] or 0)>(c.Hive.Reserves[t.Item] or 0) then offer("feed",60,"questFeed",c.Hive.FeedInterval,t);break end end
        end
        if fresh and c.Hive.Reroll then offer("reroll",60,"reroll",c.Hive.RerollInterval) end
        if fresh and c.Planters.Enabled then offer("planters",60,"planters",c.Planters.CheckSeconds) end
        if c.Toys.Enabled and os.clock()>=(self.Next.toys or 0) then
            for _,name in ipairs(keys(c.Toys.Cooldowns)) do if self:toyReady(name) and os.clock()>(self.Next["toy:"..name] or 0) then offer("toy",60,"toys",c.Toys.ScanSeconds,name);break end end
        end
        if c.Combat.Enabled and os.clock()>=(self.Next.combat or 0) then local monster=self:nextMonster();if monster then offer("combat",c.Combat.MaxSeconds+c.Travel.Timeout+10,"combat",30,monster) end end
        if fresh and c.Consumables.Enabled then offer("consume",20,"consume",c.Consumables.Interval) end
        self.ServiceLast=self.ServiceLast or {}
        table.sort(candidates,function(a,b) local x,y=self.ServiceLast[a.Name] or -1,self.ServiceLast[b.Name] or -1;if x==y then return a.Name<b.Name end;return x<y end)
        local selected=candidates[1]
        if selected then
            self.ServiceLast[selected.Name]=os.clock();self.LastMaintenanceAt=os.clock();self.DigWatch=nil
            self.Next[selected.Key]=os.clock()+selected.Interval
            return selected.Name,selected.Seconds,false,selected.Payload
        end
        if c.Farm.Enabled then return "farm",c.Travel.Timeout+6 end
        return nil
    end
    function app:boot()
        self:ensureFolders()
        local state=self:readJSON(self.RootPath.."/runtime.json")
        if type(state)=="table" and state.Version==1 then
            if type(state.Ledger)=="table" then for _,key in ipairs({"Spent","Food","Rerolls"}) do
                local n=state.Ledger[key];if Core.finite(n) and n>=0 then self.Session[key]=n end
            end end
            if type(state.Pending)=="table" and type(state.Pending.Label)=="string" then self.PendingTransaction=state.Pending end
            for _,name in ipairs({"Toys","PlanterSteps","Consumables"}) do
                local t=state[name];local count=0
                if type(t)=="table" then for k,v in pairs(t) do
                    count=count+1;if count>128 then break end
                    if type(k)=="string" and #k<=120 and Core.finite(v) and v>=0 then
                        if name=="PlanterSteps" then
                            if v%1==0 and v>=1 and v<=128 then self.State[name][k]=v end
                        elseif v<=os.time()+2678400 then self.State[name][k]=v end
                    end
                end end
            end
        end
        local last=self:readJSON(self.RootPath.."/last-profile.json")
        if last and Core.profileName(last.Name) then self:load(last.Name) end
        for _,name in ipairs({"balanced","early_blue","early_red","blue_progression","red_progression","quests","honey","manual_budget"}) do
            self.MemoryProfiles[name]=Core.envelope(Core.preset(name),name)
        end
        self.Connections[#self.Connections+1]=player.Idled:Connect(function()
            if self.Running and self.Config.General.AntiIdle then pcall(function()
                S.VirtualUser:CaptureController();S.VirtualUser:ClickButton2(Vector2.new(0,0))
            end) end
        end)
        self.Connections[#self.Connections+1]=player.CharacterAdded:Connect(function()
            self.Generation=self.Generation+1;self:cancelMove();self.Field=nil;self.SnapshotAt=-math.huge
            self.Session.Deaths=self.Session.Deaths+1;self.Retreating=false;self.Status="Ожидание персонажа"
        end)
        self.Connections[#self.Connections+1]=S.UserInputService.InputBegan:Connect(function(input,processed)
            if processed or S.UserInputService:GetFocusedTextBox() then return end
            if input.KeyCode.Name==self.Config.General.PanicKey then self:pause("Остановлено горячей клавишей")
            elseif input.KeyCode.Name==self.Config.General.UIKey and self.Gui then self.Gui.Enabled=not self.Gui.Enabled end
        end)
        task.spawn(function()
            while not self.Unloaded do
                if self.Running then
                    local ok,err=xpcall(function()
                        if self:character() then
                            if self:due("authoritative",5) then self:authoritative(self:context(15)) end
                            self:refresh();local name,seconds,ignoreHealth,payload=self:chooseTask()
                            self.TaskName=name or "Ожидание"
                            if name then
                                local ctx=self:context(seconds,ignoreHealth)
                                if name=="npc" then self:talk(payload,ctx)
                                elseif name=="toy" then self:useToy(payload,ctx)
                                elseif name=="combat" then self:combat(payload,ctx)
                                elseif name=="claim" then self:claimHive(ctx)
                                elseif name=="feed" then self:feed(ctx,payload)
                                else self[name](self,ctx) end
                            end
                        else self.Status="Персонаж недоступен; ожидание респавна" end
                    end,function(e) return tostring(e).."\n"..debug.traceback() end)
                    if not ok then
                        self.Errors=self.Errors+1;self:cancelMove();self:log("ERROR",err)
                        if self.Errors>=self.Config.General.ErrorPauseAfter then self:pause("Пауза после повторных ошибок; экспортируй диагностику") end
                        task.wait(math.min(5,self.Errors))
                    else self.Errors=0 end
                end
                if self:due("save-runtime",self.Config.General.RuntimeSaveSeconds) then self:saveState() end
                task.wait(self.Config.General.TickSeconds)
            end
        end)
        self:log("OK",Core.NAME.." "..Core.VERSION.." загружен; JSON-конфиги не выполняют код")
        if self.Config.General.AutoStart then self:start() end
    end
    return app
end
return Runtime

end)()

local UI = (function()
local UI = {}
local function pretty(raw)
    local out,depth,inString,escaped={},0,false,false
    local function newline() out[#out+1]="\n"..string.rep("  ",depth) end
    for i=1,#raw do
        local c=raw:sub(i,i)
        if inString then
            out[#out+1]=c
            if escaped then escaped=false elseif c=="\\" then escaped=true elseif c=='"' then inString=false end
        elseif c=='"' then inString=true;out[#out+1]=c
        elseif c=="{" or c=="[" then out[#out+1]=c;depth=depth+1;newline()
        elseif c=="}" or c=="]" then depth=math.max(0,depth-1);newline();out[#out+1]=c
        elseif c=="," then out[#out+1]=c;newline()
        elseif c==":" then out[#out+1]=": "
        elseif not c:match("%s") then out[#out+1]=c end
    end;return table.concat(out)
end

function UI.new(Core,app)
    local http=app.Services.HttpService
    local colors={BG=Color3.fromRGB(16,20,29),Panel=Color3.fromRGB(24,30,42),
        Row=Color3.fromRGB(33,41,55),Text=Color3.fromRGB(230,236,245),
        Muted=Color3.fromRGB(155,170,192),Accent=Color3.fromRGB(71,174,142),
        Bad=Color3.fromRGB(206,92,104),Blue=Color3.fromRGB(68,124,193)}
    local function make(class,props,parent)
        local obj=Instance.new(class);for k,v in pairs(props) do obj[k]=v end;obj.Parent=parent;return obj
    end
    local function round(obj,r) make("UICorner",{CornerRadius=UDim.new(0,r or 7)},obj) end
    local function label(parent,text,size)
        return make("TextLabel",{BackgroundTransparency=1,Text=text,TextColor3=colors.Text,
            TextSize=size or 14,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,
            TextYAlignment=Enum.TextYAlignment.Center,TextWrapped=true,RichText=false,Size=UDim2.new(1,0,0,32)},parent)
    end
    local status
    local function message(ok,text)
        if status then status.Text=tostring(text or (ok and "Готово" or "Ошибка"));status.TextColor3=ok and colors.Muted or colors.Bad end
    end
    local function action(fn)
        return function()
            local ok,a,b=pcall(fn)
            if not ok then message(false,a);app:log("ERROR",a)
            elseif a==false then message(false,b)
            elseif b then message(true,b) end
        end
    end
    local function button(parent,text,width,fn,color)
        local obj=make("TextButton",{Size=UDim2.fromOffset(width or 110,32),BackgroundColor3=color or colors.Row,
            BorderSizePixel=0,Text=text,TextColor3=colors.Text,TextSize=13,Font=Enum.Font.Gotham,
            AutoButtonColor=true,TextWrapped=true},parent);round(obj)
        if fn then obj.Activated:Connect(action(fn)) end;return obj
    end
    local function textbox(parent,placeholder,text,width)
        local obj=make("TextBox",{Size=UDim2.fromOffset(width or 180,32),BackgroundColor3=colors.BG,
            TextColor3=colors.Text,PlaceholderColor3=colors.Muted,PlaceholderText=placeholder,
            Text=text or "",ClearTextOnFocus=false,BorderSizePixel=0,Font=Enum.Font.Code,TextSize=13},parent)
        round(obj);return obj
    end
    local gui=make("ScreenGui",{Name="BSSAutoProgressUI",ResetOnSpawn=false,IgnoreGuiInset=true,
        DisplayOrder=50,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},nil)
    local parent=app.Services.CoreGui
    local hui=app.Env.gethui or gethui
    if type(hui)=="function" then local ok,p=pcall(hui);if ok then parent=p end end
    local ok=pcall(function() gui.Parent=parent end);if not ok then gui.Parent=app.Player.PlayerGui end
    app.Gui=gui
    local main=make("Frame",{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),
        Size=UDim2.fromOffset(940,630),BackgroundColor3=colors.BG,BorderSizePixel=0},gui);round(main,10)
    local scale=make("UIScale",{Scale=1},main)
    local function scaleWindow()
        local camera=workspace.CurrentCamera
        if camera then scale.Scale=math.max(0.35,math.min(1,(camera.ViewportSize.X-24)/940,(camera.ViewportSize.Y-24)/630)) end
    end
    scaleWindow()
    local header=make("Frame",{Size=UDim2.new(1,0,0,52),BackgroundColor3=colors.Panel,BorderSizePixel=0},main);round(header,10)
    local title=label(header,Core.NAME.."  "..Core.VERSION,18);title.Position=UDim2.fromOffset(18,8);title.Size=UDim2.fromOffset(405,32)
    local start=button(header,"Старт",90,function() return app:start() end,colors.Accent);start.Position=UDim2.fromOffset(594,10)
    local pause=button(header,"Пауза",90,function() app:pause("Пауза");return true end);pause.Position=UDim2.fromOffset(692,10)
    local hide=button(header,"Скрыть",68,function() gui.Enabled=false;return true end);hide.Position=UDim2.fromOffset(790,10)
    local unload=button(header,"Выйти",62,function() app:unload();return true end,colors.Bad);unload.Position=UDim2.fromOffset(866,10)
    local dragging,dragStart,startPos,dragInput
    app.Connections[#app.Connections+1]=header.InputBegan:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input.UserInputType==Enum.UserInputType.Touch then
            dragging=true;dragStart=input.Position;startPos=main.Position;dragInput=input
        end
    end)
    app.Connections[#app.Connections+1]=app.Services.UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType==Enum.UserInputType.MouseMovement or input==dragInput) then
            local delta=(input.Position-dragStart)/scale.Scale
            main.Position=UDim2.new(startPos.X.Scale,startPos.X.Offset+delta.X,startPos.Y.Scale,startPos.Y.Offset+delta.Y)
        end
    end)
    app.Connections[#app.Connections+1]=app.Services.UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType==Enum.UserInputType.MouseButton1 or input==dragInput then dragging=false end
    end)
    local nav=make("ScrollingFrame",{Position=UDim2.fromOffset(10,62),Size=UDim2.fromOffset(157,510),
        BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,CanvasSize=UDim2.new(),
        AutomaticCanvasSize=Enum.AutomaticSize.Y},main)
    make("UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder},nav)
    local body=make("Frame",{Position=UDim2.fromOffset(179,62),Size=UDim2.fromOffset(750,510),
        BackgroundColor3=colors.Panel,BorderSizePixel=0},main);round(body)
    status=label(main,"RightShift — меню · F8 — остановить · параметры в памяти, Сохранить — запись профиля",12)
    status.Position=UDim2.fromOffset(14,579);status.Size=UDim2.fromOffset(912,42);status.TextColor3=colors.Muted
    local titles={General="Общее",Travel="Передвижение",Farm="Фарм и поля",Convert="Конвертация",Tokens="Токены",
        Quests="Квесты",Hive="Пчёлы",Shop="Покупки",Toys="Игрушки",Combat="Монстры",
        Planters="Плантёры",Consumables="Расходники",Progression="План развития"}
    local labels={Enabled="Включено",AutoStart="Старт при загрузке",TickSeconds="Пауза цикла, сек.",
        StatsInterval="Обновление данных, сек.",RemoteTimeout="Таймаут запроса, сек.",
        AntiIdle="Защита от простоя",UIKey="Клавиша меню",PanicKey="Клавиша остановки",
        Mode="Режим",Speed="Скорость перемещения",Height="Высота над полем",Tolerance="Радиус прибытия",
        Timeout="Таймаут, сек.",FieldMode="Выбор поля",Field="Выбранное поле",Strategy="Стратегия",
        Pattern="Маршрут",Radius="Радиус",Rotation="Ротация полей",Exclude="Исключённые поля",
        Weights="Веса полей",MinBees="Минимум пчёл",Sprinklers="Ставить спринклер",
        Bubbles="Собирать пузыри",Clouds="Позиция под облаками",Balloons="Позиция под своим шаром",Flames="Позиция у огня",
        Sparkles="Искрящиеся цветы",SparkleRetrySeconds="Повтор цветка, сек.",EffectMaxHeight="Высота эффектов над полем",
        AtPercent="Конвертация при заполнении, %",ResumePercent="Порог возобновления, %",
        MicroConverters="Микроконвертеры",MicroReserve="Оставлять микроконвертеров",
        Priorities="Приоритеты ID токенов",Ignore="Игнорируемые ID токенов",Detour="Максимальный обход",
        Accept="Принимать и сдавать",Repeatable="Повторяемые квесты",Focus="Один квест (пусто — все)",
        Goo="Gumdrops для заданий на goo",NPCWeights="Приоритеты NPC (0 = отключить)",
        FeedForQuests="Кормить по заданиям",UseToys="Игрушки для квестов",
        Claim="Занимать свободный улей",Hatch="Вылуплять в пустые ячейки",TargetBees="Целевое число пчёл",
        Eggs="Разрешённые яйца",Reserves="Неснижаемые запасы предметов",Feed="Кормить пчёл",
        TargetLevel="Целевой уровень",Food="Корм",FeedBatch="Порция корма",Reroll="Royal Jelly: замены",
        RerollMaxSession="Лимит Royal Jelly за запуск",ReplaceTypes="Разрешённые типы для замены",
        KeepTypes="Минимум сохраняемых типов",PreserveGifted="Сохранять gifted",
        HoneyReserve="Резерв мёда",ReservePercent="Резерв мёда, %",MaxSinglePurchase="Лимит одной покупки",
        MaxSessionHoney="Лимит расходов за запуск (0 = нет)",BuyBasicEggs="Покупать Basic Egg",
        MaxEggPrice="Предельная цена Basic Egg",EggPriceOverride="Ручная оценка цены яйца (0 = авто)",
        EggStock="Запас Basic Egg",AllowEstimatedGearPrice="Разрешить цены из каталога",
        CustomPlan="Свои покупки",VisitShop="Подходить к найденному магазину",Cooldowns="Выбранные игрушки: кулдауны, сек.",
        QuestOnly="Только монстры для квестов",RetreatPercent="Уходить при здоровье, %",
        Allowed="Разрешённые монстры",Cycles="Циклы посадки",HarvestPercent="Сбор при росте, %",
        MaxActive="Одновременно плантёров",Rules="Правила расходников",Color="Направление улья",
        FarmWindow="Фарм между поездками, сек.",TravelRetry="Повтор недоступного маршрута, сек.",
        MaxFeedLevel="Потолок уровня кормления",PreserveMixedUntilSSA="Смешанный улей до SSA",
        DesiredBees="Целевые типы после SSA",GearGoals="Порядок целей снаряжения",ReserveForGoal="Копить на следующую цель"}
    local currentPage="Обзор";local showPage
    local dashboard,logBox,profileName,editor,editorTitle,editorApply
    local function clearBody()
        dashboard,logBox,profileName,editor,editorTitle,editorApply=nil,nil,nil,nil,nil,nil
        for _,c in ipairs(body:GetChildren()) do if not c:IsA("UICorner") then c:Destroy() end end
    end
    local function scroller()
        local f=make("ScrollingFrame",{Position=UDim2.fromOffset(12,12),Size=UDim2.new(1,-24,1,-24),
            BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,CanvasSize=UDim2.new(),
            AutomaticCanvasSize=Enum.AutomaticSize.Y},body)
        make("UIListLayout",{Padding=UDim.new(0,7),SortOrder=Enum.SortOrder.LayoutOrder},f);return f
    end
    local function row(parent,height)
        local f=make("Frame",{Size=UDim2.new(1,-6,0,height or 53),BackgroundColor3=colors.Row,BorderSizePixel=0},parent)
        round(f);return f
    end
    local function updateSetting(group,key,v)
        local c=Core.copy(app.Config);c[group][key]=v
        local ok,err=app:setConfig(c,false);if not ok then return false,err end
        message(true,group.."."..key.." изменено; сохрани профиль для записи в файл");return true
    end
    local function showEditor(title,text,onApply)
        clearBody();currentPage="JSON"
        editorTitle=label(body,title,16);editorTitle.Position=UDim2.fromOffset(14,8);editorTitle.Size=UDim2.new(1,-28,0,30)
        local scroll=make("ScrollingFrame",{Position=UDim2.fromOffset(12,46),Size=UDim2.new(1,-24,1,-104),
            BackgroundColor3=colors.BG,BorderSizePixel=0,ScrollBarThickness=5,
            CanvasSize=UDim2.new(),AutomaticCanvasSize=Enum.AutomaticSize.XY},body);round(scroll)
        editor=make("TextBox",{Position=UDim2.fromOffset(8,6),Size=UDim2.new(1,-20,0,340),
            AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Text=pretty(text),TextColor3=colors.Text,
            ClearTextOnFocus=false,MultiLine=true,TextEditable=true,TextSize=13,Font=Enum.Font.Code,
            TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,
            TextWrapped=true,RichText=false},scroll)
        local apply=button(body,"Применить",120,function()
            if not onApply then return false,"Это отчёт, не конфиг" end
            local ok,err=onApply(editor.Text);if ok then message(true,"Применено; проверь настройки и нажми Старт") end;return ok,err
        end,colors.Accent);apply.Position=UDim2.new(0,12,1,-44)
        local copy=button(body,"Копировать",120,function() return app:copyText(editor.Text) end);copy.Position=UDim2.new(0,140,1,-44)
        local back=button(body,"Назад",100,function() showPage("Конфиги");return true end);back.Position=UDim2.new(0,268,1,-44)
    end
    local function settingsPage(group)
        local listFrame=scroller();local heading=label(listFrame,titles[group].." · "..group,18);heading.LayoutOrder=-100
        local hint=label(listFrame,"Изменения применяются сразу. Списки, таблицы и свои планы редактируются как JSON.",12)
        hint.TextColor3=colors.Muted;hint.Size=UDim2.new(1,-10,0,38);hint.LayoutOrder=-99
        local settingKeys={};for key in pairs(Core.Schema[group]) do settingKeys[#settingKeys+1]=key end;table.sort(settingKeys)
        for i,key in ipairs(settingKeys) do
            local def=Core.Schema[group][key];local current=app.Config[group][key];local r=row(listFrame,58);r.LayoutOrder=i
            local textLabel=label(r,labels[key] or key,13);textLabel.Position=UDim2.fromOffset(12,3);textLabel.Size=UDim2.new(1,-300,0,31)
            local pathLabel=label(r,group.."."..key,10);pathLabel.TextColor3=colors.Muted
            pathLabel.Position=UDim2.fromOffset(12,33);pathLabel.Size=UDim2.new(1,-300,0,17)
            if def.kind=="boolean" then
                local b
                b=button(r,current and "ВКЛ" or "ВЫКЛ",110,function()
                    local nextValue=not app.Config[group][key];local ok,err=updateSetting(group,key,nextValue)
                    if ok then b.Text=nextValue and "ВКЛ" or "ВЫКЛ";b.BackgroundColor3=nextValue and colors.Accent or colors.BG end
                    return ok,err
                end,current and colors.Accent or colors.BG);b.Position=UDim2.new(1,-124,0,12)
            elseif def.kind=="enum" then
                local b
                b=button(r,tostring(current).."  >",235,function()
                    local index=1;for j,v in ipairs(def.values) do if v==app.Config[group][key] then index=j end end
                    local nextValue=def.values[index%#def.values+1];local ok,err=updateSetting(group,key,nextValue)
                    if ok then b.Text=nextValue.."  >" end;return ok,err
                end,colors.BG);b.Position=UDim2.new(1,-249,0,12)
            elseif def.kind=="string" or def.kind=="number" then
                local box=textbox(r,"",tostring(current),235);box.Position=UDim2.new(1,-249,0,12)
                box.FocusLost:Connect(action(function()
                    local v=def.kind=="number" and tonumber(box.Text) or box.Text
                    local ok,err=updateSetting(group,key,v)
                    if not ok then box.Text=tostring(app.Config[group][key]) end;return ok,err
                end))
            else
                local b=button(r,"Редактировать JSON",235,function()
                    showEditor(group.."."..key,http:JSONEncode(app.Config[group][key]),function(raw)
                        if #raw>262144 then return false,"JSON exceeds 256 KiB" end
                        local ok,v=pcall(http.JSONDecode,http,raw);if not ok then return false,tostring(v) end
                        return updateSetting(group,key,v)
                    end);return true
                end,colors.BG);b.Position=UDim2.new(1,-249,0,12)
            end
        end
    end
    local function profilesPage()
        local listFrame=scroller();label(listFrame,"Конфиги / импорт / экспорт",18)
        local info=label(listFrame,app.HasFiles and ("Папка executor: "..app.RootPath.."/profiles")
            or "Файловый API недоступен: профили хранятся в памяти; экспортируй JSON для сохранения.",12)
        info.Size=UDim2.new(1,-8,0,42);info.TextColor3=colors.Muted
        local fresh=row(listFrame,46)
        local blue=button(fresh,"Синяя прокачка 2.0",215,function()
            local ok,err=app:applyPreset("blue_progression");if ok then showPage("Конфиги") end;return ok,err
        end,colors.Blue);blue.Position=UDim2.fromOffset(8,7)
        local red=button(fresh,"Красная прокачка 2.0",215,function()
            local ok,err=app:applyPreset("red_progression");if ok then showPage("Конфиги") end;return ok,err
        end,colors.Bad);red.Position=UDim2.fromOffset(231,7)
        local controls=row(listFrame,86)
        profileName=textbox(controls,"Имя: letters_digits_-",app.Profile,240);profileName.Position=UDim2.fromOffset(10,8)
        local save=button(controls,"Сохранить",108,function() return app:save(profileName.Text) end,colors.Accent);save.Position=UDim2.fromOffset(260,8)
        local load=button(controls,"Загрузить",108,function()
            local ok,err=app:load(profileName.Text);if ok then showPage("Конфиги") end;return ok,err
        end);load.Position=UDim2.fromOffset(376,8)
        local remove=button(controls,"Удалить",100,function()
            local ok,err=app:deleteProfile(profileName.Text);if ok then showPage("Конфиги") end;return ok,err
        end,colors.Bad);remove.Position=UDim2.fromOffset(492,8)
        local note=label(controls,"Сохранение под новым именем создаёт копию. Перед перезаписью/удалением создаётся .bak.",11)
        note.Position=UDim2.fromOffset(10,45);note.Size=UDim2.new(1,-20,0,32);note.TextColor3=colors.Muted
        local actions=row(listFrame,46)
        local exp=button(actions,"Экспорт JSON",145,function()
            showEditor("Экспорт / импорт профиля",app:export(),function(raw) return app:import(raw) end);return true
        end,colors.Blue);exp.Position=UDim2.fromOffset(8,7)
        local imp=button(actions,"Вставить JSON",145,function()
            showEditor("Вставь JSON-конфиг",app:export(),function(raw) return app:import(raw) end);return true
        end);imp.Position=UDim2.fromOffset(161,7)
        local names=app:listProfiles()
        for i,name in ipairs(names) do
            local r=row(listFrame,42);r.LayoutOrder=10+i
            local n=label(r,name,14);n.Position=UDim2.fromOffset(12,4);n.Size=UDim2.new(1,-155,0,32)
            local b=button(r,"Загрузить",120,function()
                local ok,err=app:load(name);if ok then showPage("Конфиги") end;return ok,err
            end);b.Position=UDim2.new(1,-130,0,5)
        end
    end
    showPage=function(page)
        currentPage=page;clearBody()
        if Core.Schema[page] then settingsPage(page)
        elseif page=="Конфиги" then profilesPage()
        elseif page=="Цели аккаунта" then
            showEditor("Цели, недостающие пчёлы и ограничения",http:JSONEncode(app.Progress or {}),nil)
        elseif page=="Диагностика" then
            showEditor("Диагностика — текстовый отчёт",app:diagnostics(),nil)
        else
            local listFrame=scroller();label(listFrame,"Прокачка аккаунта · обзор",18)
            dashboard=label(listFrame,"Ожидание данных…",14);dashboard.Size=UDim2.new(1,-12,0,172);dashboard.TextYAlignment=Enum.TextYAlignment.Top
            local controls=row(listFrame,44)
            local rescan=button(controls,"Проверить API",145,function() app:pause("Повторная проверка API");app:rescan();return true end);rescan.Position=UDim2.fromOffset(8,6)
            local diag=button(controls,"Диагностика",145,function() showPage("Диагностика");return true end);diag.Position=UDim2.fromOffset(161,6)
            local rejoin=button(controls,"Перезайти",145,function()
                app:pause("Переход на сервер");app:saveState()
                app.Services.TeleportService:Teleport(game.PlaceId,app.Player);return true
            end);rejoin.Position=UDim2.fromOffset(314,6)
            local reset=button(controls,"Сброс статистики",175,function()
                app:resetDisplayStats();return true,"Статистика сброшена; лимиты расходов сохранены"
            end);reset.Position=UDim2.fromOffset(467,6)
            local recovery=row(listFrame,70)
            local goals=button(recovery,"Цели аккаунта",180,function() showPage("Цели аккаунта");return true end,colors.Blue);goals.Position=UDim2.fromOffset(8,6)
            local acknowledge=button(recovery,"Я проверил результат в игре",270,function() return app:acknowledgeTransaction() end,colors.Bad)
            acknowledge.Position=UDim2.fromOffset(196,6)
            local note=label(recovery,"Красная кнопка снимает блокировку неизвестной операции после твоей проверки. Учтённые расходы не обнуляются.",11)
            note.Position=UDim2.fromOffset(8,41);note.Size=UDim2.new(1,-16,0,25)
            logBox=label(listFrame,"",12);logBox.Size=UDim2.new(1,-12,0,400);logBox.TextYAlignment=Enum.TextYAlignment.Top;logBox.TextColor3=colors.Muted
        end
    end
    local pages={"Обзор","Конфиги","Цели аккаунта","Progression","General","Travel","Farm","Convert","Tokens","Quests","Hive","Shop","Toys","Combat","Planters","Consumables","Диагностика"}
    for i,page in ipairs(pages) do local b=button(nav,titles[page] or page,149,function() showPage(page);return true end);b.LayoutOrder=i end
    app.UIRefresh=function() showPage(currentPage=="JSON" and "Конфиги" or currentPage) end
    showPage("Обзор")
    task.spawn(function()
        while not app.Unloaded do
            scaleWindow();start.Text=app.Running and "Работает" or "Старт"
            if dashboard then
                local s=app.Snapshot;local elapsed=math.max(1,os.clock()-app.Session.Started)
                local blocked={};for k,v in pairs(app.Blocked) do blocked[#blocked+1]=k..": "..v end;table.sort(blocked)
                dashboard.Text=string.format("%s  ·  задача: %s  ·  профиль: %s\nМёд: %s  |  заработано: %s  |  темп: %s/ч\nПыльца: %s / %s  |  пчёлы: %d  |  средний уровень: %s\nРасходы: %s  |  конвертации: %d  |  собранные токены: %d\nСледующая цель: %s\n%s",
                    app.Status,app.TaskName,app.Profile,Core.format(s.Honey),Core.format(app.Session.Earned),Core.format(app.Session.Earned/elapsed*3600),
                    Core.format(s.Pollen),Core.format(s.Capacity),s.Bees or 0,s.AverageLevel and string.format("%.1f",s.AverageLevel) or "?",
                    Core.format(app.Session.Spent),app.Session.Conversions,app.Session.Tokens,app.NextGoal or "—",
                    (app.ProgressStage or "Определение прогресса").." | "..tostring(s.Collector or "сборщик неизвестен").." / "..tostring(s.Backpack or "рюкзак неизвестен").."\n"..
                    (#blocked>0 and ("Недоступно: "..table.concat(blocked," | "):sub(1,450)) or ""))
            end
            if logBox then
                local lines={"Журнал (последние 18 записей):"}
                for i=math.max(1,#app.Log-17),#app.Log do local r=app.Log[i];lines[#lines+1]=r.Time.." ["..r.Level.."] "..r.Message:sub(1,160) end
                logBox.Text=table.concat(lines,"\n")
            end
            task.wait(1)
        end
    end)
    return gui
end
return UI

end)()

-- This file is appended after the three bundled modules by tools/build.mjs.
if not game or not game.GetService then error("Run this script in a Roblox executor") end
local Env=type(getgenv)=="function" and getgenv() or _G
local old=Env.BSSAutoProgress
if type(old)=="table" and type(old.Unload)=="function" then pcall(old.Unload) end
local deadline=os.clock()+60
while not game:IsLoaded() and os.clock()<deadline do task.wait(0.2) end
if not game:IsLoaded() then error("Roblox did not finish loading within 60 seconds") end
if game.PlaceId~=1537690962 and Env.BSSAP_ALLOW_OTHER_PLACE~=true then
    error("This place is not the main Bee Swarm Simulator place. For a known test place, explicitly set BSSAP_ALLOW_OTHER_PLACE=true.")
end
local Players=game:GetService("Players")
while not Players.LocalPlayer and os.clock()<deadline do task.wait(0.2) end
if not Players.LocalPlayer then error("LocalPlayer is unavailable") end
local config=Core.defaults()
if type(Env.BSSAP_CONFIG)=="table" then
    local clean,err=Core.validate(Env.BSSAP_CONFIG);if not clean then error("BSSAP_CONFIG: "..err) end;config=clean
end
local app=Runtime.new(Core,config,Env)
local public={Version=Core.VERSION}
public.Start=function() return app:start() end
public.Pause=function() app:pause("Пауза через API") end
public.Unload=function() app:unload() end
public.GetConfig=function() return Core.copy(app.Config) end
public.SetConfig=function(c) local ok,err=app:setConfig(c,false);if ok and app.UIRefresh then app.UIRefresh() end;return ok,err end
public.Export=function() return app:export() end
public.Import=function(raw) local ok,err=app:import(raw);if ok and app.UIRefresh then app.UIRefresh() end;return ok,err end
public.Save=function(name) return app:save(name) end
public.Load=function(name) local ok,err=app:load(name);if ok and app.UIRefresh then app.UIRefresh() end;return ok,err end
public.ApplyPreset=function(name) local ok,err=app:applyPreset(name);if ok and app.UIRefresh then app.UIRefresh() end;return ok,err end
public.ListProfiles=function() return app:listProfiles() end
public.Diagnostics=function() return app:diagnostics() end
public.ResetStats=function() app:resetDisplayStats() end
public.Progress=function() return Core.copy(app.Progress or {}) end
public.Rescan=function() app:pause("Повторная проверка API");app:rescan() end
Env.BSSAutoProgress=public
UI.new(Core,app)
app:boot()
return public
