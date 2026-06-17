_G.AutoKaitun=true _G.AutoStats=true _G.AutoMelee=true _G.AutoGetSwords=true _G.AutoSoulGuitar=true _G.AutoDarkbeardHop=false _G.AutoSeaEvents=true _G.AutoBusoHaki=true _G.AutoKenHaki=true _G.SelectWeapon="Melee" _G.WebhookURL="" _G.AutoRandomFruit=true _G.AutoSea3FruitQuest=true

local P=game:GetService"Players" local plr=P.LocalPlayer local RS=game:GetService"ReplicatedStorage" local TS=game:GetService"TweenService" local HS=game:GetService"HttpService" local TPS=game:GetService"TeleportService" local VIM=game:GetService"VirtualInputManager" local VU=game:GetService"VirtualUser"
local questLock,spec,hopCnt=false,false,0

pcall(function() if plr.PlayerGui:FindFirstChild"AsunaMenu" then plr.PlayerGui.AsunaMenu:Destroy() end end)
local sg=Instance.new("ScreenGui",plr.PlayerGui) sg.Name="AsunaMenu" sg.ResetOnSpawn=false
local main=Instance.new("Frame",sg) main.Size=UDim2.new(0,320,0,180) main.Position=UDim2.new(0.05,0,0.2,0) main.BackgroundColor3=Color3.fromRGB(40,40,45) main.BorderSizePixel=0 main.Active=true main.Draggable=true
local corn=Instance.new("UICorner",main) corn.CornerRadius=UDim.new(0,12)
local img=Instance.new("ImageLabel",main) img.Size=UDim2.new(0,120,0,180) img.Position=UDim2.new(0,0,0,0) img.Image="rbxassetid://13470724816" img.BackgroundTransparency=1 img.ScaleType=Enum.ScaleType.Crop
local icorn=Instance.new("UICorner",img) icorn.CornerRadius=UDim.new(0,12)
local title=Instance.new("TextLabel",main) title.Size=UDim2.new(0,180,0,30) title.Position=UDim2.new(0,130,0,10) title.Text="ASUNA HUB (2026)" title.TextColor3=Color3.fromRGB(255,180,190) title.TextSize=18 title.Font=Enum.Font.GothamBold title.BackgroundTransparency=1 title.TextXAlignment=Enum.TextXAlignment.Left
local btn=Instance.new("TextButton",main) btn.Size=UDim2.new(0,170,0,40) btn.Position=UDim2.new(0,130,0,70) btn.BackgroundColor3=_G.AutoKaitun and Color3.fromRGB(230,80,100)or Color3.fromRGB(60,60,65) btn.Text=_G.AutoKaitun and"STATUS: ON"or"STATUS: OFF" btn.TextColor3=Color3.fromRGB(255,255,255) btn.TextSize=14 btn.Font=Enum.Font.GothamBold
local bcorn=Instance.new("UICorner",btn) bcorn.CornerRadius=UDim.new(0,8)
local ver=Instance.new("TextLabel",main) ver.Size=UDim2.new(0,170,0,20) ver.Position=UDim2.new(0,130,0,150) ver.Text="Status: Anti-ban Active" ver.TextColor3=Color3.fromRGB(150,150,150) ver.TextSize=11 ver.Font=Enum.Font.Gotham ver.BackgroundTransparency=1 ver.TextXAlignment=Enum.TextXAlignment.Left
btn.MouseButton1Click:Connect(function()_G.AutoKaitun=not _G.AutoKaitun btn.Text=_G.AutoKaitun and"STATUS: ON"or"STATUS: OFF" btn.BackgroundColor3=_G.AutoKaitun and Color3.fromRGB(230,80,100)or Color3.fromRGB(60,60,65)end)

repeat task.wait()until game:IsLoaded()and plr:FindFirstChild"Data"and plr.Data:FindFirstChild"Level"
if VU then VU:CaptureController() end

-- ================= TỰ ĐỘNG REDEEM CODE (NEW 2026) =================
task.spawn(function()
    local codes = {
        "KITT_RESET", "Sub2CaptainMaui", "DEVSCOOKING", "SUB2GAMERROBOT_EXP1", 
        "Sub2OfficialNoobie", "BIGNEWS", "THEBIGONE", "STRAWHATMAINE", 
        "SUB2NOOBMASTER123", "SUB2UNCLEKIZARU", "Sub2Sub2", "Axiore", 
        "TantaiGaming", "MAGICBUS", "JCWK", "fudd10_v2", "FUDD10", "CHANDLER"
    }
    for _, code in ipairs(codes) do
        pcall(function()
            RS.Remotes.CommF_:InvokeServer("RedeemCode", code)
        end)
        task.wait(0.5) -- Tránh spam request quá nhanh khiến game bị lag
    end
    print("✨ Đã tự động nhập xong danh sách Code!")
end)
-- =================================================================

local function hop()
    if hopCnt>5 then hopCnt=0 task.wait(30)return false end
    local pid=game.PlaceId local url="https://games.roblox.com/v1/games/"..pid.."/servers/Public?sortOrder=Asc&limit=100"
    local s,d=pcall(function()return HS:JSONDecode(game:HttpGet(url))end)
    if s and d and d.data then
        local a={}for _,v in ipairs(d.data)do if v.playing<v.maxPlayers and v.id~=game.JobId then table.insert(a,v.id)end end
        if #a>0 then TPS:TeleportToPlaceInstance(pid,a[math.random(1,#a)],plr)task.wait(10)hopCnt=0 return true end
    end
    hopCnt=hopCnt+1 return false
end

local function eq()
    local c=plr.Character if not c or not c:FindFirstChild"Humanoid"then return nil end
    local t=c:FindFirstChildOfClass"Tool"
    if _G.SelectWeapon=="Melee"then
        if t and(t.ToolTip=="Combat"or t.ToolTip=="Melee")then return t end
        for _,v in ipairs(plr.Backpack:GetChildren())do if v:IsA"Tool"and(v.ToolTip=="Combat"or v.ToolTip=="Melee")then c.Humanoid:EquipTool(v)return v end end
    elseif _G.SelectWeapon=="Sword"then
        if t and t.ToolTip=="Sword"then return t end
        for _,v in ipairs(plr.Backpack:GetChildren())do if v:IsA"Tool"and v.ToolTip=="Sword"then c.Humanoid:EquipTool(v)return v end end
    end
    return t
end

local function tp(cf)
    if not cf then return end
    local c=plr.Character if not c or not c:FindFirstChild"HumanoidRootPart"or not c:FindFirstChild"Humanoid"or c.Humanoid.Health<=0 then return end
    local r=c.HumanoidRootPart local d=(r.Position-cf.Position).Magnitude
    if d<15 then r.CFrame=cf return end
    local tw=TS:Create(r,TweenInfo.new(d/300,Enum.EasingStyle.Linear),{CFrame=cf})tw:Play()
    local died=false local co=c.Humanoid.Died:Connect(function()died=true tw:Cancel()end)
    while tw.PlaybackState==Enum.PlaybackState.Playing and not died do task.wait(.05)end
    if co then co:Disconnect()end
end

local function atk()
    pcall(function()
        local t=eq() if t then t:Activate()end
        if VU then VU:ClickButton1(Vector2.new(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2))end
        VIM:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2,0,true,game,1)task.wait(0.01)VIM:SendMouseButtonEvent(workspace.CurrentCamera.ViewportSize.X/2,workspace.CurrentCamera.ViewportSize.Y/2,0,false,game,1)
    end)
end

local function sea()local id=game.PlaceId return id==2753915549 and 1 or id==4442272125 and 2 or id==7449423635 and 3 or 0 end

local qd={[1]={{min=1,max=14,q="BanditQuest1",m="Bandit",n=CFrame.new(1059,16,1549)},{min=15,max=29,q="MonkeyQuest1",m="Monkey",n=CFrame.new(-1598,36,153)}},[2]={{min=700,max=799,q="Area1Quest",m="Raider",n=CFrame.new(-425,73,1836)}},[3]={{min=1500,max=math.huge,q="PiratePortQuest",m="Pirate Millionaire",n=CFrame.new(-250,70,5400)}}}
local function getQ()local list=qd[sea()]if not list then return nil end for _,v in ipairs(list)do if plr.Data.Level.Value>=v.min and plr.Data.Level.Value<=v.max then return v end end return nil end

task.spawn(function()
    while true do
        task.wait(.1)
        if not _G.AutoKaitun or spec or questLock then continue end
        if _G.AutoDarkbeardHop and sea()==2 and workspace:FindFirstChild"Enemies"then
            local f=false for _,e in ipairs(workspace.Enemies:GetChildren())do if e.Name=="Darkbeard"and e:FindFirstChild"Humanoid"and e.Humanoid.Health>0 then f=true break end end
            if not f then hop()continue end
        end
        local q=getQ()if not q then continue end
        local hq=plr.PlayerGui.Main:FindFirstChild"Quest"
        if not hq or not hq.Visible then
            tp(q.n)task.wait(.5)pcall(function()RS.Remotes.CommF_:InvokeServer("StartQuest",q.q,1)end)
        else
            local tg=nil
            if workspace:FindFirstChild"Enemies"then
                for _,m in ipairs(workspace.Enemies:GetChildren())do if m.Name==q.m and m:FindFirstChild"Humanoid"and m.Humanoid.Health>0 then tg=m break end end
            end
            if tg then
                while tg and tg.Parent and tg:FindFirstChild"Humanoid"and tg.Humanoid.Health>0 and _G.AutoKaitun and not spec and plr.Character and plr.Character:FindFirstChild"Humanoid"and plr.Character.Humanoid.Health>0 do
                    if not questLock then
                        local targetCFrame=tg.HumanoidRootPart.CFrame
                        tp(targetCFrame*CFrame.new(0,10,0))
                        if workspace:FindFirstChild"Enemies"then
                            local count=0
                            for _,m in ipairs(workspace.Enemies:GetChildren())do
                                if m.Name==q.m and m:FindFirstChild"HumanoidRootPart"and m:FindFirstChild"Humanoid"and m.Humanoid.Health>0 then
                                    if(m.HumanoidRootPart.Position-targetCFrame.Position).Magnitude<150 and count<4 then
                                        m.HumanoidRootPart.CFrame=targetCFrame
                                        m.Humanoid.JumpPower=0
                                        m.Humanoid.WalkSpeed=0
                                        count=count+1
                                    end
                                end
                            end
                        end
                        atk()
                    end
                    task.wait(.1)
                end
            else
                tp(q.n*CFrame.new(0,20,0))task.wait(1)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(1) do
        local c=plr.Character if not c or not c:FindFirstChild"Humanoid"or c.Humanoid.Health<=0 then continue end
        if _G.AutoBusoHaki and not c:FindFirstChild"HasBuso"then pcall(function()RS.Remotes.CommF_:InvokeServer("Buso")end)end
        if _G.AutoKenHaki and not(c:FindFirstChild"HasKen"or c:GetAttribute"KenHaki")then VIM:SendKeyEvent(true,Enum.KeyCode.E,false,game)task.wait(.05)VIM:SendKeyEvent(false,Enum.KeyCode.E,false,game)end
        if _G.AutoStats and plr.Data.Points.Value>0 then local pts=plr.Data.Points.Value pcall(function()RS.Remotes.CommF_:InvokeServer("AddPoint","Melee",math.floor(pts/2))RS.Remotes.CommF_:InvokeServer("AddPoint","Defense",math.floor(pts/2))end)end
    end
end)

local function has(n)return plr.Backpack:FindFirstChild(n)or(plr.Character and plr.Character:FindFirstChild(n))end

task.spawn(function()
    while task.wait(15)do
        if not _G.AutoMelee or spec then continue end
        pcall(function()
            local b,f,rem,lv=plr.Data.Beli.Value,plr.Data.Fragments.Value,RS.Remotes.CommF_,plr.Data.Level.Value
            if lv>=700 then
                if b>=3e6 and not has"Superhuman"then rem:InvokeServer("BuySuperhuman")end
                if f>=1500 and not has"DragonClaw"then rem:InvokeServer("BlackbeardReward","DragonClaw","BlackbeardReward")end
            else
                if b>=5e5 and not has"FishmanKarate"then rem:InvokeServer("BuyFishmanKarate")end
                if b>=3e5 and not has"Electro"then rem:InvokeServer("BuyElectro")end
                if b>=15e4 and not has"DarkStep"then rem:InvokeServer("BuyDarkStep")end
            end
            if lv>=1500 and f>=5000 then
                if b>=5e6 then
                    if not has"Godhuman"then rem:InvokeServer("BuyGodhuman")end
                    if not has"SanguineArt"then rem:InvokeServer("BuySanguineArt")end
                elseif b>=3e6 then
                    if not has"ElectricClaw"then rem:InvokeServer("BuyElectricClaw")end
                    if not has"DragonTalon"then rem:InvokeServer("BuyDragonTalon")end
                elseif b>=2.5e6 then
                    if not has"DeathStep"then rem:InvokeServer("BuyDeathStep")end
                    if not has"SharkmanKarate"then rem:InvokeServer("BuySharkmanKarate")end
                end
            end
        end)
    end
end)

local function doSpec(fn)if questLock then return false end questLock,spec=true,true local ok=pcall(fn)questLock,spec=false,false return ok end

task.spawn(function()
    while task.wait(12)do
        if not _G.AutoGetSwords or spec then continue end
        local lv,b,s=plr.Data.Level.Value,plr.Data.Beli.Value,sea()
        if s==1 and lv>=200 and not has"Saber"then
            doSpec(function()
                local boss=workspace.Enemies:FindFirstChild"Saber Expert"
                if boss and boss:FindFirstChild"Humanoid"and boss.Humanoid.Health>0 then
                    for i=1,5 do RS.Remotes.CommF_:InvokeServer("SaberQuest","Button"..i)task.wait(.3)end
                    repeat
                        if plr.Character and plr.Character:FindFirstChild"Humanoid"and plr.Character.Humanoid.Health>0 and boss and boss.Parent and boss:FindFirstChild"HumanoidRootPart"then
                            tp(boss.HumanoidRootPart.CFrame*CFrame.new(0,10,0))atk()
                        end
                        task.wait(.1)
                    until not boss or not boss.Parent or boss.Humanoid.Health<=0
                end
            end)
        end
        if s==2 and lv>=1000 and b>=2e6 then
            local rem=RS.Remotes.CommF_ rem:InvokeServer("LegendarySwordDealer","Wando")rem:InvokeServer("LegendarySwordDealer","Shisui")rem:InvokeServer("LegendarySwordDealer","Saddi")rem:InvokeServer("BuyTrueTripleKatana")
        end
        if s==3 and lv>=2200 then
            if not has"Yama"then doSpec(function()tp(CFrame.new(-6115,10,4320))task.wait(1)RS.Remotes.CommF_:InvokeServer("CursedDualKatanaQuest","PullYama")end)end
            if not has"Tushita"then
                doSpec(function()
                    local indra=workspace.Enemies:FindFirstChild"rip_indra"
                    if indra and indra:FindFirstChild"Humanoid"and indra.Humanoid.Health>0 then
                        tp(CFrame.new(5200,15,-1400))for i=1,5 do RS.Remotes.CommF_:InvokeServer("TushitaQuest","Torch"..i)task.wait(.5)end
                        local longma=workspace.Enemies:FindFirstChild"Longma"
                        if longma and longma:FindFirstChild"Humanoid"and longma.Humanoid.Health>0 then
                            repeat
                                if plr.Character and plr.Character:FindFirstChild"Humanoid"and plr.Character.Humanoid.Health>0 and longma and longma.Parent and longma:FindFirstChild"HumanoidRootPart"then
                                    tp(longma.HumanoidRootPart.CFrame*CFrame.new(0,8,0))atk()
                                end
                                task.wait(.1)
                            until not longma or not longma.Parent or longma.Humanoid.Health<=0
                        end
                    end
                end)
            end
        end
    end
end)

task.spawn(function()
    while task.wait(15)do
        if not _G.AutoSoulGuitar or spec or sea()~=3 or plr.Data.Level.Value<2300 or has"Soul Guitar"then continue end
        doSpec(function()
            local cap=workspace.Enemies:FindFirstChild"Cursed Captain"or workspace.Enemies:FindFirstChild"CursedCaptain"
            if cap and cap:FindFirstChild"Humanoid"and cap.Humanoid.Health>0 then
                RS.Remotes.CommF_:InvokeServer("StartQuest","CursedShipQuest",1)tp(CFrame.new(-6500,10,4800))task.wait(1)
                for i=1,5 do RS.Remotes.CommF_:InvokeServer("CursedShipQuest","PullLever",i)task.wait(.2)end
                repeat
                    if plr.Character and plr.Character:FindFirstChild"Humanoid"and plr.Character.Humanoid.Health>0 and cap and cap.Parent and cap:FindFirstChild"HumanoidRootPart"then
                        tp(cap.HumanoidRootPart.CFrame*CFrame.new(0,10,0))atk()
                    end
                    task.wait(.1)
                until not cap or not cap.Parent or cap.Humanoid.Health<=0
                RS.Remotes.CommF_:InvokeServer("BuySoulGuitar")
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(7)do
        if not _G.AutoSeaEvents or spec then continue end
        pcall(function()
            local sf=workspace:FindFirstChild"SeaBeasts"or workspace:FindFirstChild"Boats"
            if sf then for _,o in ipairs(sf:GetChildren())do if o:IsA"Model"and o:FindFirstChild"Humanoid"and o.Humanoid.Health>0 and(o.Name:find"SeaBeast"or o.Name:find"Ship"or o.Name:find"Raid")then tp(o.HumanoidRootPart.CFrame*CFrame.new(0,15,0))atk()task.wait(.5)end end end
        end)
    end
end)

task.spawn(function()
    while task.wait(5)do
        if not _G.AutoRandomFruit or spec or questLock then continue end
        pcall(function()
            for _,o in ipairs(workspace:GetChildren())do
                if o:IsA"Model"and o.Name:find"Fruit"then
                    local hrp=o:FindFirstChild"HumanoidRootPart"or o:FindFirstChild"Handle"
                    if hrp then
                        doSpec(function()
                            tp(hrp.CFrame*CFrame.new(0,2,0))task.wait(.5)VIM:SendKeyEvent(true,Enum.KeyCode.E,false,game)task.wait(.05)VIM:SendKeyEvent(false,Enum.KeyCode.E,false,game)task.wait(.5)
                            pcall(function()RS.Remotes.CommF_:InvokeServer("StoreFruit",o.Name,o)end)
                        end)break
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while task.wait(10)do
        if not _G.AutoSea3FruitQuest or sea()~=2 or plr.Data.Level.Value<1500 or spec or questLock then continue end
        pcall(function()
            local st=nil pcall(function()st=RS.Remotes.CommF_:InvokeServer("GetQuestProgress","TrevorQuest")end)
            if st=="Completed"or st==true then return end
            local inv={}pcall(function()inv=RS.Remotes.CommF_:InvokeServer("getInventoryFruits")end)
            if not inv or #inv==0 then for _,it in ipairs(plr.Backpack:GetChildren())do if it:IsA"Tool"and it.Name:find"Fruit"then table.insert(inv,it)end end end
            local target=nil
            for _,fr in ipairs(inv)do
                local price=0
                if fr:IsA"Tool"then
                    price=fr:GetAttribute"Price"or 0
                    if price==0 and fr:FindFirstChild"ToolTip"then price=tonumber(string.match(tostring(fr.ToolTip.Value),"%d+"))or 0 end
                elseif type(fr)=="table"then price=fr.Price or 0 end
                if price>=1000000 then target=fr break end
            end
            if not target then return end
            local trevor=workspace:FindFirstChild"NPCs"and(workspace.NPCs:FindFirstChild"Trevor"or workspace.NPCs:FindFirstChild"King's Explorer")if not trevor then tp(CFrame.new(-2000,50,-1000))return end
            tp(trevor.HumanoidRootPart.CFrame*CFrame.new(0,5,3))task.wait(.5)
            if not(plr.PlayerGui.Main:FindFirstChild"Quest"and plr.PlayerGui.Main.Quest.Visible)then pcall(function()RS.Remotes.CommF_:InvokeServer("StartQuest","TrevorQuest",1)end)task.wait(1)end
            pcall(function()if target:IsA"Tool"then RS.Remotes.CommF_:InvokeServer("TrevorQuest","SubmitFruit",target)else RS.Remotes.CommF_:InvokeServer("TrevorQuest","SubmitFruit",target.Name)end end)task.wait(.5)
            pcall(function()RS.Remotes.CommF_:InvokeServer("TrevorQuest","Complete")end)task.wait(1)
        end)
    end
end)

print("✅ Asuna Hub v2026 - Auto Redeem Code Added!")
