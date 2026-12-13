-- Decompiled from MoonSec V3 (bytecode -> unluac -> beautifier)
-- By ZeroVector101

-- Shared Fixed Spawner library with a guarded camera-shake implementation.
-- Load it once, then reuse the existing Library table for every entity.
local Library
local function loadFixedSpawner()
    if Library then
        return Library
    end

    local url = "https://raw.githubusercontent.com/ala22221/Backups-of-some-stuff/refs/heads/main/Fixed%20Spawner%20by%20DripCapybara.lua"
    local source = game:HttpGet(url)
    if type(source) ~= "string" or #source == 0 then
        error("Hardcore: Fixed Spawner download returned empty source")
    end

    local first = source:find("-- Camera Shake", 1, true)
    local last = source:find("-- Player Detection", first or 1, true)
    if first and last then
        local safeCameraBlock = [[-- Camera Shake
        local shakeConfig = entityTable.Config and entityTable.Config.CamShake
        local primaryPart = entityModel and entityModel.PrimaryPart
        local shaker = ModuleScripts.MainGame and ModuleScripts.MainGame.camShaker
        local playerRoot = getPlayerRoot()

        if shakeConfig and shakeConfig[1] == true
            and type(shakeConfig[2]) == "table"
            and tonumber(shakeConfig[3]) and tonumber(shakeConfig[3]) > 0
            and primaryPart and primaryPart.Parent
            and playerRoot and playerRoot.Parent
            and shaker and type(shaker.ShakeOnce) == "function" then

            local maxDistance = tonumber(shakeConfig[3])
            local distance = (playerRoot.Position - primaryPart.Position).Magnitude
            if distance <= maxDistance then
                -- Throttle each entity independently so Stepped cannot spam ShakeOnce.
                local env = getgenv and getgenv() or _G
                local throttle = rawget(env, "__HardcoreSpawnerShakeThrottle")
                if type(throttle) ~= "table" then
                    throttle = setmetatable({}, {__mode = "k"})
                    rawset(env, "__HardcoreSpawnerShakeThrottle", throttle)
                end

                local now = os.clock()
                if now - (throttle[entityModel] or 0) >= 0.15 then
                    local args = table.clone(shakeConfig[2])
                    local baseMagnitude = tonumber(args[1])
                    if baseMagnitude then
                        throttle[entityModel] = now
                        args[1] = math.max(0, baseMagnitude / maxDistance * (maxDistance - distance))
                        local ok, err = pcall(function()
                            shaker:ShakeOnce(table.unpack(args))
                        end)
                        if not ok then
                            warn("[Hardcore CameraShake] ShakeOnce failed: " .. tostring(err))
                        end
                    end
                end
            end
        end

        ]]
        source = source:sub(1, first - 1) .. safeCameraBlock .. source:sub(last)
    else
        warn("[Hardcore] Fixed Spawner camera section was not found; using downloaded source unchanged")
    end

    local loader, compileError = loadstring(source)
    if not loader then
        error("Hardcore: Fixed Spawner compile error: " .. tostring(compileError))
    end
    Library = loader()
    if type(Library) ~= "table" or type(Library.createEntity) ~= "function" or type(Library.runEntity) ~= "function" then
        Library = nil
        error("Hardcore: Fixed Spawner did not return a valid library")
    end
    return Library
end

-- Available owner/admin chat commands (spawn commands and utility commands).
print("[Hardcore] Entity commands: /a60, /60, /a-60, /a90, /90, /a-90, /a200, /a-200, /200, /trollface, /troll, /ripper, /rebound, /reb, /shocker, /frostbite, /deergod, /deer god, /dg, /cease, /silence, /sil | Other: /dread, /die, /ks, /killyourself, /kp, /killplayers")

-- Fire the game's achievement notification directly; do not mutate ReplicatedStorage.Achievements.
local function FireHardcoreAchievement()
    local env = getgenv and getgenv() or _G
    local remotes = game:GetService("ReplicatedStorage"):FindFirstChild("RemotesFolder")
    local event = remotes and remotes:FindFirstChild("AchievementUnlock")
    if not event then
        warn("[Hardcore] Achievement notification skipped: RemotesFolder.AchievementUnlock was not found")
        return false
    end

    local data = {
        BadgeId = tonumber(env.BadgeId) or 0,
        ComingSoon = false,
        Reason = tostring(env.Reason or ""),
        Order = tonumber(env.Order) or 0,
        AutoCheck = false,
        Hidden = false,
        Secret = false,
        Title = tostring(env.Title or "Achievement"),
        Image = tostring(env.Image or ""),
        Name = tostring(env.Name or env.Title or "Achievement"),
        Category = tonumber(env.Category) or 10,
        Desc = tostring(env.Description or env.Desc or ""),
        Legacy = false,
        Theme = env.Theme or "",
        Meta = false,
    }

    local ok, err = pcall(function()
        firesignal(event.OnClientEvent, data)
    end)
    if not ok then
        warn("[Hardcore] Achievement notification failed: " .. tostring(err))
        return false
    end
    return true
end

local instance2, v2, v3, str, v4, str2, str3, str4, str5, str6, str7, instance3, str8, str9, instance4, str10, instance5, str11, str12, str13, str14, str15, str16, str17, tick2, player, instance6, num, str18, v5, num2, character, num3, v6, str19, num4, flag, flag2, v7, hookmetamethod2, connection, str20, str21, num5, num6, num7, str22, spawn2, flag3, flag4
instance2 = workspace
v2 = instance2
instance2 = instance2.FindFirstChild
instance2 = instance2(v2, "hardcoreInit")
if instance2 then
    return
end
instance2 = 20
v2 = 0
local now = tick()
v3 = Instance
v3 = v3.new
str = "Hint"
v4 = workspace
v3 = v3(str, v4)
v3.Text = "Started Loading Hardcore"
function str()
    wait()
    v2 = v2 + 1
    v3.Text = string.format("Loading Hardcore... %s / %s", tostring(v2), tostring(instance2))
end
updt = str
str = game
v4 = str
str = str.GetObjects
str2 = "rbxassetid://12272255258"
str = str(v4, str2)
str = str[1]
v4 = updt
v4()
v4 = game
str2 = v4
v4 = v4.GetObjects
str3 = "rbxassetid://12272798431"
v4 = v4(str2, str3)
v4 = v4[1]
str2 = updt
str2()
str2 = game
str3 = str2
str2 = str2.GetObjects
str4 = "rbxassetid://12254145022"
str2 = str2(str3, str4)
str2 = str2[1]
str3 = updt
str3()
str3 = game
str4 = str3
str3 = str3.GetObjects
str5 = "rbxassetid://12262854624"
str3 = str3(str4, str5)
str3 = str3[1]
str4 = updt
str4()
str4 = game
str5 = str4
str4 = str4.GetObjects
str6 = "rbxassetid://12797547314"
str4 = str4(str5, str6)
str4 = str4[1]
str5 = updt
str5()
str5 = game
str6 = str5
str5 = str5.GetObjects
str5 = str5(str6, "rbxassetid://11547803978")
str5 = str5[1]
str6 = updt
str6()
str6 = game
local v12 = str6
str6 = str6.GetObjects
str7 = "rbxassetid://12543866876"
str6 = str6(v12, str7)
str6 = str6[1]
if not str6 then
    str6 = nil
end
updt()
-- Sound downloads are optional: a failed download must not stop the whole script.
local function reportMissingSound(name, reason)
    warn("[Hardcore] Missing sound '" .. tostring(name) .. "': " .. tostring(reason))
end

local function getAssetFunction()
    if typeof(getcustomasset) == "function" then
        return getcustomasset
    end
    if typeof(getsynasset) == "function" then
        return getsynasset
    end
    return nil
end

local function downloadSound(url, fileName)
    local assetFunction = getAssetFunction()
    if not assetFunction then
        reportMissingSound(fileName, "getcustomasset/getsynasset is unavailable")
        return nil
    end

    local ok, result = pcall(function()
        local audioData
        if type(game.HttpGet) == "function" then
            audioData = game:HttpGet(url)
        elseif type(request) == "function" then
            local response = request({Url = url, Method = "GET"})
            if response and response.Success then
                audioData = response.Body
            else
                error("HTTP request failed" .. (response and (": " .. tostring(response.StatusCode)) or ""))
            end
        else
            error("no supported HTTP download method")
        end
        if type(audioData) ~= "string" or #audioData == 0 then
            error("download returned empty data")
        end
        writefile(fileName, audioData)
        local assetId = assetFunction(fileName)
        if type(assetId) ~= "string" or assetId == "" then
            error("custom asset conversion returned an empty ID")
        end
        return assetId
    end)

    if not ok or not result then
        reportMissingSound(fileName, result or "asset conversion failed")
        return nil
    end

    return result
end

local function fn(arg, arg2)
    local sound = Instance.new("Sound")
    sound.Name = tostring(arg2)
    sound.SoundId = downloadSound(arg, tostring(arg2) .. ".mp3") or ""
    return sound
end

function str7(arg, arg2)
    arg2 = tostring(arg2)
    return downloadSound(arg, "customObject_Sound_" .. arg2 .. ".mp3") or ""
end
GetGitSoundID = str7
str7 = fn
instance3 = "https://github.com/thatstinknoon/goob/blob/main/Followed..mp3?raw=true"
str8 = "followed"
str7 = str7(instance3, str8)
instance3 = updt
instance3()
instance3 = fn
str8 = "https://github.com/Noonie1/goob/blob/main/A-60jumpscare%20(1).mp3?raw=true"
str9 = "asixtyScareOmg"
instance3 = instance3(str8, str9)
str8 = updt
str8()
str8 = fn
str9 = "https://raw.githubusercontent.com/thatstinknoon/ReboundMain/main/ReboundMoving.mp3"
instance4 = "ReboundMoving"
str8 = str8(str9, instance4)
str9 = updt
str9()
str9 = fn
instance4 = "https://raw.githubusercontent.com/thatstinknoon/ReboundMain/main/KILL.mp3"
str10 = "ReboundMurder"
str9 = str9(instance4, str10)
instance4 = updt
instance4()
instance4 = fn
str10 = "https://raw.githubusercontent.com/thatstinknoon/ReboundMain/main/ReboundWarning.mp3"
instance5 = "ReboundWarning"
instance4 = instance4(str10, instance5)
str10 = updt
str10()
str10 = Instance
str10 = str10.new
instance5 = "Sound"
str10 = str10(instance5)
instance5 = fn
str11 = "https://github.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/blob/main/death.mp3?raw=true"
str12 = "NOOO"
instance5 = instance5(str11, str12)
str11 = updt
str11()
str11 = GetGitSoundID
str12 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Ambience_Infirmary_Entrence.mp3?raw=true"
str13 = "infermy"
str11 = str11(str12, str13)
str12 = updt
str12()
str12 = GetGitSoundID
str13 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Dark-Depths_Entrencebetter.mp3?raw=true"
str14 = "dork"
str12 = str12(str13, str14)
str13 = updt
str13()
str13 = GetGitSoundID
str14 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Here%20i%20come%20but%20WHAT%20THE%20FUCK.mp3?raw=true"
str15 = "NewSeek"
str13 = str13(str14, str15)
str14 = updt
str14()
str14 = GetGitSoundID
str15 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/raw/main/Figure%20Ambience.mp3?raw=true"
str16 = "NewFigure"
str14 = str14(str15, str16)
str15 = updt
str15()
str15 = GetGitSoundID
str16 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20End.mp3?raw=true"
str15 = str15(str16, "NewFigureEnd")
str16 = updt
str16()
str16 = GetGitSoundID
str17 = "NewFigureStart"
str16 = str16("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20Start.mp3?raw=true", str17)
updt()
str17 = tostring
tick2 = tick
tick2 = tick2()
tick2 = tick2 - now
str17 = str17(tick2)
v3.Text = "Done! Took: " .. str17
-- Report failed Roblox audio assets without interrupting the rest of the script.
local ContentProvider = game:GetService("ContentProvider")
local checkedSounds = setmetatable({}, {__mode = "k"})
local function checkSoundAsset(sound)
    if not sound:IsA("Sound") or checkedSounds[sound] then
        return
    end
    checkedSounds[sound] = true
    task.spawn(function()
        local soundId = sound.SoundId
        if not soundId or soundId == "" or soundId == "rbxassetid://0" then
            return
        end
        local ok, err = pcall(function()
            ContentProvider:PreloadAsync({sound}, function(_, status)
                if status == Enum.AssetFetchStatus.Failure then
                    reportMissingSound(sound.Name .. " (" .. soundId .. ")", "Roblox failed to load the audio asset")
                end
            end)
        end)
        if not ok then
            reportMissingSound(sound.Name .. " (" .. soundId .. ")", err)
        end
    end)
end

for _, descendant in ipairs(game:GetDescendants()) do
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end

game.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end)

local debris = game.Debris
str17 = debris
local addItem = debris.AddItem
tick2 = v3
player = 3
addItem(str17, tick2, player)
-- Removed unused external HWID blacklist and IP/hardware-ID webhook logger.
str17 = {}
tick2 = require
player = game
player = player.Players
player = player.LocalPlayer
player = player.PlayerGui
player = player.MainUI
player = player.Initiator
player = player.Main_Game
tick2 = tick2(player)
str17.MainGame = tick2
tick2 = false
player = false
local v13 = nil
instance6 = game
local v14 = instance6
instance6 = instance6.GetService
instance6 = instance6(v14, "ReplicatedStorage")
instance6 = instance6.Sounds
local v15 = instance6
instance6 = instance6.FindFirstChild
instance6 = instance6(v15, "LA_The Garden")
function PreloadSounds(arg, arg2)
    local soundsFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Sounds")
    if not soundsFolder then
        warn("[Hardcore] Cannot preload sound '" .. tostring(arg) .. "': ReplicatedStorage.Sounds is missing")
        return
    end

    if not soundsFolder:FindFirstChild("LA_" .. tostring(arg)) then
        local clone
        if instance6 and instance6:IsA("Sound") then
            clone = instance6:Clone()
        else
            clone = Instance.new("Sound")
            reportMissingSound("LA_The Garden", "template sound was not found; created an empty Sound instead")
        end

        clone.Name = "LA_" .. tostring(arg)
        clone.SoundId = tostring(arg2 or "")
        clone.Parent = soundsFolder
    end
end
print("Loade")
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.SoundId = "rbxassetid://10472612727"
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.Pitch = 0.55
num = 0
game.Lighting.FogColor = Color3.fromRGB(num, 0, 0)
game.Lighting.FogStart = 5
game.Lighting.FogEnd = 800
game.ReplicatedStorage.Sounds.BulbZap.SoundId = "rbxassetid://5837227586"
local v16 = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]
function num(arg)
    arg.Door.Material = "DiamondPlate"
    arg.Door.Color = Color3.fromRGB(80, 80, 80)
    arg.Door.Sign.Material = "Metal"
    arg.Door.Sign.Color = Color3.fromRGB(111, 111, 111)
    arg.Sign.Stinker.TextColor3 = Color3.new(0.8, 0.8, 0.8)
    arg.Sign.Stinker.Highlight.TextColor3 = Color3.new(0.6, 0.6, 0.6)
end
changedoormaterial = num
function num(arg, arg2)
    PreloadSounds(arg, arg2)
    gameid = game.PlaceId
    local Length2 = Length
    if not Length2 then
        Length2 = 5
    end
    Length = Length2
    if gameid == 6839171747 then
        game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Reminder.Enabled = true
        local module = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
        M = module
    elseif gameid == 6516141723 then
        game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby.Reminder.Enabled = true
        local module = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby)
        M = module
    end
    M.titlelocation(arg)
end
message2 = num
function num(arg)
    str17.MainGame.caption(arg, true, 4)
end
function ChangeStyle(arg, arg2)
    local name
    if not arg2 then
        arg2 = "Idk"
    end
    wait(0)
    if arg2 == "Chandelier" then
        local v, v9, v11, v48, v50, v52, v54, v56
        v, v9, v11, v48, name, v50, v52, v54, v56 = arg.Assets:GetDescendants()
        for _, instance in pairs(v, v9, v11, v48, name, v50, v52, v54, v56) do
            name = instance.Name
            if name == "Chandelier" then
                name = instance.Destroy
                name(instance)
            end
        end
        return
    end
    local v8, v10, v47, v49, v51, v53, v55, v57
    v8, v10, v47, v49, name, v51, v53, v55, v57 = arg.Assets.Light_Fixtures:GetDescendants()
    for _, instance in pairs(v8, v10, v47, v49, name, v51, v53, v55, v57) do
        name = instance.Name
        if name == "LightStand" then
            name = game
            name = name.ReplicatedStorage
            name = name.GameData
            name = name.LatestRoom
            name = name.Value
            if name < 51 then
                name = str6
                local v = name
                name = name.Clone
                name = name(v)
                name.Parent = arg.Assets.Light_Fixtures
                local fixture = name:FindFirstChild("LightFixture")
                local pointLight = fixture and fixture:FindFirstChild("PointLight")
                if pointLight then
                    pointLight.Changed:Connect(function()
                        local enabled = pointLight.Enabled
                        local neon = fixture:FindFirstChild("Neon")
                        local attachment = neon and neon:FindFirstChild("atachm")
                        local neonEffect = attachment and attachment:FindFirstChild("Ok you cannot tell me this isnt good")
                        if neonEffect and neonEffect:IsA("ParticleEmitter") then
                            neonEffect.Enabled = enabled
                        end
                        local brightEffect = neon and neon:FindFirstChild("Bright sh idfk")
                        local brightEmitter = brightEffect and brightEffect:FindFirstChildOfClass("ParticleEmitter")
                        if brightEmitter then
                            brightEmitter.Enabled = enabled
                        end
                        local dust = fixture:FindFirstChild("Dust")
                        local dustEmitter = dust and dust:FindFirstChildOfClass("ParticleEmitter")
                        if dustEmitter then
                            dustEmitter.Enabled = enabled
                        end
                    end)
                else
                    warn("[Hardcore] Light fixture clone has no PointLight; skipping its light-effect connection")
                end
                name:PivotTo(instance:GetPivot())
                instance:Destroy()
            else
                name = instance.Destroy
                name(instance)
            end
        end
    end
end
-- Eyes decal fix: target the exact fourth child and its Veins.Decal.
do
    local replicatedStorage = game:GetService("ReplicatedStorage")
    local misc = replicatedStorage:FindFirstChild("Misc")
    local eyes = misc and misc:FindFirstChild("Eyes")
    local eyeChildren = eyes and eyes:GetChildren()
    local targetEye = eyeChildren and eyeChildren[4]
    local veins = targetEye and targetEye:FindFirstChild("Veins")
    local decal = veins and veins:FindFirstChild("Decal")

    if decal and decal:IsA("Decal") then
        decal.Texture = "rbxassetid://1882220622"
    else
        warn("[Hardcore] Eyes decal fix skipped: ReplicatedStorage.Misc.Eyes:GetChildren()[4].Veins.Decal was not found")
    end
end
ChangeStyle(v16)
spawn(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
    print("Something much more deeper has begun.")
end)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function(value)
    local currentRooms = workspace:FindFirs updt
str10()
str10 = Instance
str10 = str10.new
instance5 = "Sound"
str10 = str10(instance5)
instance5 = fn
str11 = "https://github.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/blob/main/death.mp3?raw=true"
str12 = "NOOO"
instance5 = instance5(str11, str12)
str11 = updt
str11()
str11 = GetGitSoundID
str12 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Ambience_Infirmary_Entrence.mp3?raw=true"
str13 = "infermy"
str11 = str11(str12, str13)
str12 = updt
str12()
str12 = GetGitSoundID
str13 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Dark-Depths_Entrencebetter.mp3?raw=true"
str14 = "dork"
str12 = str12(str13, str14)
str13 = updt
str13()
str13 = GetGitSoundID
str14 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Here%20i%20come%20but%20WHAT%20THE%20FUCK.mp3?raw=true"
str15 = "NewSeek"
str13 = str13(str14, str15)
str14 = updt
str14()
str14 = GetGitSoundID
str15 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/raw/main/Figure%20Ambience.mp3?raw=true"
str16 = "NewFigure"
str14 = str14(str15, str16)
str15 = updt
str15()
str15 = GetGitSoundID
str16 = "https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20End.mp3?raw=true"
str15 = str15(str16, "NewFigureEnd")
str16 = updt
str16()
str16 = GetGitSoundID
str17 = "NewFigureStart"
str16 = str16("https://github.com/Sosnen/Ping-s-Dumbass-projects-/blob/main/Figure%20Start.mp3?raw=true", str17)
updt()
str17 = tostring
tick2 = tick
tick2 = tick2()
tick2 = tick2 - now
str17 = str17(tick2)
v3.Text = "Done! Took: " .. str17
-- Report failed Roblox audio assets without interrupting the rest of the script.
local ContentProvider = game:GetService("ContentProvider")
local checkedSounds = setmetatable({}, {__mode = "k"})
local function checkSoundAsset(sound)
    if not sound:IsA("Sound") or checkedSounds[sound] then
        return
    end
    checkedSounds[sound] = true
    task.spawn(function()
        local soundId = sound.SoundId
        if not soundId or soundId == "" or soundId == "rbxassetid://0" then
            return
        end
        local ok, err = pcall(function()
            ContentProvider:PreloadAsync({sound}, function(_, status)
                if status == Enum.AssetFetchStatus.Failure then
                    reportMissingSound(sound.Name .. " (" .. soundId .. ")", "Roblox failed to load the audio asset")
                end
            end)
        end)
        if not ok then
            reportMissingSound(sound.Name .. " (" .. soundId .. ")", err)
        end
    end)
end

for _, descendant in ipairs(game:GetDescendants()) do
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end

game.DescendantAdded:Connect(function(descendant)
    if descendant:IsA("Sound") then
        checkSoundAsset(descendant)
    end
end)

local debris = game.Debris
str17 = debris
local addItem = debris.AddItem
tick2 = v3
player = 3
addItem(str17, tick2, player)
-- Removed unused external HWID blacklist and IP/hardware-ID webhook logger.
str17 = {}
tick2 = require
player = game
player = player.Players
player = player.LocalPlayer
player = player.PlayerGui
player = player.MainUI
player = player.Initiator
player = player.Main_Game
tick2 = tick2(player)
str17.MainGame = tick2
tick2 = false
player = false
local v13 = nil
instance6 = game
local v14 = instance6
instance6 = instance6.GetService
instance6 = instance6(v14, "ReplicatedStorage")
instance6 = instance6.Sounds
local v15 = instance6
instance6 = instance6.FindFirstChild
instance6 = instance6(v15, "LA_The Garden")
function PreloadSounds(arg, arg2)
    local soundsFolder = game:GetService("ReplicatedStorage"):FindFirstChild("Sounds")
    if not soundsFolder then
        warn("[Hardcore] Cannot preload sound '" .. tostring(arg) .. "': ReplicatedStorage.Sounds is missing")
        return
    end

    if not soundsFolder:FindFirstChild("LA_" .. tostring(arg)) then
        local clone
        if instance6 and instance6:IsA("Sound") then
            clone = instance6:Clone()
        else
            clone = Instance.new("Sound")
            reportMissingSound("LA_The Garden", "template sound was not found; created an empty Sound instead")
        end

        clone.Name = "LA_" .. tostring(arg)
        clone.SoundId = tostring(arg2 or "")
        clone.Parent = soundsFolder
    end
end
print("Loade")
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.SoundId = "rbxassetid://10472612727"
game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Health.Music.Blue.Pitch = 0.55
num = 0
game.Lighting.FogColor = Color3.fromRGB(num, 0, 0)
game.Lighting.FogStart = 5
game.Lighting.FogEnd = 800
game.ReplicatedStorage.Sounds.BulbZap.SoundId = "rbxassetid://5837227586"
local v16 = workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]
function num(arg)
    arg.Door.Material = "DiamondPlate"
    arg.Door.Color = Color3.fromRGB(80, 80, 80)
    arg.Door.Sign.Material = "Metal"
    arg.Door.Sign.Color = Color3.fromRGB(111, 111, 111)
    arg.Sign.Stinker.TextColor3 = Color3.new(0.8, 0.8, 0.8)
    arg.Sign.Stinker.Highlight.TextColor3 = Color3.new(0.6, 0.6, 0.6)
end
changedoormaterial = num
function num(arg, arg2)
    PreloadSounds(arg, arg2)
    gameid = game.PlaceId
    local Length2 = Length
    if not Length2 then
        Length2 = 5
    end
    Length = Length2
    if gameid == 6839171747 then
        game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game.Reminder.Enabled = true
        local module = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
        M = module
    elseif gameid == 6516141723 then
        game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby.Reminder.Enabled = true
        local module = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Lobby)
        M = module
    end
    M.titlelocation(arg)
end
message2 = num
function num(arg)
    str17.MainGame.caption(arg, true, 4)
end
function ChangeStyle(arg, arg2)
    local name
    if not arg2 then
        arg2 = "Idk"
    end
    wait(0)
    if arg2 == "Chandelier" then
        local v, v9, v11, v48, v50, v52, v54, v56
        v, v9, v11, v48, name, v50, v52, v54, v56 = arg.Assets:GetDescendants()
        for _, instance in pairs(v, v9, v11, v48, name, v50, v52, v54, v56) do
            name = instance.Name
            if name == "Chandelier" then
                name = instance.Destroy
                name(instance)
            end
        end
        return
    end
    local v8, v10, v47, v49, v51, v53, v55, v57
    v8, v10, v47, v49, name, v51, v53, v55, v57 = arg.Assets.Light_Fixtures:GetDescendants()
    for _, instance in pairs(v8, v10, v47, v49, name, v51, v53, v55, v57) do
        name = instance.Name
        if name == "LightStand" then
            name = game
            name = name.ReplicatedStorage
            name = name.GameData
            name = name.LatestRoom
            name = name.Value
            if name < 51 then
                name = str6
                local v = name
                name = name.Clone
                name = name(v)
                name.Parent = arg.Assets.Light_Fixtures
                local fixture = name:FindFirstChild("LightFixture")
                local pointLight = fixture and fixture:FindFirstChild("PointLight")
                if pointLight then
                    pointLight.Changed:Connect(function()
                        local enabled = pointLight.Enabled
                        local neon = fixture:FindFirstChild("Neon")
                        local attachment = neon and neon:FindFirstChild("atachm")
                        local neonEffect = attachment and attachment:FindFirstChild("Ok you cannot tell me this isnt good")
                        if neonEffect and neonEffect:IsA("ParticleEmitter") then
                            neonEffect.Enabled = enabled
                        end
                        local brightEffect = neon and neon:FindFirstChild("Bright sh idfk")
                        local brightEmitter = brightEffect and brightEffect:FindFirstChildOfClass("ParticleEmitter")
                        if brightEmitter then
                            brightEmitter.Enabled = enabled
                        end
                        local dust = fixture:FindFirstChild("Dust")
                        local dustEmitter = dust and dust:FindFirstChildOfClass("ParticleEmitter")
                        if dustEmitter then
                            dustEmitter.Enabled = enabled
                        end
                    end)
                else
                    warn("[Hardcore] Light fixture clone has no PointLight; skipping its light-effect connection")
                end
                name:PivotTo(instance:GetPivot())
                instance:Destroy()
            else
                name = instance.Destroy
                name(instance)
            end
        end
    end
end
-- Eyes decal fix: target the exact fourth child and its Veins.Decal.
do
    local replicatedStorage = game:GetService("ReplicatedStorage")
    local misc = replicatedStorage:FindFirstChild("Misc")
    local eyes = misc and misc:FindFirstChild("Eyes")
    local eyeChildren = eyes and eyes:GetChildren()
    local targetEye = eyeChildren and eyeChildren[4]
    local veins = targetEye and targetEye:FindFirstChild("Veins")
    local decal = veins and veins:FindFirstChild("Decal")

    if decal and decal:IsA("Decal") then
        decal.Texture = "rbxassetid://1882220622"
    else
        warn("[Hardcore] Eyes decal fix skipped: ReplicatedStorage.Misc.Eyes:GetChildren()[4].Veins.Decal was not found")
    end
end
ChangeStyle(v16)
spawn(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
    print("Something much more deeper has begun.")
end)
game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function(value)
    local currentRooms = workspace:FindFirstChild("CurrentRooms")
    local room = currentRooms and currentRooms:FindFirstChild(tostring(value))

    if value > 52 or player then
        if room then
            ChangeStyle(room, "Chandelier")
        end
    end

    if value == 49 then
        message2("The Library", "rbxassetid://1835274270")
    elseif value > 64 and value < 80 then
        local assets = room and room:FindFirstChild("Assets")
        if assets and assets:FindFirstChild("Bed_Infirmary") then
            message2("The Infirmary", str11)
        end
    elseif value > 80 and value < 99 then
        local assets = room and room:FindFirstChild("Assets")
        if assets and assets:FindFirstChild("Garden_LanternUnique") then
            message2("The CourtYard", "rbxassetid://7132953277")
        end
    end

    if value == 53 then
        message2("The Dark Depths", str12)
        player = true
        tick2 = true
    elseif value == 90 then
        message2("The Lonely Garden", "rbxassetid://1847269119")
    elseif value == 100 then
        message2("The Abandoned Power Station", "rbxassetid://1837449237")
    end

    if room then
        ChangeStyle(room)
    else
        warn("[Hardcore] Current room " .. tostring(value) .. " was not ready when LatestRoom changed")
    end
end)
workspace.Ambience_Dark.Played:Connect(function()
    player = true
    wait(0.01)
    workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value].Assets.Light_Fixtures:Destroy()
    workspace.Ambience_Dark:Stop()
    game.Lighting.FogStart = 10
    game.Lighting.FogEnd = 10000000
end)
local playerGui = game.Players.LocalPlayer.PlayerGui
local frame = Instance.new("Frame")
local imageLabel = Instance.new("ImageLabel")
local uICorner = Instance.new("UICorner")
local uIPadding = Instance.new("UIPadding")
local frame2 = Instance.new("Frame")
local uICorner2 = Instance.new("UICorner")
str18 = "UIPadding"
local v24 = Instance.new(str18)
str18 = Instance
str18 = str18.new
str18 = str18("Frame")
local uICorner3 = Instance.new("UICorner")
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "StaminaGui"
local localPlayer = game.Players.LocalPlayer
v5 = localPlayer
screenGui.Parent = localPlayer.WaitForChild(v5, "PlayerGui")
screenGui.Enabled = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
frame.Name = "Sprint"
frame.Parent = screenGui
v5 = 0
frame.AnchorPoint = Vector2.new(v5, 1)
v5 = 255
num2 = 255
frame.BackgroundColor3 = Color3.fromRGB(v5, 255, num2)
frame.BackgroundTransparency = 1
v5 = 0.931555569
num2 = 0.987179458
frame.Position = UDim2.new(v5, 0, num2, 0)
v5 = 0.0556001104
num2 = 0.0756410286
frame.Size = UDim2.new(v5, 0, num2, 0)
frame.SizeConstraint = Enum.SizeConstraint.RelativeYY
frame.ZIndex = 1005
imageLabel.Parent = frame
v5 = 255
num2 = 189
imageLabel.BackgroundColor3 = Color3.fromRGB(v5, 222, num2)
v5 = 1
num2 = 1
imageLabel.Size = UDim2.new(v5, 0, num2, 0)
imageLabel.SizeConstraint = Enum.SizeConstraint.RelativeYY
imageLabel.Visible = false
v5 = 1
uICorner.CornerRadius = UDim.new(v5, 0)
uICorner.Parent = imageLabel
uIPadding.Parent = frame
v5 = 0.300000012
uIPadding.PaddingBottom = UDim.new(v5, -5)
v5 = 0.0199999996
uIPadding.PaddingLeft = UDim.new(v5, 0)
v5 = 0.0500000007
uIPadding.PaddingRight = UDim.new(v5, -15)
v5 = 0.300000012
uIPadding.PaddingTop = UDim.new(v5, -5)
frame2.Name = "Bar"
frame2.Parent = frame
v5 = 0
frame2.AnchorPoint = Vector2.new(v5, 0.5)
v5 = 56
num2 = 39
frame2.BackgroundColor3 = Color3.fromRGB(v5, 46, num2)
frame2.BackgroundTransparency = 0.7
v5 = -7.72600269
num2 = 0.499999672
frame2.Position = UDim2.new(v5, 0, num2, 0)
v5 = 6.60599804
num2 = 0.600000083
frame2.Size = UDim2.new(v5, 0, num2, 0)
frame2.ZIndex = 0
v5 = 0.25
uICorner2.CornerRadius = UDim.new(v5, 0)
uICorner2.Parent = frame2
v24.Parent = frame2
v5 = 0
v24.PaddingBottom = UDim.new(v5, 4)
v5 = 0
v24.PaddingLeft = UDim.new(v5, 4)
v5 = 0
v24.PaddingRight = UDim.new(v5, 4)
v5 = 0
v24.PaddingTop = UDim.new(v5, 4)
str18.Name = "Fill"
str18.Parent = frame2
v5 = 0
str18.AnchorPoint = Vector2.new(v5, 0.5)
v5 = 213
num2 = 158
str18.BackgroundColor3 = Color3.fromRGB(v5, 185, num2)
v5 = 0
num2 = 0.5
str18.Position = UDim2.new(v5, 0, num2, 0)
v5 = 1
num2 = 1
str18.Size = UDim2.new(v5, 0, num2, 0)
str18.ZIndex = 2
v5 = 0.25
uICorner3.CornerRadius = UDim.new(v5, 0)
uICorner3.Parent = str18
v5 = "ScreenGui"
local parent2 = Instance.new(v5)
v5 = Instance
v5 = v5.new
v5 = v5("ImageLabel")
parent2.IgnoreGuiInset = true
parent2.Name = "erm"
parent2.Parent = playerGui
parent2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
v5.Parent = parent2
num2 = 255
character = 255
v5.BackgroundColor3 = Color3.fromRGB(num2, 255, character)
v5.BackgroundTransparency = 1
num2 = 1
character = 0.998717964
num3 = 0
v5.Size = UDim2.new(num2, 0, character, num3)
v5.Image = "rbxassetid://190596490"
num2 = 0
character = 0
v5.ImageColor3 = Color3.fromRGB(num2, 0, character)
v5.ImageTransparency = 1
local v29 = game
num2 = v29
local service = v29.GetService(num2, "Players")
num2 = game
local v31 = num2
num2 = num2.GetService
character = "UserInputService"
num2 = num2(v31, character)
local localPlayer2 = service.LocalPlayer
character = localPlayer2.Character
if not character then
    character = localPlayer2.CharacterAdded
    num3 = character
    character = character.Wait
    character = character(num3)
end
v6 = character
num3 = character.WaitForChild
str19 = "Humanoid"
num3 = num3(v6, str19)
v6 = 100
str19 = 100
num4 = 7
flag = false
flag2 = false
v7 = nil
hookmetamethod2 = hookmetamethod
connection = game
str20 = "__newindex"
local v33, v35, v39, v44, v46
v33, v35, str21, num5, num6, num7, str22, spawn2, flag3, flag4, v39, v44, v46 = newcclosure(function(arg, arg2, arg3)
    if arg2 == "WalkSpeed" then
        local chase = str17.MainGame.chase
        do
            local skipped = false
            if chase then
                local crouching = str17.MainGame.crouching
                do
                    local skipped2 = false
                    if crouching then
                        local num8 = 15
                        if num8 then
                            skipped2 = true
                            if not skipped2 then
                                arg3 = num8 or arg3
                            end
                        end
                    end
                    if not skipped2 then
                        arg3 = 27
                    end
                end
            elseif str17.MainGame.crouching then
                local isSprinting2 = isSprinting
                do
                    local skipped2 = false
                    if isSprinting2 then
                        local num8 = 12
                        if num8 then
                            skipped2 = true
                            if not skipped2 then
                                arg3 = num8 or arg3
                            end
                        end
                    end
                    if not skipped2 then
                        arg3 = 10
                    end
                end
            else
                if isSprinting then
                    local num8 = 20
                    if num8 then
                        skipped = true
                        if not skipped then
                            arg3 = num8 or arg3
                        end
                    end
                end
                if not skipped then
                    arg3 = 13
                end
            end
        end
        if num2.TouchEnabled then
            if flag2 then
                if str17.MainGame.chase then
                    arg3 = 27
                else
                    arg3 = 21
                end
            end
        end
    end
    return v7(arg, arg2, arg3)
end)
hookmetamethod2 = hookmetamethod2(connection, str20, v33, v35, str21, num5, num6, num7, str22, spawn2, flag3, flag4, v39, v44, v46)
v7 = hookmetamethod2
hookmetamethod2 = math
hookmetamethod2 = hookmetamethod2.max
connection = num4 - 1
str20 = 1
hookmetamethod2 = hookmetamethod2(connection, str20)
num4 = hookmetamethod2
hookmetamethod2 = game
hookmetamethod2 = hookmetamethod2.TweenService
connection = hookmetamethod2
hookmetamethod2 = hookmetamethod2.Create
str20 = v5
hookmetamethod2 = hookmetamethod2(connection, str20, TweenInfo.new(12), {ImageTransparency = 0})
connection = num2.TouchEnabled
if connection then
    connection = Instance
    connection = connection.new
    str20 = "ScreenGui"
    connection = connection(str20, game.Players.LocalPlayer.PlayerGui)
    str20 = connection
    str20.Name = "StaminaGui"
    str21 = "PlayerGui"
    str20.Parent = game.Players.LocalPlayer:WaitForChild(str21)
    str20.Enabled = true
    str20.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    str21 = str20
    local textButton = Instance.new("TextButton", str21)
    textButton.Name = "SprintButton"
    textButton.BackgroundTransparency = 0.5
    str21 = 0
    num5 = 0
    num6 = 0
    textButton.BackgroundColor3 = Color3.new(str21, num5, num6)
    str21 = 1
    num5 = -200
    num6 = 1
    num7 = -250
    textButton.Position = UDim2.new(str21, num5, num6, num7)
    str21 = 0
    num5 = 65
    num6 = 0
    num7 = 65
    textButton.Size = UDim2.new(str21, num5, num6, num7)
    textButton.Text = "Sprint"
    str21 = 1
    num5 = 1
    num6 = 1
    textButton.TextColor3 = Color3.new(str21, num5, num6)
    str21 = "rbxasset://fonts/families/Oswald.json"
    num5 = Enum
    num5 = num5.FontWeight
    num5 = num5.Light
    textButton.FontFace = Font.new(str21, num5)
    textButton.TextScaled = true
    str21 = "UICorner"
    num5 = textButton
    local v = Instance.new(str21, num5)
    str21 = UDim
    str21 = str21.new
    num5 = 0
    num6 = 50
    str21 = str21(num5, num6)
    v.CornerRadius = str21
    str21 = Instance
    str21 = str21.new
    num5 = "UIStroke"
    num6 = textButton
    str21 = str21(num5, num6)
    str21.ApplyStrokeMode = 0
    str21.Thickness = 2
    num5 = textButton.MouseButton1Click
    num6 = num5
    num5 = num5.Connect
    function num7()
        if not flag then
            if not str17.MainGame.crouching then
                if not character:GetAttribute("Hiding") then
                    if isSprinting == true then
                        isSprinting = false
                        hookmetamethod2:Pause()
                        isSprinting = false
                        num3:SetAttribute("SpeedBoost", 0)
                        game.TweenService:Create(v5, TweenInfo.new(1), {ImageTransparency = 1}):Play()
                    else
                        isSprinting = true
                        num3:SetAttribute("SpeedBoost", 4)
                        hookmetamethod2:Play()
                        while true do
                            if not num2.TouchEnabled then
                                break
                            end
                            if not (0 < v6) then
                                break
                            end
                            if not isSprinting then
                                break
                            end
                            v6 = math.max(v6 - 1, 0)
                            num3.WalkSpeed = 21
                            str18.Size = UDim2.new(1 / str19 * v6, 1, 1, 0)
                            task.wait(num4 / 100)
                        end
                        if v6 == 0 then
                            isSprinting = false
                            num3:SetAttribute("SpeedBoost", 0)
                            num("You're exhausted.")
                            local sound = Instance.new("Sound", workspace)
                            sound.SoundId = "rbxassetid://8258601891"
                            sound.Volume = 0.8
                            sound.PlayOnRemove = true
                            sound:Destroy()
                            flag = true
                            game.TweenService:Create(v5, TweenInfo.new(0.3), {ImageTransparency = 0}):Play()
                            wait(0.3)
                            game.TweenService:Create(v5, TweenInfo.new(10), {ImageTransparency = 1}):Play()
                            for i = 1, str19, 1 do
                                v6 = i
                                str18.Size = UDim2.new(1 / str19 * i, 1, 1, 0)
                                num3.WalkSpeed = 12
                                task.wait(num4 / 80)
                            end
                            flag = false
                        else
                            flag = false
                            Spawn(function()
                                flag = false
                            end)
                            num3:SetAttribute("SpeedBoost", 0)
                            game.TweenService:Create(v5, TweenInfo.new(1), {ImageTransparency = 1}):Play()
                            while true do
                                if isSprinting then
                                    break
                                end
                                isSprinting = false
                                num3.WalkSpeed = 12
                                v6 = math.min(v6 + 1, str19)
                                str18.Size = UDim2.new(1 / str19 * v6, 1, 1, 0)
                                task.wait(num4 / 100)
                            end
                        end
                    end
                end
            end
        end
    end
    num5(num6, num7)
end
connection = num2.InputBegan
str20 = connection
connection = connection.Connect
connection(str20, function(arg, arg2)
    if not arg2 then
        if arg.KeyCode == Enum.KeyCode.Q then
            if not flag then
                if not str17.MainGame.crouching then
                    isSprinting = true
                    num3:SetAttribute("SpeedBoost", 4)
                    hookmetamethod2:Play()
                    while true do
                        if not num2:IsKeyDown(Enum.KeyCode.Q) then
                            break
                        end
                        if not (0 < v6) then
                            break
                        end
                        v6 = math.max(v6 - 1, 0)
                        num3.WalkSpeed = 21
                        str18.Size = UDim2.new(1 / str19 * v6, 1, 1, 0)
                        task.wait(num4 / 100)
                    end
                    hookmetamethod2:Pause()
                    isSprinting = false
                    num3:SetAttribute("SpeedBoost", 0)
                    game.TweenService:Create(v5, TweenInfo.new(1), {ImageTransparency = 1}):Play()
                    num3.WalkSpeed = 12
                    if v6 == 0 then
                        num3:SetAttribute("SpeedBoost", 0)
                        num("You're exhausted.")
                        local sound = Instance.new("Sound", workspace)
                        sound.SoundId = "rbxassetid://8258601891"
                        sound.Volume = 0.8
                        sound.PlayOnRemove = true
                        sound:Destroy()
                        flag = true
                        game.TweenService:Create(v5, TweenInfo.new(0.3), {ImageTransparency = 0}):Play()
                        wait(0.3)
                        game.TweenService:Create(v5, TweenInfo.new(10), {ImageTransparency = 1}):Play()
                        for i = 1, str19, 1 do
                            v6 = i
                            str18.Size = UDim2.new(1 / str19 * i, 1, 1, 0)
                            num3.WalkSpeed = 12
                            task.wait(num4 / 50)
                        end
                        flag = false
                    else
                        flag = false
                        Spawn(function()
                            flag = false
                        end)
                        game.TweenService:Create(v5, TweenInfo.new(1), {ImageTransparency = 1}):Play()
                        while true do
                            if num2:IsKeyDown(Enum.KeyCode.Q) then
                                break
                            end
                            v6 = math.min(v6 + 1, str19)
                            str18.Size = UDim2.new(1 / str19 * v6, 1, 1, 0)
                            num3.WalkSpeed = 12
                            task.wait(num4 / 50)
                        end
                    end
                end
            end
        end
    end
end)
str20 = num3
connection = num3.SetAttribute
connection(str20, "SpeedBoost", 0)
num3.WalkSpeed = 12
connection = nil
str20 = false
local childAdded = character.ChildAdded
function str21(instance)
    if instance.Name == "Vitamins" then
        local vitamins = character:FindFirstChild("Vitamins")
        local connection2 = vitamins.Activated:Connect(function()
            if str20 then
                return false
            end
            str20 = true
            character.Humanoid.Health = character.Humanoid.Health + 30
            v6 = 100
            task.delay(10, function()
                str20 = false
            end)
        end)
        connection = connection2
        vitamins.Unequipped:Connect(function()
            connection:Disconnect()
            print("test")
        end)
    end
end
childAdded:Connect(str21)
function DEATHMESSAGE(arg, arg2)
    spawn(function()
        for i = 1, 50, 1 do
            wait()
            game:GetService("ReplicatedStorage").GameStats["Player_" .. game.Players.LocalPlayer.Name].Total.DeathCause.Value = arg2
            firesignal(game:GetService("ReplicatedStorage").RemotesFolder.DeathHint.OnClientEvent, arg, "Blue")
        end
    end)
end
if 1 < game.ReplicatedStorage.GameData.LatestRoom.Value then
    str21 = game
    str21 = str21.Players
    str21 = str21.LocalPlayer
    str21 = str21.Name
    game.ReplicatedStorage.GameStats["Player_" .. str21].Total.DeathCause.Value = "Error"
    local firesignal2 = firesignal
    str21 = {}
    num5 = "You need to execute the script at door 0!"
    num6 = "Remember this!"
    str21[1] = num5
    str21[2] = num6
    num5 = "Blue"
    firesignal2(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, str21, num5)
    str21 = "Humanoid"
    local child = game.Players.LocalPlayer.Character:FindFirstChildWhichIsA(str21)
    str21 = 100
    child:TakeDamage(str21)
    return
end
str21 = "ReplicatedStorage"
local changed = game:GetService(str21).GameData.LatestRoom.Changed
function str21(arg)
    if game:GetService("Workspace").CurrentRooms[arg]:FindFirstChild("PathfindNodes") then
        local pathfindNodesClone = game:GetService("Workspace").CurrentRooms[arg].PathfindNodes:Clone()
        L = pathfindNodesClone
        L.Parent = game:GetService("Workspace").CurrentRooms[arg]
        local pathfindNodesClone2 = game:GetService("Workspace").CurrentRooms[arg].PathfindNodes:Clone()
        L = pathfindNodesClone2
        L.Parent = game:GetService("Workspace").CurrentRooms[arg]
        L.Name = "Nodes"
    end
end
changed:Connect(str21)
-- AchievementHolder fix: current DOORS UI stores the holder under GlobalUI, not MainUI.
function str21()
    task.spawn(function()
        local players = game:GetService("Players")
        local player = players.LocalPlayer
        local playerGui = player and player:WaitForChild("PlayerGui")
        if not playerGui then
            warn("[Hardcore] AchievementHolder fix skipped: PlayerGui is missing")
            return
        end

        local globalUI = playerGui:WaitForChild("GlobalUI", 15)
        local holder = globalUI and globalUI:WaitForChild("AchievementsHolder", 15)
        if not holder then
            warn("[Hardcore] AchievementHolder fix skipped: GlobalUI.AchievementsHolder was not found")
            return
        end

        holder.ChildAdded:Connect(function(child)
            if child.Name ~= "LiveAchievement" then
                return
            end

            local env = getgenv and getgenv() or _G
            local badgeId = tonumber(env.BadgeId or BadgeId)
            if not badgeId then
                return
            end

            local success, result = pcall(function()
                return game:GetService("BadgeService"):GetBadgeInfoAsync(badgeId).IconImageId
            end)
            if success and result then
                local frame = child:FindFirstChild("Frame")
                local imageLabel = frame and frame:FindFirstChild("ImageLabel")
                if imageLabel and imageLabel:IsA("ImageLabel") then
                    imageLabel.Image = "rbxassetid://" .. tostring(result)
                end
            elseif not success then
                warn("[Hardcore] Could not load achievement badge icon: " .. tostring(result))
            end
        end)
    end)
end
delay(0, str21)
str21 = workspace
local boolValue = Instance.new("BoolValue", str21)
boolValue.Name = "hardcoreInit"

-- Room-based Hardcore timing from the leaked snippet.
-- LatestRoom is the replicated door counter equivalent of DoorNumber.
-- Each executor observes the same room changes and advances its own local timer.
local DoorNumber = game:GetService("ReplicatedStorage"):WaitForChild("GameData"):WaitForChild("LatestRoom")
local NTDuration = 300
local NTPaused = true
local NTLastRoom = DoorNumber.Value

DoorNumber:GetPropertyChangedSignal("Value"):Connect(function()
    local currentRoom = DoorNumber.Value
    if currentRoom ~= NTLastRoom then
        local roomsPassed = math.max(1, currentRoom - NTLastRoom)
        NTDuration = math.max(0, NTDuration - (30 * roomsPassed))
        NTLastRoom = currentRoom
    end
end)

-- Expose read-only-by-convention state for other parts of this script.
-- This remains per-executor; the replicated LatestRoom change is the shared signal.
local function GetHardcoreRoomTimer()
    return NTDuration, NTPaused, DoorNumber.Value
end
local v36 = nil
str21 = game
num5 = str21
str21 = str21.GetService
num6 = "ReplicatedStorage"
str21 = str21(num5, num6)
str21 = str21.GameData
str21 = str21.LatestRoom
num5 = str21
str21 = str21.GetPropertyChangedSignal
num6 = "Value"
str21 = str21(num5, num6)
num5 = str21
str21 = str21.Wait
str21 = str21(num5)
local v37 = str21
str21 = delay
num5 = 0
function num6()
    local tbl = {
        "Have fun! (you wont)",
        "Good luck!",
        "Extra help by realCat#3509",
        "Do Not.",
        "Fuck L_0 All my homies hate L_0",
        "Holy ####... Lois",
        "who tf is joe????",
    }
    num("Hardcore Initiated")
    task.wait(2)
    num("Made by noonie#0001 (Scripter) and Ping#1841 (Music composer and Modeler)")
    task.wait(4)
    num("Fixed version by dripocapy, (Unofficial)")
    wait(2)
    num(tbl[math.random(1, #tbl)])
end
str21(num5, num6)
str21 = delay
num5 = 0
function num6()
    local tbl = {
        Functions = loadstring(game:HttpGet("https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua"))(),
    }
    workspace.DescendantAdded:Connect(function(descendant)
        if descendant.Parent ~= nil and descendant ~= nil then
            if descendant:IsA("Sound") then
                if descendant.Name == "SeekMusic" then
                    if descendant.Parent.Name == "SeekMovingNewClone" then
                        descendant.Volume = 2.2
                        descendant.SoundId = str13
                    end
                end
                if descendant.Parent.Name == "FigureSetup" then
                    if descendant.Name == "Ambience" then
                        descendant.SoundId = str14
                    end
                    if descendant.Name == "AmbienceEnd" then
                        descendant.SoundId = str15
                    end
                    if descendant.Name == "AmbienceStart" then
                        descendant.SoundId = str16
                    end
                end
            end
        end
    end)
end
str21(num5, num6)
str21 = game
str21 = str21.ReplicatedStorage
str21 = str21.GameData
str21 = str21.LatestRoom
str21 = str21.Changed
num5 = str21
str21 = str21.Connect
function num6()
    local wait2, character2, instance, instance7
    wait2 = wait
    character2 = 3.5
    wait2(character2)
    wait2 = workspace
    character2 = wait2
    wait2 = wait2.FindFirstChild
    instance = "SeekMovingNewClone"
    wait2 = wait2(character2, instance)
    if not wait2 then
        return
    end
    wait2 = workspace
    character2 = wait2
    wait2 = wait2.FindFirstChild
    instance = "SeekMovingNewClone"
    wait2 = wait2(character2, instance)
    instance = wait2
    character2 = wait2.FindFirstChild
    instance7 = "SeekRig"
    character2 = character2(instance, instance7)
    instance = game
    instance7 = instance
    instance = instance.GetObjects
    instance = instance(instance7, "rbxassetid://11664451634")
    instance = instance[1]
    instance.Name = "seek2"
    instance7 = pairs
    local v, v11
    instance7, v, v11 = instance7(instance.Figure:GetChildren())
    for _, sound in instance7, v, v11 do
        if sound:IsA("Sound") then
            sound:Stop()
        end
    end
    instance7 = character2.Head
    instance7 = instance7.Eye
    local v8 = instance7
    instance7 = instance7.Destroy
    instance7(v8)
    instance7 = character2.Head
    instance7 = instance7.Black
    local v9 = instance7
    instance7 = instance7.Destroy
    instance7(v9)
    instance7 = workspace
    instance.Parent = instance7
    local v10 = instance
    instance7 = instance.FindFirstChild
    instance7 = instance7(v10, "SeekRig")
    local root = instance7:FindFirstChild("Root")
    root.Anchored = true
    spawn(function()
        while true do
            if not game["Run Service"].Heartbeat:Wait() then
                break
            end
            if not wait2 then
                break
            end
            if character2:FindFirstChild("Root") then
                local root2 = instance7:FindFirstChild("Root")
                root2.CFrame = character2:FindFirstChild("Root").CFrame
            end
            for _, child in pairs(wait2.Figure:GetChildren()) do
                wait2.Figure.Footsteps:Stop()
                wait2.Figure.FootstepsFar:Stop()
            end
            for _, basePart in pairs(character2:GetChildren()) do
                if basePart:IsA("BasePart") then
                    basePart.Transparency = 1
                end
            end
        end
    end)
    local module = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
    local chase
    repeat
        task.wait()
        chase = module.chase
    until chase
    spawn(function()
        wait(7)
        local figure = instance.Figure
        figure.FootstepsFar:Play()
        figure.Footsteps:Play()
        figure.Splashing:Play()
        figure["Splashing Far"]:Play()
    end)
    local track = instance7.AnimationController:LoadAnimation(instance7.AnimRaise)
    track:Play()
    track.Stopped:Wait()
    instance7.AnimationController:LoadAnimation(instance7.AnimRun):Play()
end
str21(num5, num6)
str21 = 1
num5 = {}
num6 = {}
num7 = "rbxassetid://11881132074"
str22 = "Despair"
num6[1] = num7
num6[2] = str22
num5[1] = num6
num6 = {}
num7 = "rbxassetid://11881132745"
str22 = "Odd feline Specimen"
num6[1] = num7
num6[2] = str22
num5[2] = num6
num6 = {}
num7 = "rbxassetid://11881654771"
str22 = "A tryhard..."
num6[1] = num7
num6[2] = str22
num5[3] = num6
num6 = {}
num7 = "rbxassetid://7084794697"
str22 = "him."
num6[1] = num7
num6[2] = str22
num5[4] = num6
num6 = game
num7 = num6
num6 = num6.GetService
str22 = "ReplicatedStorage"
num6 = num6(num7, str22)
num6 = num6.GameData
num6 = num6.LatestRoom
num6 = num6.Changed
num7 = num6
num6 = num6.Connect
function str22()
    local name
    name = "ReplicatedStorage"
    local instance7 = workspace.CurrentRooms[game:GetService(name).GameData.LatestRoom.Value]
    name = "Assets"
    if instance7:FindFirstChild(name) then
        local list = {}
        name = instance7.FindFirstChild
        name = name(instance7, "Assets")
        local v8 = name
        name = name.GetChildren
        local v9
        name, v9 = name(v8)
        for _, instance in next, name, v9 do
            if instance.Name:find("Painting") then
                table.insert(list, instance)
            end
        end
        if 0 < #list then
            local v = nil
            name = #list
            name = list[name]
            local instance
            if name then
                name = str21
                name = name + 1
                str21 = name
                name = #list
                instance = list[name]
            else
                instance = list[1]
            end
            if instance then
                name = instance.FindFirstChild
                name = name(instance, "Canvas")
                if name then
                    name = num5
                    name = name[math.random(1, #num5)]
                    if instance:FindFirstChild("InteractPrompt") then
                        local interactPromptClone = instance:FindFirstChild("InteractPrompt"):Clone()
                        interactPromptClone.Name = "fakeInteract"
                        interactPromptClone.Parent = instance
                        instance:FindFirstChild("InteractPrompt"):Destroy()
                        local connection2 = interactPromptClone.Triggered:Connect(function()
                            num(string.gsub('This painting is titled "NAMEOFTHING"', "NAMEOFTHING", name[2]))
                        end)
                    end
                    local imageLabel2 = instance:FindFirstChild("Canvas"):FindFirstChildOfClass("SurfaceGui"):FindFirstChildOfClass("ImageLabel")
                    imageLabel2.Image = name[1]
                end
            end
        end
    end
end
num6(num7, str22)
num6 = spawn
function num7()
    local getgenv2
    getgenv2 = getgenv
    getgenv2 = getgenv2()
    getgenv2.death = false
    function getgenv2()
        local track, str23, flag5, num8
        while true do
            wait(385)
            track = "SeekMovingNewClone"
            local child = workspace:FindFirstChild(track)
            do
                local skipped = false
                if not child then
                    track = "50"
                    if not workspace.CurrentRooms:FindFirstChild(track) then
                        skipped = true
                    end
                end
                if not skipped then
                    getgenv2()
                    return
                end
            end
            local library = loadFixedSpawner()
            local createEntity = library.createEntity
            track = {}
            track.Model = "12262883448"
            track.Speed = 25
            track.DelayTime = 0
            track.HeightOffset = 0
            track.CanKill = true
            track.BreakLights = true
            str23 = {}
            flag5 = true
            num8 = 80
            str23[1] = flag5
            str23[2] = num8
            track.FlickerLights = str23
            str23 = {}
            str23.Min = 1
            str23.Max = 1
            str23.WaitTime = 0.1
            track.Cycles = str23
            str23 = {}
            flag5 = false
            num8 = {}
            num8[1] = 5
            num8[2] = 15
            num8[3] = 0.1
            num8[4] = 1
            str23[1] = flag5
            str23[2] = num8
            str23[3] = 10
            track.CamShake = str23
            str23 = {}
            flag5 = true
            num8 = {}
            num8.Image1 = "rbxassetid://11394027278"
            num8.Image2 = "rbxassetid://11395249153"
            num8.Shake = true
            num8.Sound1 = {10483790459, {Volume = 0.5}}
            num8.Sound2 = {10483837590, {Volume = 0.5}}
            num8.Flashing = {true, Color3.fromRGB(48, 25, 52)}
            num8.Tease = {Min = 1, Max = 1, false}
            str23[1] = flag5
            str23[2] = num8
            track.Jumpscare = str23
            str23 = {}
            flag5 = "You died to whom you call The Deer God"
            num8 = "Closets Wont work! So try running"
            str23[1] = flag5
            str23[2] = num8
            str23[3] = "Its form is incomprehensible to a human upclose..."
            str23[4] = "..-so avoid Eye Contact"
            track.CustomDialog = str23
            local v10 = createEntity(track)
            track = str7
            str23 = track
            track = track.Clone
            track = track(str23)
            str23 = workspace
            track.Parent = str23
            track.Volume = 0
            str23 = require
            flag5 = game
            flag5 = flag5.ReplicatedStorage
            flag5 = flag5.CameraShaker
            str23 = str23(flag5)
            flag5 = workspace
            flag5 = flag5.CurrentCamera
            num8 = str23.new
            num8 = num8(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
            num8:Start()
            v10.Debug.OnEntitySpawned = function(arg)
                track:Play()
                game.TweenService:Create(track, TweenInfo.new(5), {Volume = 0.7}):Play()
                num8:ShakeSustain(str23.Presets.Earthquake)
            end
            v10.Debug.OnEntityDespawned = function(arg)
                num8:StopSustained(5)
                game.TweenService:Create(track, TweenInfo.new(10), {Volume = 0, Pitch = 0}):Play()
                if getgenv().death == false then
                    local env = getgenv()
                    env.Title = "Last Chance To Look Away"
                    local env2 = getgenv()
                    env2.Description = "Why are you running?"
                    local env3 = getgenv()
                    env3.Reason = "Survive the rare Entity called Dear God"
                    local env4 = getgenv()
                    env4.BadgeId = 2129311966
                    local env5 = getgenv()
                    env5.Category = 10
                    FireHardcoreAchievement()
                end
            end
            v10.Debug.OnEntityStartMoving = function(arg) end
            v10.Debug.OnEntityFinishedRebound = function(arg) end
            v10.Debug.OnDeath = function()
                local env = getgenv()
                env.death = true
            end
            library.runEntity(v10)
        end
    end
    getgenv2()
end
num6(num7)
function num6()
    task.spawn(function()
        local library = loadFixedSpawner()
        v8 = library.createEntity
        v9 = {}
        v9.Model = "12263106166"
        v9.Speed = 350
        v9.DelayTime = 3
        v9.HeightOffset = 0.5
        v9.CanKill = false
        str23 = {}
        str23[1] = false
        str23[2] = 4
        v9.FlickerLights = str23
        str23 = {}
        str23.Min = 4
        str23.Max = 4
        str23.WaitTime = 0.05
        v9.Cycles = str23
        str23 = {}
        local tbl = {30, 30, 0.1, 1}
        str23[1] = true
        str23[2] = tbl
        str23[3] = 50
        v9.CamShake = str23
        str23 = {}
        local tbl2 = {
            Image1 = "rbxassetid://11394048190",
            Image2 = "rbxassetid://11395251069",
            Shake = true,
            Sound1 = {10483790459, {Volume = 0.5}},
            Sound2 = {10483837590, {Volume = 0.5}},
            Flashing = {true, Color3.fromRGB(255, 0, 0)},
            Tease = {Min = 1, Max = 3, true},
        }
        str23[1] = false
        str23[2] = tbl2
        v9.Jumpscare = str23
        str23 = {}
        str23[1] = "You died to an enitity designated as A-60"
        str23[2] = "It can Appear at any moment, a loud scream will anounce its presence"
        str23[3] = "When you hear it spawn you must stay out of its reach as soon as possible"
        str23[4] = "It knows exactly where you are so hiding in different places will not work.."
        v9.CustomDialog = str23
        v8 = v8(v9)
        v9 = true
        str23 = v8.Debug
        str23.OnEntitySpawned = function()
            local print2, cframe, v, str24
            print2 = print
            cframe = "hi"
            print2(cframe)
            function print2()
                local print3, str25
                print3 = print
                str25 = "killering"
                print3(str25)
                print3 = Instance
                print3 = print3.new
                str25 = "ScreenGui"
                print3 = print3(str25)
                str25 = Instance
                str25 = str25.new
                str25 = str25("ImageLabel")
                local imageLabel2 = Instance.new("ImageLabel")
                print3.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
                print3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                str25.Name = "JumpscareEnd"
                str25.Parent = print3
                str25.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                str25.BackgroundTransparency = 1
                str25.Position = UDim2.new(0.468161434, 0, 0.455128193, 0)
                str25.Size = UDim2.new(0.0636771321, 0, 0.0884615406, 0)
                str25.Image = "rbxassetid://0"
                str25.ImageColor3 = Color3.fromRGB(255, 0, 4)
                imageLabel2.Name = "Full"
                imageLabel2.Parent = print3
                imageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                imageLabel2.BackgroundTransparency = 1
                imageLabel2.Position = UDim2.new(-0.0609865487, 0, -0.224358946, 0)
                imageLabel2.Size = UDim2.new(1.12197304, 0, 1.44743586, 0)
                imageLabel2.Image = "http://www.roblox.com/asset/?id=11151804223"
                imageLabel2.ImageTransparency = 1
                local v55 = coroutine.wrap(function()
                    local name, str26, v10, str27, v11
                    local localScript = Instance.new("LocalScript", print3)
                    local parent = localScript.Parent
                    local character2 = game.Players.LocalPlayer.Character
                    local humanoid = character2:FindFirstChildOfClass("Humanoid")
                    name = "HumanoidRootPart"
                    local child = character2:FindFirstChild(name)
                    local instance = workspace
                    name = instance
                    local firstChild = instance.FindFirstChild(name, "A-60")
                    name = workspace
                    name = name.CurrentCamera
                    local module = require(game.ReplicatedStorage.CameraShaker)
                    str26 = "ReplicatedStorage"
                    local service2 = game:GetService(str26)
                    local new = module.new
                    str26 = Enum
                    str26 = str26.RenderPriority
                    str26 = str26.Camera
                    str26 = str26.Value
                    v10 = function(arg)
                    local camera = workspace.CurrentCamera
                    if camera and camera.Parent and typeof(arg) == "CFrame" then
                        pcall(function() camera.CFrame = camera.CFrame * arg end)
                    end
                end
                    local v57 = new(str26, v10)
                    v10 = v57
                    str26 = v57.Start
                    str26(v10)
                    str26 = true
                    v10 = firstChild.FindFirstChild
                    str27 = "RushNew"
                    v10 = v10(firstChild, str27)
                    local v58 = v10
                    v10 = v10.Clone
                    v10 = v10(v58)
                    v10.Parent = name
                    str27 = function(arg)
                        spawn(function()
                            while true do
                                if not game["Run Service"].Heartbeat:Wait() then
                                    break
                                end
                                local imageids = arg.IMAGEIDS:GetChildren()
                                arg.Main.Face.Texture = imageids[math.random(1, #imageids)].Image
                                wait(Random.new():NextNumber(0, 0.02))
                            end
                        end)
                    end
                    v11 = v10
                    str27(v11)
                    v10.Name = "A-60_SCARE"
                    str27 = pairs
                    local v59 = v10
                    v11 = v10.GetDescendants
                    local v60, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71
                    v11, v60, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71 = v11(v59)
                    local v61
                    str27, v11, v61 = str27(v11, v60, v62, v63, v64, v65, v66, v67, v68, v69, v70, v71)
                    for _, sound in str27, v11, v61 do
                        if sound:IsA("Sound") then
                            sound:Destroy()
                        end
                    end
                    str27 = Vector3
                    str27 = str27.new
                    v11 = 0
                    str27 = str27(v11, -1.2, -5)
                    v11 = 0.8
                    local clone = instance3:Clone()
                    clone.Parent = workspace
                    clone.Volume = 6
                    clone:Play()
                    v57:ShakeOnce(25, 25, 0, 4, 90, 60)
                    local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)
                    local tween = game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(0.5), {
                        Brightness = 0.2,
                        Contrast = 0.2,
                        Saturation = -0.2,
                        TintColor = Color3.fromRGB(255, 0, 4),
                    })
                    tween:Play()
                    spawn(function()
                        while true do
                            if not str26 then
                                break
                            end
                            game["Run Service"].RenderStepped:Wait()
                            v10.CFrame = v10.CFrame:Lerp(name.CFrame * CFrame.new(str27), v11)
                        end
                        game.TweenService:Create(v10, TweenInfo.new(1), {
                            CFrame = name.CFrame * CFrame.new(Vector3.new(0, -1.2, 45)),
                        }):Play()
                    end)
                    wait(0.5)
                    str26 = false
                    parent.JumpscareEnd.Image = v10:FindFirstChild("Main"):FindFirstChild("Face").Texture
                    local tween2 = game.TweenService:Create(parent.JumpscareEnd, TweenInfo.new(0.5), {
                        Size = parent.Full.Size,
                        Position = parent.Full.Position,
                        Rotation = math.random(-20, 20),
                    })
                    tween2:Play()
                    local tween3 = game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(10), {
                        Brightness = 0,
                        Contrast = 0,
                        Saturation = 0,
                        TintColor = Color3.fromRGB(255, 255, 255),
                    })
                    tween3:Play()
                    character2:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
                    DEATHMESSAGE({
                        "You died to an enitity designated as A-60",
                        "It can Apear at any moment, a loud scream will anounce its presence",
                        "When you hear it spawn you must stay out of its reach as soon as possible",
                        "It knows exactly where you are so hiding in different places will not work..",
                    }, "A-60")
                    wait(0.5)
                    game.TweenService:Create(parent.JumpscareEnd, TweenInfo.new(0.5), {ImageTransparency = 1}):Play()
                    game.Debris:AddItem(v10, 1)
                end)
                v55()
                local v56 = coroutine.wrap(function()
                    local script2 = Instance.new("Script", str25)
                    while true do
                        wait()
                    end
                end)
                v56()
            end
            cframe = workspace
            v = cframe
            cframe = cframe.FindFirstChild
            str24 = "A-60"
            cframe = cframe(v, str24)
            v = cframe
            cframe = cframe.FindFirstChild
            str24 = "RushNew"
            cframe = cframe(v, str24)
            v = print
            str24 = cframe.Name
            v(str24)
            v = false
            function str24(character2, arg)
                if v == true then
                    return
                end
                local v10, v11 = workspace:FindPartOnRay(Ray.new(cframe.Position, (character2.HumanoidRootPart.Position - cframe.Position).unit * arg), cframe)
                do
                    local skipped = false
                    if v10 then
                        if not v10:IsDescendantOf(character2) then
                            skipped = true
                        end
                        if not skipped then
                            print("DIE")
                            v = true
                            if workspace:FindFirstChild("SeekMovingNewClone") then
                                return
                            end
                            for _, sound in pairs(cframe:GetDescendants()) do
                                if sound:IsA("Sound") then
                                    sound:Destroy()
                                end
                            end
                            spawn(function()
                                print2()
                            end)
                            return true
                        end
                    end
                    if not skipped then
                        local flag5 = false
                        return flag5
                    end
                end
            end
            spawn(function()
                while true do
                    if v8 == nil then
                        break
                    end
                    wait(0.5)
                    local localPlayer3 = game.Players.LocalPlayer
                    if localPlayer3.Character ~= nil then
                        if not localPlayer3.Character:GetAttribute("Hiding") then
                            if str24(localPlayer3.Character, 50) == true then
                                print("cansee")
                            end
                        end
                    end
                end
            end)
            spawn(function()
                local rushNew = workspace:FindFirstChild("A-60"):FindFirstChild("RushNew")
                rushNew.Static:Play()
                rushNew.Static.Pitch = 1.6
                while true do
                    if not game["Run Service"].Heartbeat:Wait() then
                        break
                    end
                    if not v9 then
                        break
                    end
                    local imageids = rushNew.IMAGEIDS:GetChildren()
                    rushNew.Main.Face.Texture = imageids[math.random(1, #imageids)].Image
                    wait(Random.new():NextNumber(0, 0.07))
                end
            end)
        end
        str23 = nil
        v8.Debug.OnEntityDespawned = function(arg)
            local flag5, v10
            flag5 = false
            v9 = flag5
            flag5 = Instance
            flag5 = flag5.new
            flag5 = flag5("Sound")
            flag5.Volume = 1
            flag5.Pitch = 0.1
            flag5.SoundId = "rbxassetid://7757472223"
            flag5.Parent = workspace
            flag5.Volume = 10
            flag5:Play()
            str23 = flag5
            v10 = flag5
            game.Debris:AddItem(v10, 25)
            spawn(function()
                while true do
                    if not flag5.Playing then
                        break
                    end
                    wait(0.5)
                    if game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid").Health == 0 then
                        flag5:Destroy()
                    end
                end
            end)
            v10 = game
            v10 = v10.Lighting
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", v10)
            local debris2 = game.Debris
            v10 = debris2
            debris2.AddItem(v10, colorCorrectionEffect, 24)
            colorCorrectionEffect.Name = "Despawn"
            v10 = 255
            colorCorrectionEffect.TintColor = Color3.fromRGB(v10, 0, 4)
            colorCorrectionEffect.Saturation = -0.7
            colorCorrectionEffect.Contrast = 0.2
            local tweenService = game.TweenService
            v10 = tweenService
            local track = tweenService.Create(v10, colorCorrectionEffect, TweenInfo.new(15), {
                TintColor = Color3.fromRGB(255, 255, 255),
                Saturation = 0,
                Contrast = 0,
            })
            v10 = track
            track.Play(v10)
            local debris3 = game.Debris
            v10 = debris3
            debris3.AddItem(v10, colorCorrectionEffect, 40)
            local tweenService2 = game.TweenService
            v10 = tweenService2
            local track2 = tweenService2.Create(v10, flag5, TweenInfo.new(23), {Volume = 0})
            v10 = track2
            track2.Play(v10)
            v10 = game
            v10 = v10.ReplicatedStorage
            v10 = v10.CameraShaker
            local module = require(v10)
            v10 = workspace
            v10 = v10.CurrentCamera
            local v11 = module.new(Enum.RenderPriority.Camera.Value, function(arg2)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg2) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg2 end)
                end
            end)
            v11:Start()
            v11:ShakeOnce(5, 45, 0.1, 20, 2, 20)
            if getgenv().death == true then
                local env = getgenv()
                env.Title = "A nostalgic fright..."
                local env2 = getgenv()
                env2.Description = "Might Come back..."
                local env3 = getgenv()
                env3.Reason = "Encounter and survive the rare Entity called A-60"
                local env4 = getgenv()
                env4.BadgeId = 2129311962
                local env5 = getgenv()
                env5.Category = 10
                    FireHardcoreAchievement()
            end
        end
        v8.Debug.OnEntityStartMoving = function(arg) end
        library.runEntity(v8)
    end)
end
num7 = spawn
function str22()
    local v8
    function v8()
        local num8, str23, str24
        local env = getgenv()
        env.death = false
        while true do
            num8 = 680
            if not wait(num8) then
                break
            end
            local instance = workspace
            num8 = instance
            local findFirstChild = instance.FindFirstChild
            str23 = "SeekMovingNewClone"
            if findFirstChild(num8, str23) then
                v8()
                return
            end
            local library = loadFixedSpawner()
            num8 = library.createEntity
            str23 = {}
            str23.Model = "12263106166"
            str23.Speed = 350
            str23.DelayTime = 3
            str23.HeightOffset = 0.5
            str23.CanKill = false
            str24 = {}
            str24[1] = false
            str24[2] = 4
            str23.FlickerLights = str24
            str24 = {}
            str24.Min = 4
            str24.Max = 4
            str24.WaitTime = 0.05
            str23.Cycles = str24
            str24 = {}
            local tbl = {30, 30, 0.1, 1}
            str24[1] = true
            str24[2] = tbl
            str24[3] = 50
            str23.CamShake = str24
            str24 = {}
            local tbl2 = {
                Image1 = "rbxassetid://11394048190",
                Image2 = "rbxassetid://11395251069",
                Shake = true,
                Sound1 = {10483790459, {Volume = 0.5}},
                Sound2 = {10483837590, {Volume = 0.5}},
                Flashing = {true, Color3.fromRGB(255, 0, 0)},
                Tease = {Min = 1, Max = 3, true},
            }
            str24[1] = false
            str24[2] = tbl2
            str23.Jumpscare = str24
            str24 = {}
            str24[1] = "You died to an enitity designated as A-60"
            str24[2] = "It can Appear at any moment, a loud scream will anounce its presence"
            str24[3] = "When you hear it spawn you must stay out of its reach as soon as possible"
            str24[4] = "It knows exactly where you are so hiding in different places will not work.."
            str23.CustomDialog = str24
            num8 = num8(str23)
            str23 = true
            str24 = num8.Debug
            str24.OnEntitySpawned = function()
                local print2, cframe, v, str25
                print2 = print
                cframe = "hi"
                print2(cframe)
                function print2()
                    local print3, str26
                    print3 = print
                    str26 = "killering"
                    print3(str26)
                    print3 = Instance
                    print3 = print3.new
                    str26 = "ScreenGui"
                    print3 = print3(str26)
                    str26 = Instance
                    str26 = str26.new
                    str26 = str26("ImageLabel")
                    local imageLabel2 = Instance.new("ImageLabel")
                    print3.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
                    print3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                    str26.Name = "JumpscareEnd"
                    str26.Parent = print3
                    str26.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    str26.BackgroundTransparency = 1
                    str26.Position = UDim2.new(0.468161434, 0, 0.455128193, 0)
                    str26.Size = UDim2.new(0.0636771321, 0, 0.0884615406, 0)
                    str26.Image = "rbxassetid://0"
                    str26.ImageColor3 = Color3.fromRGB(255, 0, 4)
                    imageLabel2.Name = "Full"
                    imageLabel2.Parent = print3
                    imageLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    imageLabel2.BackgroundTransparency = 1
                    imageLabel2.Position = UDim2.new(-0.0609865487, 0, -0.224358946, 0)
                    imageLabel2.Size = UDim2.new(1.12197304, 0, 1.44743586, 0)
                    imageLabel2.Image = "http://www.roblox.com/asset/?id=11151804223"
                    imageLabel2.ImageTransparency = 1
                    local v54 = coroutine.wrap(function()
                        local name, str27, v9, str28, v10
                        local localScript = Instance.new("LocalScript", print3)
                        local parent = localScript.Parent
                        local character2 = game.Players.LocalPlayer.Character
                        local humanoid = character2:FindFirstChildOfClass("Humanoid")
                        name = "HumanoidRootPart"
                        local child = character2:FindFirstChild(name)
                        local instance7 = workspace
                        name = instance7
                        local firstChild = instance7.FindFirstChild(name, "A-60")
                        name = workspace
                        name = name.CurrentCamera
                        local module = require(game.ReplicatedStorage.CameraShaker)
                        str27 = "ReplicatedStorage"
                        local service2 = game:GetService(str27)
                        local new = module.new
                        str27 = Enum
                        str27 = str27.RenderPriority
                        str27 = str27.Camera
                        str27 = str27.Value
                        v9 = function(arg)
                    local camera = workspace.CurrentCamera
                    if camera and camera.Parent and typeof(arg) == "CFrame" then
                        pcall(function() camera.CFrame = camera.CFrame * arg end)
                    end
                end
                        local v56 = new(str27, v9)
                        v9 = v56
                        str27 = v56.Start
                        str27(v9)
                        str27 = true
                        v9 = firstChild.FindFirstChild
                        str28 = "RushNew"
                        v9 = v9(firstChild, str28)
                        local v57 = v9
                        v9 = v9.Clone
                        v9 = v9(v57)
                        v9.Parent = name
                        str28 = function(arg)
                            spawn(function()
                                while true do
                                    if not game["Run Service"].Heartbeat:Wait() then
                                        break
                                    end
                                    local imageids = arg.IMAGEIDS:GetChildren()
                                    arg.Main.Face.Texture = imageids[math.random(1, #imageids)].Image
                                    wait(Random.new():NextNumber(0, 0.02))
                                end
                            end)
                        end
                        v10 = v9
                        str28(v10)
                        v9.Name = "A-60_SCARE"
                        str28 = pairs
                        local v58 = v9
                        v10 = v9.GetDescendants
                        local v59, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70
                        v10, v59, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70 = v10(v58)
                        local v60
                        str28, v10, v60 = str28(v10, v59, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70)
                        for _, sound in str28, v10, v60 do
                            if sound:IsA("Sound") then
                                sound:Destroy()
                            end
                        end
                        str28 = Vector3
                        str28 = str28.new
                        v10 = 0
                        str28 = str28(v10, -1.2, -5)
                        v10 = 0.8
                        local clone = instance3:Clone()
                        clone.Parent = workspace
                        clone.Volume = 6
                        clone:Play()
                        v56:ShakeOnce(25, 25, 0, 4, 90, 60)
                        local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)
                        local tween = game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(0.5), {
                            Brightness = 0.2,
                            Contrast = 0.2,
                            Saturation = -0.2,
                            TintColor = Color3.fromRGB(255, 0, 4),
                        })
                        tween:Play()
                        spawn(function()
                            while true do
                                if not str27 then
                                    break
                                end
                                game["Run Service"].RenderStepped:Wait()
                                v9.CFrame = v9.CFrame:Lerp(name.CFrame * CFrame.new(str28), v10)
                            end
                            game.TweenService:Create(v9, TweenInfo.new(1), {
                                CFrame = name.CFrame * CFrame.new(Vector3.new(0, -1.2, 45)),
                            }):Play()
                        end)
                        wait(0.5)
                        str27 = false
                        parent.JumpscareEnd.Image = v9:FindFirstChild("Main"):FindFirstChild("Face").Texture
                        local tween2 = game.TweenService:Create(parent.JumpscareEnd, TweenInfo.new(0.5), {
                            Size = parent.Full.Size,
                            Position = parent.Full.Position,
                            Rotation = math.random(-20, 20),
                        })
                        tween2:Play()
                        local tween3 = game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(10), {
                            Brightness = 0,
                            Contrast = 0,
                            Saturation = 0,
                            TintColor = Color3.fromRGB(255, 255, 255),
                        })
                        tween3:Play()
                        character2:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
                        DEATHMESSAGE({
                            "You died to an enitity designated as A-60",
                            "It can Apear at any moment, a loud scream will anounce its presence",
                            "When you hear it spawn you must stay out of its reach as soon as possible",
                            "It knows exactly where you are so hiding in different places will not work..",
                        }, "A-60")
                        wait(0.5)
                        game.TweenService:Create(parent.JumpscareEnd, TweenInfo.new(0.5), {ImageTransparency = 1}):Play()
                        game.Debris:AddItem(v9, 1)
                    end)
                    v54()
                    local v55 = coroutine.wrap(function()
                        local script2 = Instance.new("Script", str26)
                        while true do
                            wait()
                        end
                    end)
                    v55()
                end
                cframe = workspace
                v = cframe
                cframe = cframe.FindFirstChild
                str25 = "A-60"
                cframe = cframe(v, str25)
                v = cframe
                cframe = cframe.FindFirstChild
                str25 = "RushNew"
                cframe = cframe(v, str25)
                v = print
                str25 = cframe.Name
                v(str25)
                v = false
                function str25(character2, arg)
                    if v == true then
                        return
                    end
                    local v9, v10 = workspace:FindPartOnRay(Ray.new(cframe.Position, (character2.HumanoidRootPart.Position - cframe.Position).unit * arg), cframe)
                    do
                        local skipped = false
                        if v9 then
                            if not v9:IsDescendantOf(character2) then
                                skipped = true
                            end
                            if not skipped then
                                print("DIE")
                                v = true
                                if workspace:FindFirstChild("SeekMovingNewClone") then
                                    return
                                end
                                for _, sound in pairs(cframe:GetDescendants()) do
                                    if sound:IsA("Sound") then
                                        sound:Destroy()
                                    end
                                end
                                spawn(function()
                                    print2()
                                end)
                                return true
                            end
                        end
                        if not skipped then
                            local flag5 = false
                            return flag5
                        end
                    end
                end
                spawn(function()
                    while true do
                        if num8 == nil then
                            break
                        end
                        wait(0.5)
                        local localPlayer3 = game.Players.LocalPlayer
                        if localPlayer3.Character ~= nil then
                            if not localPlayer3.Character:GetAttribute("Hiding") then
                                if str25(localPlayer3.Character, 50) == true then
                                    print("cansee")
                                end
                            end
                        end
                    end
                end)
                spawn(function()
                    local rushNew = workspace:FindFirstChild("A-60"):FindFirstChild("RushNew")
                    rushNew.Static:Play()
                    rushNew.Static.Pitch = 1.6
                    while true do
                        if not game["Run Service"].Heartbeat:Wait() then
                            break
                        end
                        if not str23 then
                            break
                        end
                        local imageids = rushNew.IMAGEIDS:GetChildren()
                        rushNew.Main.Face.Texture = imageids[math.random(1, #imageids)].Image
                        wait(Random.new():NextNumber(0, 0.07))
                    end
                end)
            end
            str24 = nil
            num8.Debug.OnEntityDespawned = function(arg)
                local flag5, v9
                flag5 = false
                str23 = flag5
                flag5 = Instance
                flag5 = flag5.new
                flag5 = flag5("Sound")
                flag5.Volume = 1
                flag5.Pitch = 0.1
                flag5.SoundId = "rbxassetid://7757472223"
                flag5.Parent = workspace
                flag5.Volume = 10
                flag5:Play()
                str24 = flag5
                v9 = flag5
                game.Debris:AddItem(v9, 25)
                spawn(function()
                    while true do
                        if not flag5.Playing then
                            break
                        end
                        wait(0.5)
                        if game.Players.LocalPlayer.Character:FindFirstChildWhichIsA("Humanoid").Health == 0 then
                            flag5:Destroy()
                        end
                    end
                end)
                v9 = game
                v9 = v9.Lighting
                local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", v9)
                local debris2 = game.Debris
                v9 = debris2
                debris2.AddItem(v9, colorCorrectionEffect, 24)
                colorCorrectionEffect.Name = "Despawn"
                v9 = 255
                colorCorrectionEffect.TintColor = Color3.fromRGB(v9, 0, 4)
                colorCorrectionEffect.Saturation = -0.7
                colorCorrectionEffect.Contrast = 0.2
                local tweenService = game.TweenService
                v9 = tweenService
                local track = tweenService.Create(v9, colorCorrectionEffect, TweenInfo.new(15), {
                    TintColor = Color3.fromRGB(255, 255, 255),
                    Saturation = 0,
                    Contrast = 0,
                })
                v9 = track
                track.Play(v9)
                local debris3 = game.Debris
                v9 = debris3
                debris3.AddItem(v9, colorCorrectionEffect, 40)
                local tweenService2 = game.TweenService
                v9 = tweenService2
                local track2 = tweenService2.Create(v9, flag5, TweenInfo.new(23), {Volume = 0})
                v9 = track2
                track2.Play(v9)
                v9 = game
                v9 = v9.ReplicatedStorage
                v9 = v9.CameraShaker
                local module = require(v9)
                v9 = workspace
                v9 = v9.CurrentCamera
                local v10 = module.new(Enum.RenderPriority.Camera.Value, function(arg2)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg2) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg2 end)
                end
            end)
                v10:Start()
                v10:ShakeOnce(5, 45, 0.1, 20, 2, 20)
                if getgenv().death == true then
                    local env2 = getgenv()
                    env2.Title = "A nostalgic fright..."
                    local env3 = getgenv()
                    env3.Description = "Might Come back..."
                    local env4 = getgenv()
                    env4.Reason = "Encounter and survive the rare Entity called A-60"
                    local env5 = getgenv()
                    env5.BadgeId = 2129311962
                    local env6 = getgenv()
                    env6.Category = 10
                    FireHardcoreAchievement()
                end
            end
            num8.Debug.OnEntityStartMoving = function(arg) end
            library.runEntity(num8)
        end
    end
    v8()
end
num7(str22)
num7 = false
str22 = spawn
function spawn2()
    local wait2
    while true do
        wait2 = wait
        wait2 = wait2(264)
        if not wait2 then
            break
        end
        function wait2()
            local instance, str23, v8, new, v9, v10
            instance = workspace
            local v11 = instance
            instance = instance.FindFirstChild
            instance = instance(v11, "SeekMovingNewClone")
            do
                local skipped = false
                if not instance then
                    instance = workspace
                    instance = instance.CurrentRooms
                    local v = instance
                    instance = instance.FindFirstChild
                    instance = instance(v, "50")
                    if not instance then
                        skipped = true
                    end
                end
                if not skipped then
                    instance = wait2
                    instance()
                    return
                end
            end
            instance = game
            local v47 = instance
            instance = instance.GetService
            instance = instance(v47, "ReplicatedStorage")
            instance = instance.GameData
            instance = instance.LatestRoom
            local v48 = instance
            instance = instance.GetPropertyChangedSignal
            instance = instance(v48, "Value")
            local v49 = instance
            instance = instance.Wait
            instance(v49)
            instance = false
            str23 = "ReplicatedStorage"
            local service2 = game:GetService(str23)
            local localPlayer3 = game.Players.LocalPlayer
            str23 = 80
            local module = require(game.ReplicatedStorage.ModulesClient.Module_Events)
            v8 = game
            v8 = v8.ReplicatedStorage
            v8 = v8.CameraShaker
            local module2 = require(v8)
            v8 = workspace
            v8 = v8.CurrentCamera
            new = module2.new
            v9 = function(arg)
                    local camera = workspace.CurrentCamera
                    if camera and camera.Parent and typeof(arg) == "CFrame" then
                        pcall(function() camera.CFrame = camera.CFrame * arg end)
                    end
                end
            new = new(Enum.RenderPriority.Camera.Value, v9)
            v9 = new
            new.Start(v9)
            function GetTime(arg, arg2)
                return arg / arg2
            end
            local function fn3(arg, arg2)
                if not isfile(arg2 .. ".txt") then
                    writefile(arg2 .. ".txt", game:HttpGet(arg))
                end
                local getcustomasset2 = getcustomasset
                if not getcustomasset2 then
                    getcustomasset2 = getsynasset
                end
                local object = game:GetObjects(getcustomasset2(arg2 .. ".txt"))[1]
                object.Name = arg2
                return object
            end
            function v9()
                local currentRooms = workspace.CurrentRooms
                return game.Workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value + 1]
            end
            GetLastRoom = v9
            v9 = 99999
            function v10()
                local cframe, track, str24
                local num8 = 2
                local num9 = 2
                cframe = 0.6
                local vector3 = Vector3.new(0, cframe, 0)
                local instance7 = str2
                cframe = instance7
                local v50 = instance7.Clone(cframe)
                cframe = workspace
                v50.Parent = cframe
                cframe = v50.Rebound
                cframe.CanCollide = false
                track = 4
                task.wait(track)
                local instance8 = workspace
                track = instance8
                local findFirstChild = instance8.FindFirstChild
                str24 = "SeekMovingNewClone"
                local v51 = findFirstChild(track, str24)
                do
                    local skipped = false
                    if not v51 then
                        local currentRooms = workspace.CurrentRooms
                        track = currentRooms
                        local findFirstChild2 = currentRooms.FindFirstChild
                        str24 = "50"
                        if not findFirstChild2(track, str24) then
                            skipped = true
                        end
                    end
                    if not skipped then
                        wait2()
                        return
                    end
                end
                local currentRooms2 = workspace.CurrentRooms
                track = str8
                str24 = track
                track = track.Clone
                track = track(str24)
                track.Parent = cframe
                local v52 = track
                track.Volume = 9
                track.Looped = true
                str24 = track.Play
                str24(v52)
                str24 = GetLastRoom
                str24 = str24()
                str24 = str24.RoomExit
                str24 = str24.CFrame
                cframe.CFrame = str24
                local v = v9
                str24 = wait
                str24(math.random(1, 1))
                function str24(character2, arg)
                    if instance == true then
                        return
                    end
                    local seekMovingNewClone = workspace:FindFirstChild("SeekMovingNewClone")
                    do
                        if seekMovingNewClone or workspace.CurrentRooms:FindFirstChild("50") then
                            return
                        end
                    end
                    local v53, v54 = workspace:FindPartOnRay(Ray.new(cframe.Position, (character2.HumanoidRootPart.Position - cframe.Position).unit * arg), cframe)
                    do
                        local skipped = false
                        if v53 then
                            if not v53:IsDescendantOf(character2) then
                                skipped = true
                            end
                            if not skipped then
                                instance = true
                                return true
                            end
                        end
                        if not skipped then
                            local flag5 = false
                            return flag5
                        end
                    end
                end
                spawn(function()
                    local character2, cframe2
                    while true do
                        if cframe == nil then
                            break
                        end
                        wait(0.5)
                        local localPlayer4 = game.Players.LocalPlayer
                        local parent3 = script.Parent
                        character2 = localPlayer4.Character
                        if character2 ~= nil then
                            character2 = localPlayer4.Character
                            cframe2 = character2
                            character2 = character2.GetAttribute
                            character2 = character2(cframe2, "Hiding")
                            if not character2 then
                                character2 = str24
                                cframe2 = localPlayer4.Character
                                character2 = character2(cframe2, 50)
                                if character2 then
                                    character2 = workspace
                                    cframe2 = character2
                                    character2 = character2.FindFirstChild
                                    character2 = character2(cframe2, "SeekMovingNewClone")
                                    do
                                        local skipped = false
                                        if not character2 then
                                            character2 = workspace
                                            character2 = character2.CurrentRooms
                                            cframe2 = character2
                                            character2 = character2.FindFirstChild
                                            character2 = character2(cframe2, "50")
                                            if not character2 then
                                                skipped = true
                                            end
                                        end
                                        if not skipped then
                                            return
                                        end
                                    end
                                    character2 = track
                                    cframe2 = character2
                                    character2 = character2.Stop
                                    character2(cframe2)
                                    character2 = Instance
                                    character2 = character2.new
                                    cframe2 = "ScreenGui"
                                    character2 = character2(cframe2)
                                    cframe2 = Instance
                                    cframe2 = cframe2.new
                                    cframe2 = cframe2("ImageLabel")
                                    local imageLabel2 = Instance.new("ImageLabel")
                                    local imageLabel3 = Instance.new("ImageLabel")
                                    character2.Name = "ReboundJs"
                                    character2.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
                                    cframe2.Name = "Static"
                                    cframe2.Parent = character2
                                    cframe2.BackgroundColor3 = Color3.fromRGB(0, 63, 139)
                                    cframe2.BackgroundTransparency = 1
                                    cframe2.BorderColor3 = Color3.fromRGB(27, 42, 53)
                                    cframe2.BorderSizePixel = 0
                                    cframe2.Size = UDim2.new(1, 0, 1, 0)
                                    cframe2.Image = "rbxassetid://236543215"
                                    cframe2.ImageColor3 = Color3.fromRGB(0, 255, 255)
                                    cframe2.ImageTransparency = 1
                                    imageLabel2.Name = "Rebound"
                                    imageLabel2.Parent = character2
                                    imageLabel2.BackgroundColor3 = Color3.fromRGB(0, 63, 139)
                                    imageLabel2.BackgroundTransparency = 1
                                    imageLabel2.BorderSizePixel = 0
                                    imageLabel2.Position = UDim2.new(0.486631036, 0, 0.479363143, 0)
                                    imageLabel2.Size = UDim2.new(0.0267379656, 0, 0.0387096703, 0)
                                    imageLabel2.Image = "rbxassetid://10914800940"
                                    imageLabel3.Name = "JSSIZE"
                                    imageLabel3.Parent = character2
                                    imageLabel3.BackgroundColor3 = Color3.fromRGB(0, 63, 139)
                                    imageLabel3.BackgroundTransparency = 1
                                    imageLabel3.BorderSizePixel = 0
                                    imageLabel3.Position = UDim2.new(-0.586452842, 0, -1.25140607, 0)
                                    imageLabel3.Size = UDim2.new(2.12834215, 0, 3.08128953, 0)
                                    imageLabel3.Visible = false
                                    imageLabel3.Image = "rbxassetid://10914800940"
                                    local v53 = coroutine.wrap(function()
                                        local localScript = Instance.new("LocalScript", cframe2)
                                        while true do
                                            localScript.Parent.Image = "rbxassetid://236543215"
                                            wait(0.002)
                                            localScript.Parent.Rotation = 0
                                            wait(0.002)
                                            localScript.Parent.Rotation = 180
                                            wait(0.002)
                                            localScript.Parent.Image = "rbxassetid://236777652"
                                            wait(0.002)
                                            localScript.Parent.Rotation = 0
                                            wait(0.002)
                                            localScript.Parent.Rotation = 180
                                            wait(0.002)
                                        end
                                    end)
                                    v53()
                                    local v54 = coroutine.wrap(function()
                                        local str25, player2, parent, static, jssize, track2
                                        str25 = "LocalScript"
                                        player2 = character2
                                        local instance9 = Instance.new(str25, player2)
                                        str25 = game
                                        str25 = str25.ReplicatedStorage
                                        player2 = game
                                        player2 = player2.Players
                                        player2 = player2.LocalPlayer
                                        parent = instance9.Parent
                                        static = parent.Static
                                        jssize = parent.JSSIZE
                                        track2 = str9
                                        local v55 = track2
                                        track2 = track2.Clone
                                        track2 = track2(v55)
                                        track2.Parent = workspace
                                        track2.Volume = 2
                                        local fn4 = function()
                                            game.TweenService:Create(static, TweenInfo.new(0.5), {BackgroundTransparency = 0, ImageTransparency = 0.8}):Play()
                                            game.TweenService:Create(parent.Rebound, TweenInfo.new(0.5), {Size = jssize.Size, Position = jssize.Position}):Play()
                                            track2:Play()
                                            spawn(function()
                                                wait(0.3)
                                                player2.Character:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
                                                str25.GameStats["Player_" .. player2.Name].Total.DeathCause.Value = "Rebound"
                                                firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
                                                    "You died to who you call Rebound...",
                                                    "He makes his presence known and keeps coming back...",
                                                    "Hide when this happens!",
                                                }, "Blue")
                                            end)
                                            wait(0.5)
                                            game.TweenService:Create(static, TweenInfo.new(1), {BackgroundTransparency = 1, ImageTransparency = 1}):Play()
                                            game.TweenService:Create(parent.Rebound, TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
                                            wait(1)
                                            track2:Destroy()
                                            parent:Destroy()
                                        end
                                        fn4()
                                    end)
                                    v54()
                                end
                            end
                        end
                        character2 = localPlayer4.Character
                        if character2 ~= nil then
                            character2 = localPlayer4.Character
                            cframe2 = character2
                            character2 = character2.FindFirstChild
                            character2 = character2(cframe2, "HumanoidRootPart")
                            if character2 then
                                character2 = cframe
                                character2 = character2.Position
                                cframe2 = localPlayer4.Character
                                local v53 = cframe2
                                cframe2 = cframe2.FindFirstChild
                                cframe2 = cframe2(v53, "HumanoidRootPart")
                                cframe2 = cframe2.Position
                                character2 = character2 - cframe2
                                character2 = character2.magnitude
                                cframe2 = str23
                                if character2 <= cframe2 then
                                    character2 = new
                                    cframe2 = character2
                                    character2 = character2.ShakeOnce
                                    character2(cframe2, 9, 8, 0.1, 2, 1, 6)
                                end
                            end
                        end
                    end
                end)
                for i = game.ReplicatedStorage.GameData.LatestRoom.Value + 1, 0, -1 do
                    if workspace:FindFirstChild("SeekMovingNewClone") then
                        break
                    end
                    if workspace.CurrentRooms:FindFirstChild("50") then
                        break
                    end
                    if currentRooms2:FindFirstChild(i) then
                        print("room " .. i)
                        local instance9 = currentRooms2[i]
                        if instance9:FindFirstChild("Nodes") then
                            local roomEntrance = instance9:FindFirstChild("RoomEntrance")
                            if instance9:FindFirstChild("RoomExit") then
                                game.TweenService:Create(cframe, TweenInfo.new(num9), {CFrame = roomEntrance.CFrame + vector3}):Play()
                                wait(num8)
                            end
                        end
                    end
                    print("looping")
                end
                cframe.Anchored = false
                cframe.CanCollide = false
            end
            pcall(function()
                local clone = instance4:Clone()
                clone.Parent = workspace
                clone.Volume = 7
                clone:Play()
                local colorCorrectionEffect = Instance.new("ColorCorrectionEffect", game.Lighting)
                game.Debris:AddItem(colorCorrectionEffect, 24)
                colorCorrectionEffect.Name = "Warn"
                colorCorrectionEffect.TintColor = Color3.fromRGB(65, 138, 255)
                colorCorrectionEffect.Saturation = -0.7
                colorCorrectionEffect.Contrast = 0.2
                local tween = game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(15), {
                    TintColor = Color3.fromRGB(255, 255, 255),
                    Saturation = 0,
                    Contrast = 0,
                })
                tween:Play()
                new:ShakeOnce(10, 3, 0.1, 6, 2, 0.5)
                v10()
                local num8 = 3
                while true do
                    if not wait() or num8 == 0 then
                        break
                    end
                    if workspace:FindFirstChild("SeekMovingNewClone") then
                        break
                    end
                    if workspace.CurrentRooms:FindFirstChild("50") then
                        break
                    end
                    game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
                    num8 = num8 - 1
                    wait(2)
                    v10()
                end
                if num7 == false then
                    num7 = true
                    local env = getgenv()
                    env.Title = "Out Of Many Rebounds"
                    local env2 = getgenv()
                    env2.Description = "Back for more!"
                    local env3 = getgenv()
                    env3.Reason = "Encounter Rebound."
                    local env4 = getgenv()
                    env4.BadgeId = 2129254734
                    local env5 = getgenv()
                    env5.Category = 10
                    FireHardcoreAchievement()
                end
            end)
        end
        wait2()
    end
end
str22(spawn2)
local SpawnReboundRoutine = spawn2
str22 = spawn
function spawn2()
    local flag5
    flag5 = false
    local fn3 = function()
        local wait2, num8, v8, v9, new, v10
        while true do
            wait2 = wait
            wait2 = wait2(179)
            if not wait2 then
                break
            end
            wait2 = game
            local v11 = wait2
            wait2 = wait2.GetService
            wait2 = wait2(v11, "ReplicatedStorage")
            wait2 = wait2.GameData
            wait2 = wait2.LatestRoom
            local v47 = wait2
            wait2 = wait2.GetPropertyChangedSignal
            wait2 = wait2(v47, "Value")
            local v48 = wait2
            wait2 = wait2.Wait
            wait2(v48)
            wait2 = workspace
            local v49 = wait2
            wait2 = wait2.FindFirstChild
            wait2 = wait2(v49, "SeekMovingNewClone")
            do
                local skipped = false
                if not wait2 then
                    wait2 = workspace
                    wait2 = wait2.CurrentRooms
                    local v = wait2
                    wait2 = wait2.FindFirstChild
                    wait2 = wait2(v, "50")
                    if not wait2 then
                        skipped = true
                    end
                end
                if not skipped then
                    return
                end
            end
            wait2 = false
            local localPlayer3 = game.Players.LocalPlayer
            local replicatedStorage = game.ReplicatedStorage
            num8 = 80
            v8 = game
            v8 = v8.ReplicatedStorage
            v8 = v8.ModulesClient
            v8 = v8.Module_Events
            local module = require(v8)
            v8 = require
            v9 = game
            v9 = v9.ReplicatedStorage
            v9 = v9.CameraShaker
            v8 = v8(v9)
            v9 = workspace
            v9 = v9.CurrentCamera
            new = v8.new
            v10 = Enum
            v10 = v10.RenderPriority
            v10 = v10.Camera
            v10 = v10.Value
            new = new(v10, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
            local v50 = new
            v10 = new.Start
            v10(v50)
            function v10(arg, arg2)
                return arg / arg2
            end
            GetTime = v10
            v10 = 99999
            task.spawn(function()
                local flag6, cframe, num9, str23
                flag6 = false
                local num10 = 100
                local vector3 = Vector3.new(0, 5, 0)
                local tweenInfo = TweenInfo.new(3)
                cframe = 1
                num9 = 0.133333
                local tbl = {Color = Color3.new(cframe, 0, num9)}
                local v52 = new
                cframe = v52
                v52.Shake(cframe, v8.Presets.Earthquake)
                cframe = game
                cframe = cframe.Workspace
                cframe = cframe.CurrentRooms
                local v55 = cframe
                cframe = cframe.GetDescendants
                local v56, v58, v59, v60, v61, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80
                cframe, v56, num9, v58, v59, v60, str23, v61, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80 = cframe(v55)
                local v53, v57
                v53, cframe, v57 = pairs(cframe, v56, num9, v58, v59, v60, str23, v61, v64, v65, v66, v67, v68, v69, v70, v71, v72, v73, v74, v75, v76, v77, v78, v79, v80)
                for _, instance in v53, cframe, v57 do
                    str23 = "Light"
                    if instance:IsA(str23) then
                        str23 = instance
                        game.TweenService:Create(str23, tweenInfo, tbl):Play()
                        if instance.Parent.Name == "LightFixture" then
                            str23 = instance.Parent
                            game.TweenService:Create(str23, tweenInfo, tbl):Play()
                        end
                    end
                end
                local instance8 = v4
                cframe = instance8
                local v54 = instance8.Clone(cframe)
                cframe = workspace
                v54.Parent = cframe
                cframe = v54.Ripe
                cframe.Ambush.Volume = 0
                local spawn3 = cframe.Spawn
                num9 = spawn3
                local track = spawn3.Clone(num9)
                num9 = workspace
                track.Parent = num9
                track.TimePosition = 0
                num9 = track.Play
                num9(track)
                track.Volume = 6
                function num9(character2, arg)
                    if wait2 == true then
                        return
                    end
                    local seekMovingNewClone = workspace:FindFirstChild("SeekMovingNewClone")
                    do
                        if seekMovingNewClone or workspace.CurrentRooms:FindFirstChild("50") then
                            local flag7 = false
                            return flag7
                        end
                    end
                    local v, v81 = workspace:FindPartOnRay(Ray.new(cframe.Position, (character2.HumanoidRootPart.Position - cframe.Position).unit * arg), cframe)
                    do
                        local skipped = false
                        if v then
                            if not v:IsDescendantOf(character2) then
                                skipped = true
                            end
                            if not skipped then
                                wait2 = true
                                return true
                            end
                        end
                        if not skipped then
                            local flag7 = false
                            return flag7
                        end
                    end
                end
                spawn(function()
                    local player2, character2
                    repeat
                        player2 = cframe
                        if player2 == nil then
                            break
                        end
                        player2 = wait
                        player2(0.2)
                        player2 = game
                        player2 = player2.Players
                        player2 = player2.LocalPlayer
                        local parent = script.Parent
                        character2 = player2.Character
                        if character2 ~= nil then
                            character2 = player2.Character
                            local v81 = character2
                            character2 = character2.GetAttribute
                            character2 = character2(v81, "Hiding")
                            if not character2 then
                                character2 = num9
                                character2 = character2(player2.Character, 50)
                                if character2 then
                                    character2 = true
                                    flag6 = character2
                                    character2 = Instance
                                    character2 = character2.new
                                    character2 = character2("ScreenGui")
                                    local imageLabel2 = Instance.new("ImageLabel")
                                    character2.Name = "Noise"
                                    character2.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
                                    character2.IgnoreGuiInset = true
                                    imageLabel2.Parent = character2
                                    imageLabel2.BackgroundTransparency = 1
                                    imageLabel2.Size = UDim2.new(1, 0, 1, 0)
                                    imageLabel2.Image = "rbxassetid://236542974"
                                    imageLabel2.ImageTransparency = 1
                                    local v82 = coroutine.wrap(function()
                                        local instance7, cframe2, cframe3, v
                                        instance7 = Instance
                                        instance7 = instance7.new
                                        instance7 = instance7("LocalScript", character2)
                                        local character3 = game.Players.LocalPlayer.Character
                                        local ripe = workspace.Death.Ripe
                                        local clone = ripe:Clone()
                                        clone.Parent = workspace
                                        clone.Position = ripe.Position
                                        clone.ripe.ParticleEmitter.Texture = "rbxassetid://11816152645"
                                        cframe2 = clone
                                        local v84, v86, v87, v88, v89, v90, v91, v92, v93
                                        v84, cframe2, cframe3, v, v86, v87, v88, v89, v90, v91, v92, v93 = clone.GetDescendants(cframe2)
                                        local v83, v85
                                        v83, v85, cframe2 = pairs(v84, cframe2, cframe3, v, v86, v87, v88, v89, v90, v91, v92, v93)
                                        for _, instance in v83, v85, cframe2 do
                                            if instance:IsA("ParticleEmitter") then
                                                spawn(function()
                                                    instance.Rate = 9999
                                                    wait(0.25)
                                                    instance.TimeScale = 0
                                                end)
                                            elseif instance:IsA("Sound") then
                                                instance.Volume = 0
                                            end
                                        end
                                        ripe:Destroy()
                                        cframe2 = workspace
                                        local sound = Instance.new("Sound", cframe2)
                                        sound.SoundId = "rbxassetid://372770465"
                                        sound.Volume = 10
                                        sound.Pitch = 0.7
                                        local instance10 = str10
                                        cframe2 = instance10
                                        local track3 = instance10.Clone(cframe2)
                                        cframe2 = workspace
                                        track3.Parent = cframe2
                                        track3.Volume = 3
                                        track3.Pitch = 1
                                        cframe2 = Instance
                                        cframe2 = cframe2.new
                                        cframe3 = "Part"
                                        v = workspace
                                        cframe2 = cframe2(cframe3, v)
                                        cframe2.Transparency = 1
                                        cframe2.CanCollide = false
                                        cframe2.CanTouch = false
                                        cframe2.Anchored = true
                                        cframe2.Name = "pants pooper"
                                        v = character3
                                        cframe3 = character3.FindFirstChild
                                        cframe3 = cframe3(v, "HumanoidRootPart")
                                        cframe3.Anchored = true
                                        cframe3 = workspace
                                        cframe3 = cframe3.Camera
                                        cframe3 = cframe3.CFrame
                                        cframe2.CFrame = cframe3
                                        v = track3
                                        cframe3 = track3.Play
                                        cframe3(v)
                                        cframe3 = workspace
                                        cframe3 = cframe3.Camera
                                        v = Enum
                                        v = v.CameraType
                                        v = v.Scriptable
                                        cframe3.CameraType = v
                                        cframe3 = true
                                        v = {}
                                        v[1] = 8482795900
                                        v[2] = 236542974
                                        v[3] = 184251462
                                        v[4] = 236777652
                                        spawn(function()
                                            while true do
                                                if not game["Run Service"].RenderStepped:Wait() then
                                                    break
                                                end
                                                if not cframe3 then
                                                    break
                                                end
                                                workspace.Camera.CFrame = cframe2.CFrame
                                                instance7.Parent.ImageLabel.Image = "rbxassetid://" .. v[math.random(1, #v)]
                                            end
                                        end)
                                        local tween = game.TweenService:Create(cframe2, TweenInfo.new(0.3, Enum.EasingStyle.Circular, Enum.EasingDirection.InOut), {CFrame = CFrame.lookAt(cframe2.Position, clone.Position)})
                                        tween:Play()
                                        tween.Completed:Wait()
                                        wait(1)
                                        game.TweenService:Create(instance7.Parent.ImageLabel, TweenInfo.new(2), {ImageTransparency = 0}):Play()
                                        sound:Play()
                                        sound.Volume = 0
                                        game.TweenService:Create(sound, TweenInfo.new(2), {Volume = 10}):Play()
                                        wait(2)
                                        cframe3 = false
                                        game.TweenService:Create(instance7.Parent.ImageLabel, TweenInfo.new(1), {ImageTransparency = 1}):Play()
                                        game.TweenService:Create(sound, TweenInfo.new(1), {Volume = 0}):Play()
                                        clone.Anchored = false
                                        clone.CanCollide = false
                                        local humanoidRootPart = character3:FindFirstChild("HumanoidRootPart")
                                        humanoidRootPart.Anchored = false
                                        player2.Character:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
                                        DeathHint({
                                            "You died to who you call Ripper...",
                                            "You can tell his presence by the lights and his scream.",
                                            "Hide when he does this!",
                                        }, "Blue")
                                        game:GetService("ReplicatedStorage").GameStats["Player_" .. game.Players.LocalPlayer.Name].Total.DeathCause.Value = "Ripper"
                                    end)
                                    v82()
                                end
                            end
                        end
                        character2 = player2.Character
                        if character2 ~= nil then
                            character2 = player2.Character
                            local v = character2
                            character2 = character2.FindFirstChild
                            character2 = character2(v, "HumanoidRootPart")
                            if character2 then
                                character2 = cframe
                                character2 = character2.Position
                                character2 = character2 - player2.Character:FindFirstChild("HumanoidRootPart").Position
                                character2 = character2.magnitude
                                if character2 < num8 then
                                    character2 = new
                                    local v81 = character2
                                    character2 = character2.ShakeOnce
                                    character2(v81, 15, 25, 0, 2, 1, 6)
                                end
                            end
                        end
                        character2 = flag6
                    until character2
                end)
                str23 = 10
                game.Debris:AddItem(track, str23)
                cframe.Ambush:Stop()
                local ambush = cframe.Ambush
                ambush.SoundId = "rbxassetid://6963538865"
                ambush.Volume = 10
                ambush.RollOffMinDistance = 5
                ambush.PlaybackSpeed = 0.37
                ambush.TimePosition = 0
                ambush.Volume = 10
                wait(8)
                cframe.Ambush:Play()
                str23 = cframe.Ambush
                game.TweenService:Create(str23, TweenInfo.new(6), {Volume = 0.8}):Play()
                local currentRooms = workspace.CurrentRooms
                local v51 = v10
                str23 = 100
                for i = 1, str23, 1 do
                    if currentRooms:FindFirstChild(i) then
                        local child = currentRooms:FindFirstChild(i)
                        if child:FindFirstChild("PathfindNodes") then
                            local pathfindNodes = child:FindFirstChild("PathfindNodes")
                            for i2 = 1, #pathfindNodes:GetChildren(), 1 do
                                if pathfindNodes:FindFirstChild(i2) then
                                    local child2 = pathfindNodes:FindFirstChild(i2)
                                    local tween = game.TweenService:Create(cframe, TweenInfo.new((cframe.Position - child2.Position).Magnitude / v51, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = child2.CFrame + vector3})
                                    tween:Play()
                                    tween.Completed:Wait()
                                end
                            end
                        else
                            local tween = game.TweenService:Create(cframe, TweenInfo.new((cframe.Position - child.RoomExit.Position).Magnitude / v51, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {CFrame = child.RoomExit.CFrame + vector3})
                            tween:Play()
                            tween.Completed:Wait()
                        end
                        v51 = num10
                    end
                end
                str23 = game
                str23 = str23.ReplicatedStorage
                str23 = str23.GameData
                str23 = str23.LatestRoom
                str23 = str23.Value
                local instance9 = workspace.CurrentRooms[str23]
                str23 = instance9
                local clientOpen = instance9.WaitForChild(str23, "Door").ClientOpen
                str23 = clientOpen
                clientOpen.FireServer(str23)
                str23 = "Sound"
                local track2 = Instance.new(str23, cframe)
                track2.Volume = 10
                track2.SoundId = "rbxassetid://1837829565"
                str23 = track2.Play
                str23(track2)
                str23 = new
                local v62 = str23
                str23 = str23.Shake
                str23(v62, new.Presets.Explosion)
                str23 = wait
                str23(1)
                cframe.Anchored = false
                cframe.CanCollide = false
                str23 = game
                str23 = str23.Debris
                local v63 = str23
                str23 = str23.AddItem
                str23(v63, v54, 5)
                str23 = flag5
                if str23 == false then
                    str23 = true
                    flag5 = str23
                    str23 = getgenv
                    str23 = str23()
                    str23.Title = "Torn Apart"
                    str23 = getgenv
                    str23 = str23()
                    str23.Description = "Dont leave to early.."
                    str23 = getgenv
                    str23 = str23()
                    str23.Reason = "Encounter Ripper."
                    str23 = getgenv
                    str23 = str23()
                    str23.BadgeId = 2129409220
                    str23 = getgenv
                    str23 = str23()
                    str23.Category = 10
                    FireHardcoreAchievement()
                end
            end)
        end
    end
    fn3()
end
str22(spawn2)
local SpawnRipperRoutine = spawn2
str22 = false
spawn2 = spawn
function flag3()
    local player2, v8, cframe, v9, character2
    while true do
        player2 = 6
        local v11, v48, v49, v50, v51, v53, v54, v55, v56, v67, v68, v69, v70, v71, v72, v73, v74
        v11, player2, v48, v49, v50, v8, v51, v53, v54, cframe, v9, v55, character2, v56, v67, v68, v69, v70, v71, v72, v73, v74 = math.random(player2, 100)
        local v10 = wait(v11, player2, v48, v49, v50, v8, v51, v53, v54, cframe, v9, v55, character2, v56, v67, v68, v69, v70, v71, v72, v73, v74)
        if not v10 then
            break
        end
        local flag5 = false
        local v47 = game
        player2 = v47
        local service2 = v47.GetService(player2, "ReplicatedStorage")
        player2 = game
        player2 = player2.Players
        player2 = player2.LocalPlayer
        local num8 = 80
        local module = require(game.ReplicatedStorage.ModulesClient.Module_Events)
        v8 = game
        v8 = v8.ReplicatedStorage
        v8 = v8.CameraShaker
        local module2 = require(v8)
        v8 = workspace
        v8 = v8.CurrentCamera
        local v52 = module2.new(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
        v52:Start()
        function GetTime(arg, arg2)
            return arg / arg2
        end
        local function fn3(arg, arg2)
            if not isfile(arg2 .. ".txt") then
                writefile(arg2 .. ".txt", game:HttpGet(arg))
            end
            local getcustomasset2 = getcustomasset
            if not getcustomasset2 then
                getcustomasset2 = getsynasset
            end
            local object = game:GetObjects(getcustomasset2(arg2 .. ".txt"))[1]
            object.Name = arg2
            return object
        end
        local instance = str5
        cframe = instance
        local instance7 = instance.Clone(cframe)
        cframe = workspace
        instance7.Parent = cframe
        v9 = instance7
        cframe = instance7:FindFirstChildWhichIsA("BasePart", true)
        if not cframe then
            warn("[Hardcore] Shocker model has no BasePart; skipping this spawn")
            instance7:Destroy()
            task.wait(1)
            continue
        end
        local scareCamera = workspace.CurrentCamera
        function v9()
            local camera = workspace.CurrentCamera or scareCamera
            if not cframe or not cframe.Parent or not camera then
                return false
            end
            local _, onScreen = camera:WorldToViewportPoint(cframe.Position)
            return onScreen == true
        end
        IsScreen = v9
        v9 = false
        character2 = 0
        local vector3 = Vector3.new(character2, 0, -math.random(5, 20))
        character2 = player2.Character
        character2 = character2.HumanoidRootPart
        character2 = character2.CFrame
        character2 = character2 * CFrame.new(vector3)
        cframe.CFrame = character2
        character2 = cframe.PlaySound
        local v57 = character2
        character2 = character2.Play
        character2(v57)
        character2 = spawn
        character2(function()
            wait(2)
            if IsScreen() then
                v9 = true
            end
        end)
        repeat
            character2 = wait
            character2()
            if v9 == true then
                break
            end
            character2 = IsScreen
            character2 = character2()
        until not character2
        if v9 == true then
            character2 = spawn
            character2(function()
                while true do
                    if not v9 then
                        break
                    end
                    wait()
                    if player2.Character:FindFirstChildWhichIsA("Humanoid") then
                        local humanoid = player2.Character:FindFirstChildWhichIsA("Humanoid")
                        humanoid.WalkSpeed = 0
                    end
                end
            end)
            character2 = cframe["HORROR SCREAM 15"]
            local v = character2
            character2 = character2.Play
            character2(v)
            character2 = game
            character2 = character2.TweenService
            local v58 = character2
            character2 = character2.Create
            character2 = character2(v58, cframe, TweenInfo.new(0.4, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {CFrame = player2.Character.HumanoidRootPart.CFrame})
            local v59 = character2
            character2 = character2.Play
            character2(v59)
            character2 = wait
            character2(0.4)
            character2 = player2.Character
            local v60 = character2
            character2 = character2.FindFirstChildWhichIsA
            character2 = character2(v60, "Humanoid")
            local v61 = character2
            character2 = character2.TakeDamage
            character2(v61, 30)
            character2 = v52.Shake
            character2(v52, module2.Presets.Explosion)
            character2 = DEATHMESSAGE
            character2({
                "You died to who you call Shocker..",
                "Dont look at it or it stuns you!",
            }, "Shocker")
            character2 = game
            character2 = character2.TweenService
            local v62 = character2
            character2 = character2.Create
            character2 = character2(v62, cframe, TweenInfo.new(0.4, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {CFrame = cframe.CFrame + Vector3.new(0, -10, 0)})
            local v63 = character2
            character2 = character2.Play
            character2(v63)
            character2 = game
            character2 = character2.TweenService
            local v64 = character2
            character2 = character2.Create
            character2 = character2(v64, cframe.PlaySound, TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {Volume = 0})
            local v65 = character2
            character2 = character2.Play
            character2(v65)
            character2 = wait
            character2(1)
            local v66 = cframe
            character2 = cframe.Destroy
            character2(v66)
            character2 = wait
            character2(2)
            v9 = false
        end
        if v9 == false then
            character2 = str22
            if character2 == false then
                character2 = true
                str22 = character2
                character2 = getgenv
                character2 = character2()
                character2.Title = "Shocking Experience"
                character2 = getgenv
                character2 = character2()
                character2.Description = "Look at me."
                character2 = getgenv
                character2 = character2()
                character2.Reason = "Encounter Shocker."
                character2 = getgenv
                character2 = character2()
                character2.BadgeId = 2129271052
                character2 = getgenv
                character2 = character2()
                character2.Category = 10
                FireHardcoreAchievement()
            end
            character2 = game
            character2 = character2.TweenService
            local v58 = character2
            character2 = character2.Create
            character2 = character2(v58, cframe, TweenInfo.new(0.4, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {CFrame = cframe.CFrame + Vector3.new(0, -20, 0)})
            local v59 = character2
            character2 = character2.Play
            character2(v59)
            character2 = game
            character2 = character2.TweenService
            local v60 = character2
            character2 = character2.Create
            character2 = character2(v60, cframe.PlaySound, TweenInfo.new(1, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {Volume = 0})
            local v61 = character2
            character2 = character2.Play
            character2(v61)
            character2 = wait
            character2(1)
            local v62 = cframe
            character2 = cframe.Destroy
            character2(v62)
        end
    end
end
spawn2(flag3)
spawn2 = {}
spawn2[1] = false
spawn2[2] = true
spawn2[3] = false
spawn2[4] = true
spawn2[5] = false
spawn2[6] = false
spawn2[7] = true
flag3 = false
spawn2[8] = flag3
flag3 = 9
flag4 = false
spawn2[flag3] = flag4
flag3 = 10
flag4 = true
spawn2[flag3] = flag4
flag3 = 0
function flag4()
    local wait2, num8, v, new, num9, num10, cframe, num11
    wait2 = wait
    wait2()
    wait2 = workspace
    local v8 = wait2
    wait2 = wait2.FindFirstChild
    wait2 = wait2(v8, "SeekMovingNewClone")
    do
        local skipped = false
        if not wait2 then
            wait2 = workspace
            wait2 = wait2.CurrentRooms
            local v9 = wait2
            wait2 = wait2.FindFirstChild
            wait2 = wait2(v9, "50")
            if not wait2 then
                skipped = true
            end
        end
        if not skipped then
            wait2 = flag4
            wait2()
            return
        end
    end
    wait2 = false
    local localPlayer3 = game.Players.LocalPlayer
    local replicatedStorage = game.ReplicatedStorage
    num8 = 80
    local module = require(game.ReplicatedStorage.ModulesClient.Module_Events)
    v = game
    v = v.ReplicatedStorage
    v = v.CameraShaker
    local module2 = require(v)
    v = workspace
    v = v.CurrentCamera
    new = module2.new
    new = new(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
    new:Start()
    function GetTime(arg, arg2)
        return arg / arg2
    end
    local num12 = 99999
    local function fn3(arg)
        spawn(function()
            local color = arg.Color
            task.wait(5)
            game.TweenService:Create(arg, TweenInfo.new(0.5), {Color = color}):Play()
        end)
    end
    local num13 = 40
    num9 = 0
    num10 = 3
    local vector3 = Vector3.new(num9, num10, 0)
    num9 = TweenInfo
    num9 = num9.new
    num10 = 0.5
    num9 = num9(num10)
    num10 = {}
    cframe = 0.454902
    num11 = 0.529412
    num10.Color = Color3.new(cframe, num11, 1)
    cframe = new
    local shake = new.Shake
    num11 = module2.Presets
    num11 = num11.Earthquake
    shake(cframe, num11)
    cframe = game
    cframe = cframe.Workspace
    cframe = cframe.CurrentRooms
    num11 = cframe
    cframe = cframe.GetDescendants
    local v47, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70
    cframe, num11, v47, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70 = cframe(num11)
    local v11
    v11, cframe, num11 = pairs(cframe, num11, v47, v49, v50, v51, v52, v53, v54, v55, v56, v57, v58, v59, v60, v61, v62, v63, v64, v65, v66, v67, v68, v69, v70)
    for _, light in v11, cframe, num11 do
        if light:IsA("Light") then
            pcall(fn3, light)
            game.TweenService:Create(light, num9, num10):Play()
            if light.Parent.Name == "LightFixture" then
                pcall(fn3, light.Parent:FindFirstChild("Neon"))
                pcall(function()
                    game.TweenService:Create(light.Parent:FindFirstChild("Neon"), num9, num10):Play()
                end)
            end
        end
    end
    local instance = str3
    cframe = instance
    local instance7 = instance.Clone(cframe)
    cframe = workspace
    instance7.Parent = cframe
    num11 = instance7
    cframe = instance7.FindFirstChildWhichIsA
    cframe = cframe(num11, "BasePart")
    num11 = cframe.Rush
    num11.Volume = 10
    num11 = cframe.Rush
    num11.RollOffMinDistance = 2
    num11 = cframe.Rush
    num11.RollOffMaxDistance = 150
    num11 = cframe.Silence
    local v48 = num11
    num11 = num11.Play
    num11(v48)
    function num11(character2, arg)
        if wait2 == true then
            return
        end
        local v9, v71 = workspace:FindPartOnRay(Ray.new(cframe.Position, (character2.HumanoidRootPart.Position - cframe.Position).unit * arg), cframe)
        do
            local skipped = false
            if v9 then
                if not v9:IsDescendantOf(character2) then
                    skipped = true
                end
                if not skipped then
                    wait2 = true
                    return true
                end
            end
            if not skipped then
                local flag5 = false
                return flag5
            end
        end
    end
    spawn(function()
        wait(3)
        while true do
            if cframe == nil then
                break
            end
            wait(0.2)
            local localPlayer4 = game.Players.LocalPlayer
            local parent = script.Parent
            local character2 = localPlayer4.Character
            do
                if character2 ~= nil then
                    if localPlayer4.Character:FindFirstChildWhichIsA("Humanoid").MoveDirection ~= Vector3.new(0, 0, 0) then
                        if localPlayer4.Character:GetAttribute("Hiding") or num11(localPlayer4.Character, 50) then
                            cframe.Rush:Stop()
                            DEATHMESSAGE({
                                "You died to who you call Cease...",
                                "Its tactic is appearing after rush...",
                                "It sees through movement and can see anyone in wardrobes.",
                            }, "Cease")
                            localPlayer4.Character:FindFirstChildWhichIsA("Humanoid"):TakeDamage(100)
                        end
                    end
                end
            end
            if localPlayer4.Character ~= nil then
                if localPlayer4.Character:FindFirstChild("HumanoidRootPart") then
                    if (cframe.Position - localPlayer4.Character:FindFirstChild("HumanoidRootPart").Position).magnitude < num8 then
                        new:ShakeOnce(6, 66, 0, 2, 1, 6)
                    end
                end
            end
        end
    end)
    cframe.Rush:Play()
    cframe.Rush.Pitch = 0.1
    game.TweenService:Create(cframe.Rush, TweenInfo.new(6), {Volume = 0.8}):Play()
    local currentRooms = workspace.CurrentRooms
    local v10 = num12
    for i = 1, game.ReplicatedStorage.GameData.LatestRoom.Value, 1 do
        if currentRooms:FindFirstChild(i) then
            print("room " .. i)
            local instance8 = currentRooms[i]
            if instance8:FindFirstChild("Nodes") then
                local nodes = instance8:FindFirstChild("Nodes")
                for i2 = 1, #nodes:GetChildren(), 1 do
                    if nodes:FindFirstChild(i2) then
                        local cframe2 = nodes[i2]
                        local tween = game.TweenService:Create(cframe, TweenInfo.new(GetTime((cframe.Position - cframe2.Position).magnitude, v10), Enum.EasingStyle.Linear, Enum.EasingDirection.Out, 0, false, 0), {CFrame = cframe2.CFrame + vector3})
                        tween:Play()
                        tween.Completed:Wait()
                        v10 = num13
                        if instance8.Name == game.ReplicatedStorage.GameData.LatestRoom.Value then
                            instance8:WaitForChild("Door").ClientOpen:FireServer()
                        end
                    end
                end
            end
        end
    end
    workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value]:WaitForChild("Door").ClientOpen:FireServer()
    cframe.Anchored = false
    cframe.CanCollide = false
    wait(2)
    cframe:Destroy()
end
workspace.DescendantRemoving:Connect(function(descendant)
    if descendant.Name == "RushMoving" then
        flag3 = flag3 + 1
        if flag3 == #spawn2 then
            flag3 = 1
        end
        if spawn2[flag3] then
            if spawn2[flag3] == true then
                wait(10)
                pcall(flag4)
            end
        end
    end
end)
spawn(function()
    local getgenv2
    getgenv2 = getgenv
    getgenv2 = getgenv2()
    getgenv2.death = false
    function getgenv2()
        local str23
        while true do
            wait(560)
            local seekMovingNewClone = workspace:FindFirstChild("SeekMovingNewClone")
            do
                if seekMovingNewClone or workspace.CurrentRooms:FindFirstChild("50") then
                    getgenv2()
                    return
                end
            end
            local library = loadFixedSpawner()
            local createEntity = library.createEntity
            local tbl = {
                Model = "12797525404",
                Speed = 40,
                DelayTime = 0,
                HeightOffset = 0,
                CanKill = true,
                BreakLights = true,
            }
            str23 = {}
            str23[1] = false
            str23[2] = 80
            tbl.FlickerLights = str23
            str23 = {}
            str23.Min = 1
            str23.Max = 1
            str23.WaitTime = 0.1
            tbl.Cycles = str23
            str23 = {}
            local tbl2 = {5, 15, 0.1, 1}
            str23[1] = true
            str23[2] = tbl2
            str23[3] = 10
            tbl.CamShake = str23
            str23 = {}
            local tbl3 = {
                Image1 = "rbxassetid://11394027278",
                Image2 = "rbxassetid://11395249153",
                Shake = true,
                Sound1 = {10483790459, {Volume = 0.5}},
                Sound2 = {10483837590, {Volume = 0.5}},
                Flashing = {true, Color3.fromRGB(48, 25, 52)},
                Tease = {Min = 1, Max = 1, false},
            }
            str23[1] = true
            str23[2] = tbl3
            tbl.Jumpscare = str23
            str23 = {}
            str23[1] = "You died to who you call Silence"
            str23[2] = "Stay as silent as possible when you suspect its coming, so you know when to hide!"
            str23[3] = "Its slow, but hard to hear"
            str23[4] = "so hide!"
            tbl.CustomDialog = str23
            local v9 = createEntity(tbl)
            str23 = game
            str23 = str23.ReplicatedStorage
            str23 = str23.CameraShaker
            local module = require(str23)
            str23 = workspace
            str23 = str23.CurrentCamera
            local v47 = module.new(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
            v9.Debug.OnEntitySpawned = function(arg) end
            v9.Debug.OnEntityDespawned = function(arg)
                if getgenv().death == false then
                    local env = getgenv()
                    env.Title = "Eyes Closed Ears open"
                    local env2 = getgenv()
                    env2.Description = "Stay silent or I wont be heard"
                    local env3 = getgenv()
                    env3.Reason = "Encounter Silence"
                    local env4 = getgenv()
                    env4.BadgeId = 2129524598
                    local env5 = getgenv()
                    env5.Category = 10
                    FireHardcoreAchievement()
                end
            end
            v9.Debug.OnEntityStartMoving = function(arg) end
            v9.Debug.OnEntityFinishedRebound = function(arg) end
            v9.Debug.OnDeath = function()
                local env = getgenv()
                env.death = true
            end
            library.runEntity(v9)
        end
    end
    getgenv2()
end)
spawn(function()
    local v
    function v()
        local num8, v8
        while true do
            num8 = 500
            if not wait(num8) then
                break
            end
            local library = loadFixedSpawner()
            num8 = library.createEntity
            v8 = {}
            v8.CustomName = "monster2"
            v8.Model = "11914816436"
            v8.Speed = 1500
            v8.DelayTime = 15
            v8.HeightOffset = 0.1
            v8.CanKill = false
            v8.KillRange = 50
            v8.BackwardsMovement = true
            v8.BreakLights = false
            v8.FlickerLights = {true, 0.5}
            v8.Cycles = {Min = 5, Max = 5, WaitTime = 0.4}
            v8.CamShake = {true, {3.5, 35, 0.1, 1.5}, 100}
            v8.Jumpscare = {
                true,
                {
                    Image1 = "rbxassetid://10483855823",
                    Image2 = "rbxassetid://10483999903",
                    Shake = true,
                    Sound1 = {10483790459, {Volume = 0.5}},
                    Sound2 = {10483837590, {Volume = 0.5}},
                    Flashing = {true, Color3.fromRGB(255, 255, 255)},
                    Tease = {Min = 1, Max = 3, true},
                },
            }
            v8.CustomDialog = {"You can", "put your", "custom death", "message here."}
            num8 = num8(v8)
            v8 = false
            num8.Debug.OnEntitySpawned = function()
                v8 = true
                spawn(function()
                    local children = workspace.monster2.monster2.BillboardGui:GetChildren()
                    while true do
                        if not wait(Random.new():NextInteger(0.5, 0.7)) then
                            break
                        end
                        if not v8 then
                            break
                        end
                        for _, child in pairs(children) do
                            child.Visible = false
                        end
                        children[math.random(1, #children)].Visible = true
                    end
                end)
            end
            num8.Debug.OnEntityDespawned = function()
                print("Entity has despawned:", num8)
                v8 = false
            end
            num8.Debug.OnEntityStartMoving = function()
                spawn(function()
                    local monster2
                    repeat
                        wait()
                        monster2 = workspace.monster2
                    until monster2
                    while true do
                        if not v8 then
                            break
                        end
                        wait(math.random(1, 5))
                        local track = workspace.monster2.monster2["windy" .. math.random(1, 4)]
                        track.RollOffMinDistance = 10
                        track.RollOffMaxDistance = 500
                        track:Play()
                        print("Played " .. workspace.monster2.monster2["windy" .. math.random(1, 4)].Name)
                    end
                end)
            end
            num8.Debug.OnEntityFinishedRebound = function()
                print("Entity has finished rebound:", num8)
            end
            num8.Debug.OnEntityEnteredRoom = function(arg)
                print("Entity:", num8, "has entered room:", arg)
            end
            num8.Debug.OnLookAtEntity = function() end
            num8.Debug.OnDeath = function()
                warn("Player has died.")
            end
            library.runEntity(num8)
        end
        v()
    end
end)
spawn(function()
    local getgenv2
    getgenv2 = getgenv
    getgenv2 = getgenv2()
    getgenv2.death = false
    function getgenv2()
        local num8, instance, track
        while true do
            num8 = 275
            wait(num8)
            local latestRoom = game.ReplicatedStorage.GameData.LatestRoom
            num8 = latestRoom
            local getPropertyChangedSignal = latestRoom.GetPropertyChangedSignal
            instance = "Value"
            local v8 = getPropertyChangedSignal(num8, instance)
            num8 = v8
            v8.Wait(num8)
            function DEATHMESSAGE(arg, arg2)
                spawn(function()
                    for i = 1, 50, 1 do
                        wait()
                        game:GetService("ReplicatedStorage").GameStats["Player_" .. game.Players.LocalPlayer.Name].Total.DeathCause.Value = arg2
                        debug.setupvalue(getconnections(game:GetService("ReplicatedStorage").RemotesFolder.DeathHint.OnClientEvent)[1].Function, 1, arg, "Blue")
                    end
                end)
            end
            local instance7 = workspace
            num8 = instance7
            local findFirstChild = instance7.FindFirstChild
            instance = "SeekMovingNewClone"
            local v9 = findFirstChild(num8, instance)
            do
                local skipped = false
                if not v9 then
                    local currentRooms = workspace.CurrentRooms
                    num8 = currentRooms
                    local findFirstChild2 = currentRooms.FindFirstChild
                    instance = "50"
                    if not findFirstChild2(num8, instance) then
                        skipped = true
                    end
                end
                if not skipped then
                    getgenv2()
                    return
                end
            end
            num8 = 0.01
            wait(num8)
            local localPlayer3 = game.Players.LocalPlayer
            num8 = workspace
            num8 = num8.CurrentCamera
            instance = localPlayer3.Character
            if not instance then
                instance = localPlayer3.CharacterAdded
                local v = instance
                instance = instance.Wait
                instance = instance(v)
            end
            local ReplicatedStorage = game:GetService("ReplicatedStorage")
            local v10, v47, v48, v49, v50, v52, v54, v57, v59, v62, v64, v67, v70, v73, v77, v79, v81, v83, v85, v87, v89, v91, v93, v95, v97
            v10, v47, v48, v49, v50, v52, v54, v57, v59, v62, v64, v67, v70, track, v73, v77, v79, v81, v83, v85, v87, v89, v91, v93, v95, v97 = game.ReplicatedStorage:WaitForChild("CameraShaker")
            local module = require(v10, v47, v48, v49, v50, v52, v54, v57, v59, v62, v64, v67, v70, track, v73, v77, v79, v81, v83, v85, v87, v89, v91, v93, v95, v97)
            local v11 = module.new(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
            v11:Start()
            local tbl = {}
            local v51, v53, v55, v58, v60, v63, v65, v68, v71, v74, v78, v80, v82, v84, v86, v88, v90, v92, v94, v96, v98
            v51, v53, v55, v58, v60, v63, v65, v68, v71, track, v74, v78, v80, v82, v84, v86, v88, v90, v92, v94, v96, v98 = game:GetService("Lighting")
            local model = Instance.new("Model", v51, v53, v55, v58, v60, v63, v65, v68, v71, track, v74, v78, v80, v82, v84, v86, v88, v90, v92, v94, v96, v98)
            local clone = str:Clone()
            local frostyNew = clone.FrostyNew
            local attachment = frostyNew.Attachment
            clone.Parent = workspace
            model:Destroy()
            for _, v in pairs(tbl) do
                spawn(function()
                    pcall(v)
                end)
            end
            local v56 = workspace.CurrentRooms[game:GetService("ReplicatedStorage").GameData.LatestRoom.Value]
            local v61 = frostyNew
            local v66 = #v56.Nodes:GetChildren() / 2
            local num9 = math.floor(v66)
            do
                local skipped = false
                if num9 == 0 then
                    v66 = v56.LightBase
                    if v66 then
                        skipped = true
                    end
                end
                if not skipped then
                    v66 = v56.Nodes[num9]
                end
            end
            local cframe = v66.CFrame
            track = 11
            frostyNew.CFrame = cframe + Vector3.new(0, track, 0)
            local colorCorrectionEffect = Instance.new("ColorCorrectionEffect")
            track = "Lighting"
            local service2 = game:GetService(track)
            colorCorrectionEffect.Parent = service2
            track = 1
            colorCorrectionEffect.TintColor = Color3.new(1, track, 1)
            colorCorrectionEffect.Enabled = false
            track = 3.6
            local v69 = v11:StartShake(track, 55, 5)
            attachment.face.Enabled = false
            attachment.BlackTrail.Enabled = false
            attachment.Heylois.Enabled = false
            attachment.smoke.Enabled = true
            attachment.BlackTrai3l.Enabled = true
            attachment.BlackTrai2l.Enabled = true
            v61.Part.ParticleEmitter.Enabled = false
            local staticEffect = v61["Static Effect"]
            track = staticEffect
            staticEffect.Play(track)
            track = 5
            wait(track)
            local staticEffect2 = v61["Static Effect"]
            track = staticEffect2
            staticEffect2.Play(track)
            local tweenService = game.TweenService
            track = tweenService
            local track2 = tweenService.Create(track, v61["Static Effect"], TweenInfo.new(2), {Pitch = 0})
            track = track2
            track2.Play(track)
            track = v69
            v69.StartFadeOut(track, 2.5)
            track = 2
            wait(track)
            track = v11
            local v72 = v11.StartShake(track, 2, 55, 25, nil, Vector3.new(5, 5, 5))
            track = game
            track = track.TweenService
            local v75 = track
            track = track.Create
            track = track(v75, colorCorrectionEffect, TweenInfo.new(7), {TintColor = Color3.new(0.00784314, 0.188235, 1)})
            local v76 = track
            track = track.Play
            track(v76)
            track = true
            spawn(function()
                while true do
                    if not wait(1) then
                        break
                    end
                    if not track then
                        break
                    end
                    local humanoid = instance:FindFirstChildOfClass("Humanoid")
                    if humanoid then
                        local lighter = instance:FindFirstChild("Lighter")
                        if lighter then
                            local effectsHolder = lighter:FindFirstChild("EffectsHolder")
                            if effectsHolder then
                                if effectsHolder.AttachOn:FindFirstChildWhichIsA("ParticleEmitter").Enabled == false then
                                    humanoid:TakeDamage(5)
                                end
                            end
                        else
                            humanoid:TakeDamage(5)
                        end
                    else
                        humanoid:TakeDamage(5)
                    end
                    if humanoid.Health < 10 then
                        DEATHMESSAGE({
                            "You died to who you call Frostbite...",
                            "He will spawn in the middle and start freezing the room.",
                            "Find something that has heat to keep you warm!",
                        }, "FrostBite")
                    end
                end
            end)
            colorCorrectionEffect.Enabled = true
            attachment.face.Enabled = true
            attachment.BlackTrail.Enabled = true
            attachment.Heylois.Enabled = true
            attachment.smoke.Enabled = true
            attachment.BlackTrai3l.Enabled = true
            attachment.BlackTrai2l.Enabled = true
            frostyNew.Part.ParticleEmitter.Enabled = true
            local function setFrostbiteAmbience(soundName)
                local ambience = v61:FindFirstChild(soundName)
                if ambience and ambience:IsA("Sound") then
                    if ambience.Volume <= 0 then
                        ambience.Volume = 1
                    end
                    ambience.Looped = true
                    ambience.TimePosition = 0
                    ambience:Play()
                    if not ambience.IsPlaying then
                        task.delay(0.25, function()
                            if ambience.Parent then
                                ambience:Play()
                            end
                        end)
                    end
                    return ambience
                end
                warn("[Hardcore] Frostbite is missing sound: " .. soundName)
                return nil
            end
            local frostbiteAmbience = setFrostbiteAmbience("Ambience")
            local frostbiteAmbienceFar = setFrostbiteAmbience("AmbienceFar")
            game:GetService("ReplicatedStorage").GameData.LatestRoom:GetPropertyChangedSignal("Value"):Wait()
            track = false
            v72:StartFadeOut(15)
            v69:StartFadeOut(1)
            local staticSound = v61:FindFirstChild("Static Effect")
            if staticSound and staticSound:IsA("Sound") then
                staticSound:Stop()
            end
            if frostbiteAmbience then frostbiteAmbience:Stop() end
            if frostbiteAmbienceFar then frostbiteAmbienceFar:Stop() end
            local sound = Instance.new("Sound", v61)
            local flangeSoundEffect = Instance.new("FlangeSoundEffect")
            local distortionSoundEffect = Instance.new("DistortionSoundEffect")
            local flangeSoundEffect2 = Instance.new("FlangeSoundEffect")
            FlangeSoundEffect3 = flangeSoundEffect2
            sound.Name = "ahhhhhh"
            sound.MaxDistance = 500
            sound.Pitch = 0.23999999463558197
            sound.PlaybackSpeed = 0.23999999463558197
            sound.RollOffMode = Enum.RollOffMode.InverseTapered
            sound.SoundId = "rbxassetid://6305809364"
            flangeSoundEffect.Parent = sound
            flangeSoundEffect.Rate = 0.75
            flangeSoundEffect.Depth = 1
            flangeSoundEffect.Mix = 0.7300000190734863
            distortionSoundEffect.Parent = sound
            distortionSoundEffect.Level = 0.9800000190734863
            FlangeSoundEffect3.Parent = sound
            FlangeSoundEffect3.Rate = 0.25
            FlangeSoundEffect3.Depth = 1
            FlangeSoundEffect3.Mix = 1
            sound:Play()
            attachment.face.Enabled = false
            attachment.BlackTrail.Enabled = false
            attachment.Heylois.Enabled = false
            attachment.smoke.Enabled = true
            attachment.BlackTrai3l.Enabled = true
            attachment.BlackTrai2l.Enabled = true
            v61.Part.ParticleEmitter.Enabled = false
            sound.Ended:Wait()
            attachment.BlackTrai3l.Enabled = false
            attachment.BlackTrai2l.Enabled = false
            attachment.smoke.Enabled = false
            wait(2)
            clone:Destroy()
            game.TweenService:Create(colorCorrectionEffect, TweenInfo.new(7), {TintColor = Color3.new(1, 1, 1)}):Play()
        end
    end
    HardcoreSpawnFrostbite = getgenv2
    getgenv2()
end)
function dread()
    local v, v8, new, instance, cframe
    v = game
    v = v.Lighting
    local v9 = v
    v = v.FindFirstChild
    v = v(v9, "Ambience_Dread")
    if not v then
        v = Instance
        v = v.new
        v = v("ColorCorrectionEffect", game.Lighting)
        v.Name = "Ambience_Dread"
    end
    function v(cframe2)
        local position = cframe2.Position
        local pos, v51 = workspace.CurrentCamera:WorldToViewportPoint(position)
        local v52 = v51 or position
        if v51 then
            v52 = 0 < pos.Z
        end
        local v53 = RaycastParams.new()
        v53.FilterType = Enum.RaycastFilterType.Blacklist
        v53.FilterDescendantsInstances = {cframe2}
        local v54 = workspace
        local v56 = v54
        local v55 = v54.Raycast(v56, cframe2.Position, game.Players.LocalPlayer.Character.UpperTorso.Position - cframe2.Position, v53)
        local v57 = v52 or v56
        if v52 then
            local instance8 = v55 or v57
            if v55 then
                instance8 = v55.Instance
            end
            local parent = instance8.Parent
            v57 = parent == game.Players.LocalPlayer.Character and parent
        end
        return v57
    end
    local num8 = 0
    v8 = game
    v8 = v8.ReplicatedStorage
    v8 = v8.CameraShaker
    local module = require(v8)
    v8 = workspace
    v8 = v8.CurrentCamera
    new = module.new
    instance = Enum
    instance = instance.RenderPriority
    instance = instance.Camera
    instance = instance.Value
    new = new(instance, function(arg)
        local camera = workspace.CurrentCamera
        if camera and camera.Parent and typeof(arg) == "CFrame" then
            pcall(function() camera.CFrame = camera.CFrame * arg end)
        end
    end)
    local v10 = new
    instance = new.Start
    instance(v10)
    local v11 = new
    instance = new.ShakeOnce
    cframe = 2
    instance(v11, cframe, 10, 1, 1)
    instance = str4
    local v47 = instance
    instance = instance.Clone
    instance = instance(v47)
    instance.Parent = workspace
    cframe = game
    local v48 = cframe
    cframe = cframe.GetService
    cframe = cframe(v48, "ReplicatedStorage")
    cframe = cframe.GameData
    cframe = cframe.LatestRoom
    cframe = cframe.Value
    local instance7 = workspace.CurrentRooms[cframe]
    cframe = instance.RushNew
    local num9 = 0
    local nodes = instance7:FindFirstChild("Nodes")
    if nodes then
        nodes = math.floor(#instance7.Nodes:GetChildren() / 2)
        num9 = nodes
    end
    do
        local skipped = false
        if num9 == 0 then
            nodes = instance7[instance7.Name]
            if nodes then
                skipped = true
            end
        end
        if not skipped then
            nodes = instance7.Nodes[num9]
        end
    end
    cframe.CFrame = nodes.CFrame + Vector3.new(0, 6, 0)
    game.Lighting.Ambience_Dread.Enabled = true
    game.Lighting.Ambience_Dread.Brightness = 0
    game.Lighting.Ambience_Dread.Contrast = 0
    game.Lighting.Ambience_Dread.Saturation = 0
    local tween = game:GetService("TweenService"):Create(game.Lighting.Ambience_Dread, TweenInfo.new(2), {Brightness = 0.1, Contrast = 0.2, Saturation = -0.7})
    tween:Play()
    local v49 = coroutine.wrap(function()
        while true do
            if v(cframe) then
                wait(1.5)
                game.Lighting.Ambience_Dread.Enabled = false
                local module2 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
                module2.stopcam = true
                local currentCamera = workspace.CurrentCamera
                local cframe2 = currentCamera.CFrame
                currentCamera.CameraType = Enum.CameraType.Scriptable
                local tween2 = game:GetService("TweenService"):Create(currentCamera, TweenInfo.new(0.2, Enum.EasingStyle.Sine, Enum.EasingDirection.In), {CFrame = CFrame.lookAt(cframe2.p, cframe.Position)})
                tween2:Play()
                wait(0.15)
                -- Dread kill sound fix: validate the template, parent it to SoundService,
                -- and clean it up after playback so it reliably plays and does not leak.
                local clone = instance5 and instance5:Clone()
                if clone and clone.SoundId ~= "" then
                    c = clone
                    clone.Name = "RIPOFFYOURSKIN"
                    clone.Parent = game:GetService("SoundService")
                    clone:Play()
                    clone.Ended:Connect(function()
                        clone:Destroy()
                    end)
                else
                    warn("[Hardcore] Dread kill sound is unavailable.")
                end
                tween2:Pause()
                for _, descendant in pairs(workspace:GetDescendants()) do
                    if descendant.ClassName == "ParticleEmitter" then
                        descendant.TimeScale = 0
                    end
                end
                wait(2)
                game.Lighting.MainColorCorrection.Brightness = -1
                game.Lighting.MainColorCorrection.Contrast = -4
                game.Lighting.MainColorCorrection.Saturation = -1
                for _, descendant in pairs(cframe:GetDescendants()) do
                    if descendant.Name == "PointLight" then
                        descendant:Destroy()
                    end
                end
                new:ShakeOnce(10, 100, 0.1, 1.0435464695476984E101)
                wait(1)
                local module3 = require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game)
                module3.stopcam = false
                module3.freemouse = false
                wait(0.4)
                loadstring(game:HttpGet("https://raw.githubusercontent.com/XAtomMaster339871/dkrsoilcfrkjghfhgrthngnrtuyghrtuhngur/main/erfz", true))()
                firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
                    "You died to X-60...",
                    "Its presence is summoned when the clock hits 12...",
                    "Do not observe it! You may lose your sanity!",
                }, "Blue")
                break
            end
            task.wait(0.5)
        end
    end)
    v49()
    local v50 = coroutine.wrap(function()
        game:GetService("ReplicatedStorage").GameData.LatestRoom.Changed:Wait()
        task.wait()
        game:GetService("ReplicatedStorage").GameData.LatestRoom.Changed:Wait()
        task.wait()
        game:GetService("ReplicatedStorage").GameData.LatestRoom.Changed:Wait()
        instance:Destroy()
        game.Lighting.Ambience_Dread.Enabled = false
    end)
    v50()
end
function a90()
    local v, jumpscare, require2, initiator, flag5, cam, num8, track
    v = game
    v = v.ReplicatedStorage
    v = v.CameraShaker
    local module = require(v)
    v = workspace
    v = v.CurrentCamera
    local v8 = module.new(Enum.RenderPriority.Camera.Value, function(arg)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg end)
                end
            end)
    v8:Start()
    local TweenService = game:GetService("TweenService")
    local localPlayer3 = game.Players.LocalPlayer
    local mainUI = game.Players.LocalPlayer.PlayerGui.MainUI
    jumpscare = mainUI.Jumpscare
    jumpscare = jumpscare.Jumpscare_A90
    local a902 = mainUI.Initiator.Main_Game.RemoteListener.Modules.A90
    require2 = require
    initiator = mainUI.Initiator
    initiator = initiator.Main_Game
    require2 = require2(initiator)
    initiator = true
    flag5 = false
    cam = require2.cam
    cam = cam.CFrame
    cam = cam.LookVector
    num8 = 0
    track = game
    track = track.SoundService
    track = track.Main
    track.Volume = 0
    track = jumpscare.Face
    track.Image = "http://www.roblox.com/asset/?id=12635832722"
    track = jumpscare.FaceAngry
    track.Image = "http://www.roblox.com/asset/?id=12635955412"
    track = a902.Spawn
    track.SoundGroup = nil
    track = a902.Hit
    track.SoundGroup = nil
    track = a902.Spawn
    local v9 = track
    track = track.Play
    track(v9)
    jumpscare.BackgroundTransparency = 1
    track = jumpscare.Face
    track.Visible = true
    track = jumpscare.FaceAngry
    track.Visible = false
    track = jumpscare.Static
    track.Visible = true
    track = jumpscare.Static2
    track.Visible = true
    track = jumpscare.Static
    track.ImageTransparency = 1
    track = jumpscare.Static2
    track.ImageTransparency = 1
    track = jumpscare.Face
    track.ImageColor3 = Color3.new(0, 0, 0)
    track = jumpscare.Face
    track.Rotation = Random.new():NextNumber(-5, 5)
    track = jumpscare.Face
    track.Position = UDim2.new(Random.new():NextNumber(10, 90) / 100, 0, Random.new():NextNumber(10, 90) / 100, 0)
    jumpscare.Visible = true
    track = task
    track = track.wait
    track(0.03)
    track = jumpscare.Face
    track.ImageColor3 = Color3.new(1, 1, 1)
    track = task
    track = track.wait
    track(0.28)
    jumpscare.BackgroundTransparency = 0
    track = jumpscare.Face
    track.Rotation = 0
    track = jumpscare.Face
    track.Position = UDim2.new(0.5, 0, 0.49, 0)
    track = task
    track = track.wait
    track(0.03)
    track = jumpscare.StopIcon
    track.Visible = true
    track = Color3
    track = track.new
    track = track(0, 0, 0)
    jumpscare.BackgroundColor3 = track
    jumpscare.BackgroundTransparency = 1
    track = jumpscare.Static
    track.ImageTransparency = 0.8
    track = jumpscare.Static2
    track.ImageTransparency = 0.8
    track = task
    track = track.delay
    track(0.2, function()
        jumpscare.StopIcon.Visible = false
        while true do
            if not initiator then
                break
            end
            local num9 = math.random(0, 1)
            local v10 = 100 + num8 * 0.5
            num8 = num8 + 15
            task.wait(0.03)
            jumpscare.Static.Position = UDim2.new(math.random(0, 100) / 100, 0, math.random(0, 100) / 100, 0)
            jumpscare.Static.Rotation = math.random(0, 1) * 180
            jumpscare.Static2.Position = UDim2.new(math.random(0, 100) / 100, 0, math.random(0, 100) / 100, 0)
            jumpscare.Static2.Rotation = math.random(0, 1) * 180
            jumpscare.Face.Position = UDim2.new(0.5, 0, 0.49, math.random(-1, 1))
            local faceAngry = jumpscare.FaceAngry
            local uDim2 = UDim2.new(0.5 + Random.new():NextNumber(-v10, v10) / 50000, 0, 0.49 + Random.new():NextNumber(-v10, v10) / 30000, math.random(-1, 1))
            faceAngry.Position = uDim2
            jumpscare.FaceAngry.Rotation = Random.new():NextNumber(-1, 1) * (num8 * 0.0015)
            jumpscare.FaceAngry.ImageColor3 = Color3.new(1, num9, num9)
            if not flag5 then
                if 0.4 < (cam - require2.cam.CFrame.LookVector).Magnitude then
                    flag5 = true
                elseif 0.4 < require2.hum.MoveDirection.Magnitude then
                    flag5 = true
                end
            end
        end
    end)
    track = task
    track = track.wait
    track(0.3)
    track = Color3
    track = track.new
    track = track(0, 0, 0)
    jumpscare.BackgroundColor3 = track
    jumpscare.BackgroundTransparency = 0
    track = jumpscare.Static
    track.ImageTransparency = 0
    track = jumpscare.Static2
    track.ImageTransparency = 0.5
    track = task
    track = track.wait
    track(0.03)
    track = jumpscare.Face
    track.ImageColor3 = Color3.new(1, 0, 0)
    track = task
    track = track.wait
    track(0.03)
    jumpscare.Visible = false
    track = task
    track = track.wait
    track(0.08)
    if flag5 then
        track = true
        jumpscare.Visible = true
        a902.Hit:Play()
        task.wait(0.03)
        jumpscare.Face.ImageColor3 = Color3.new(1, 1, 1)
        task.wait(0.03)
        jumpscare.BackgroundTransparency = 0
        jumpscare.Static.ImageTransparency = 0
        jumpscare.Static2.ImageTransparency = 0.5
        task.wait(0.067)
        jumpscare.FaceAngry.Size = UDim2.new(0.8, 0, 0.8, 0)
        jumpscare.FaceAngry.Rotation = 0
        jumpscare.FaceAngry.ImageTransparency = 0
        jumpscare.FaceAngry.ImageColor3 = Color3.new(1, 0, 0)
        jumpscare.FaceAngry.Visible = true
        task.wait(0.067)
        jumpscare.FaceAngry.ImageColor3 = Color3.new(1, 1, 1)
        jumpscare.Face.Visible = false
        task.wait(0.75)
        localPlayer3.Character.Humanoid.Health = localPlayer3.Character.Humanoid.Health - 70
        firesignal(game.ReplicatedStorage.RemotesFolder.DeathHint.OnClientEvent, {
            "You died to an entity called Cower...",
            "Its the same as A-90...",
            "React Fast and Dont Move a Muscle!",
        }, "Blue")
        task.wait(0.1)
        jumpscare.FaceAngry.Visible = false
        jumpscare.BackgroundColor3 = Color3.new(1, 1, 1)
        jumpscare.Static.ImageTransparency = 1
        jumpscare.Static2.ImageTransparency = 1
        task.wait(0.067)
        jumpscare.BackgroundColor3 = Color3.new(1, 0, 0)
        task.wait(0.067)
        jumpscare.BackgroundColor3 = Color3.new(0, 0, 0)
        task.wait(0.067)
        v8:ShakeOnce(25, 8, 0, 4)
        initiator = false
        task.wait(0.03)
        a902.Spawn:Stop()
        jumpscare.BackgroundTransparency = 1
        jumpscare.Static.ImageTransparency = 0.5
        jumpscare.Static2.ImageTransparency = 0.5
        TweenService:Create(jumpscare.Static, TweenInfo.new(20, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1}):Play()
        TweenService:Create(jumpscare.Static2, TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1}):Play()
        local v10 = Random.new():NextNumber(2, 3)
        jumpscare.FaceAngry.Rotation = Random.new():NextNumber(-3, 3)
        jumpscare.FaceAngry.Visible = true
        jumpscare.FaceAngry.ImageColor3 = Color3.new(1, 0, 0)
        jumpscare.FaceAngry.Size = UDim2.new(v10, 0, v10, 0)
        TweenService:Create(jumpscare.FaceAngry, TweenInfo.new(5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1}):Play()
        game.SoundService.Main.Volume = 0
        game.SoundService.Main.EqualizerSoundEffect.Enabled = true
        game.SoundService.Main.EqualizerSoundEffect.HighGain = -50
        game.SoundService.Main.EqualizerSoundEffect.LowGain = 10
        game.SoundService.Main.EqualizerSoundEffect.MidGain = -50
        local tween = TweenService:Create(game.SoundService.Main.EqualizerSoundEffect, TweenInfo.new(15, Enum.EasingStyle.Quint, Enum.EasingDirection.InOut), {LowGain = 0, HighGain = 0, MidGain = 0})
        tween:Play()
        TweenService:Create(game.SoundService.Main, TweenInfo.new(5, Enum.EasingStyle.Quint, Enum.EasingDirection.Out), {Volume = 1}):Play()
        task.spawn(function()
            while true do
                if not track then
                    break
                end
                local v11 = 100 + 0.1
                task.wait()
                jumpscare.Static.Position = UDim2.new(Random.new():NextNumber(0, v11) / 100, 0, Random.new():NextNumber(0, v11) / 100, 0)
                jumpscare.Static.Rotation = math.random(0, 1) * 180
                jumpscare.Static2.Position = UDim2.new(Random.new():NextNumber(0, v11) / 100, 0, Random.new():NextNumber(0, v11) / 100, 0)
                jumpscare.Static2.Rotation = math.random(0, 1) * 180
            end
        end)
        task.delay(20, function()
            track = false
            jumpscare.Visible = false
            jumpscare.BackgroundTransparency = 0
            jumpscare.Static.ImageTransparency = 1
            jumpscare.Static2.ImageTransparency = 1
        end)
    else
        track = a902.Spawn
        local v10 = track
        track = track.Stop
        track(v10)
        jumpscare.BackgroundTransparency = 1
        jumpscare.Visible = false
        track = v8.ShakeOnce
        track(v8, 5, 10, 0.1, 1)
        initiator = false
        track = game
        track = track.SoundService
        track = track.Main
        track.Volume = 1
    end
end
local v40 = coroutine.wrap(function()
    local v8, str23
    local v10 = game
    v8 = v10
    local getService = v10.GetService
    str23 = "TextChatService"
    local v11 = getService(v8, str23)
    v8 = game
    str23 = v8
    v8 = v8.GetService
    v8 = v8(str23, "Players")
    str23 = 0
    v11.OnIncomingMessage = function(label, arg)
        local player2
        player2 = "TextChatMessageProperties"
        local v47 = Instance.new(player2)
        player2 = label.TextSource
        if player2 then
            player2 = string
            player2 = player2.lower
            player2 = player2(label.Text)
            msg = player2
            player2 = "<font color='#FFFFFF'>[Player]</font> "
            player2 = player2 .. label.PrefixText
            v47.PrefixText = player2
            player2 = label.TextSource
            player2 = player2.UserId
            do
                local skipped = false
                if player2 ~= 530829101 then
                    player2 = label.TextSource
                    player2 = player2.UserId
                    if player2 ~= 7175833073 then
                        skipped = true
                    end
                end
                if not skipped then
                    player2 = "<font color='#F53930'>[Owner's Alt]</font> <font color='#F53930'>[OOoSkibidi]</font> "
                    player2 = player2 .. label.PrefixText
                    v47.PrefixText = player2
                end
            end
            player2 = label.TextSource
            player2 = player2.UserId
            if player2 == 2763394267 then
                player2 = "<font color='#a85232'>[Noonie]</font> <font color='#a85232'>[:pleading:]</font> "
                player2 = player2 .. label.PrefixText
                v47.PrefixText = player2
            end
            player2 = label.TextSource
            player2 = player2.UserId
            do
                local skipped = false
                if player2 == 2300945089 then
                    player2 = msg
                    do
                        local skipped2 = false
                        if player2 ~= "/subscribe" then
                            player2 = msg
                            if player2 ~= "/sub" then
                                skipped2 = true
                            end
                        end
                        if not skipped2 then
                            player2 = "<font color='#b71109'>https://www.youtube.com/@kardinhong</font>; "
                            player2 = player2 .. label.PrefixText
                            v47.PrefixText = player2
                            skipped = true
                        end
                    end
                    if not skipped then
                        player2 = "<font color='#b71109'>[Kardin]</font> <font color='#b71109'>[ lolcat is goat ]</font>  <font color='#b71109'>Jiggle Jiggle My Balls</font> "
                        player2 = player2 .. label.PrefixText
                        v47.PrefixText = player2
                    end
                end
            end
            player2 = label.TextSource
            player2 = player2.UserId
            if player2 == 4322541912 then
                player2 = "<font color='#6865FF'>[The Nostalgic Idiot]</font> <font color='#393B45'>[nostalgia]</font> "
                player2 = player2 .. label.PrefixText
                v47.PrefixText = player2
            end
            player2 = label.TextSource
            player2 = player2.UserId
            if player2 == 1520423590 then
                player2 = "<font color='#09B711'>[Ping]</font> <font color='#6E3F05'>[Founder Of Beans]</font> "
                player2 = player2 .. label.PrefixText
                v47.PrefixText = player2
            end
            player2 = label.TextSource
            player2 = player2.UserId
            if player2 == 3962633044 then
                player2 = "<font color='#e2bb6e'>[Gordon Freeman]</font> <font color='#e29b40'>Master of the Crowbar</font> "
                player2 = player2 .. label.PrefixText
                v47.PrefixText = player2
            end
            player2 = label.TextSource
            player2 = player2.UserId
            if player2 == 36592998 then
                player2 = "<font color='#09B711'>[Skid Exterminator]</font> <font color='#09B711'>[Very Cool Exterminator]</font> <font color='#09B711'>[La Skid Exterminator Cat V2]</font> "
                player2 = player2 .. label.PrefixText
                v47.PrefixText = player2
            end
            player2 = v8
            local v48 = player2
            player2 = player2.GetPlayerByUserId
            player2 = player2(v48, label.TextSource.UserId)
            if player2 == game.Players.LocalPlayer then
                str23 = str23 + 1
                if str23 == 2 then
                    str23 = 0
                    return v47
                end
            end
            local userId = label.TextSource.UserId
            do
                local skipped = false
                if userId ~= 4322541912 then
                    if label.TextSource.UserId ~= 3338249600 then
                        if label.TextSource.UserId ~= 530829101 then
                            if label.TextSource.UserId ~= 4332501203 then
                                if label.TextSource.UserId ~= 1520423590 then
                                    if label.TextSource.UserId ~= 2763394267 then
                                        if label.TextSource.UserId ~= 3659299888 then
                                            if label.TextSource.UserId ~= 3962633044 then
                                                if label.TextSource.UserId == 0 then
                                                    skipped = true
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
                if not skipped then
                    local commandRoutines = {
                        ["/rebound"] = SpawnReboundRoutine,
                        ["/reb"] = SpawnReboundRoutine,
                        ["/ripper"] = SpawnRipperRoutine,
                        ["/shocker"] = flag3,
                        ["/cease"] = flag4,
                        ["/frostbite"] = HardcoreSpawnFrostbite,
                    }
                    local routine = commandRoutines[msg]
                    if routine then
                        task.spawn(function()
                            local ok, err = pcall(routine)
                            if not ok then
                                warn("[Hardcore] Command " .. msg .. " failed: " .. tostring(err))
                            end
                        end)
                    end
                    if msg == "/die" then
                        local v = coroutine.wrap(function()
                            local sound = Instance.new("Sound")
                            sound.Parent = workspace
                            sound.SoundId = "rbxassetid://8509804480"
                            sound.PlayOnRemove = true
                            sound.Volume = 10
                            sound:Remove()
                        end)
                        v()
                    end
                    local msg2 = msg
                    do
                        if msg2 == "/60" or msg == "/a-60" then
                            coroutine.wrap(num6)()
                        end
                    end
                    local msg3 = msg
                    do
                        if msg3 == "/killyourself" or msg == "/ks" then
                            coroutine.wrap(function()
                                player2.Character.Humanoid.Health = 0
                            end)()
                        end
                    end
                    if msg == "/dread" then
                        coroutine.wrap(dread)()
                    end
                    local msg4 = msg
                    do
                        if msg4 == "/killplayers" or msg == "/kp" then
                            local v = coroutine.wrap(function()
                                DEATHMESSAGE({"You died to " .. player2.DisplayName}, player2.DisplayName)
                                game.Players.LocalPlayer.Character.Humanoid.Health = 0
                            end)
                            v()
                        end
                    end
                    local msg5 = msg
                    do
                        if msg5 == "/a-90" or msg == "/90" then
                            coroutine.wrap(a90)()
                        end
                    end
                    local msg6 = msg
                    do
                        if msg6 == "/200" or msg == "/a-200" or msg == "/a200" then
                            local v49 = coroutine.wrap(function()
                                local library = loadFixedSpawner()
                                v = library.createEntity
                                v9 = {}
                                v9.CustomName = "monster2"
                                v9.Model = "11914816436"
                                v9.Speed = 1500
                                v9.DelayTime = 1
                                v9.HeightOffset = 0.1
                                v9.CanKill = true
                                v9.KillRange = 50
                                v9.BackwardsMovement = true
                                v9.BreakLights = false
                                v9.FlickerLights = {true, 0.5}
                                v9.Cycles = {Min = 5, Max = 5, WaitTime = 0.4}
                                v9.CamShake = {true, {3.5, 35, 0.1, 1.5}, 100}
                                v9.Jumpscare = {
                                    true,
                                    {
                                        Image1 = "rbxassetid://10483855823",
                                        Image2 = "rbxassetid://10483999903",
                                        Shake = true,
                                        Sound1 = {10483790459, {Volume = 0.5}},
                                        Sound2 = {10483837590, {Volume = 0.5}},
                                        Flashing = {true, Color3.fromRGB(255, 255, 255)},
                                        Tease = {Min = 1, Max = 3, true},
                                    },
                                }
                                v9.CustomDialog = {"You can", "put your", "custom death", "message here."}
                                v = v(v9)
                                v9 = false
                                v.Debug.OnEntitySpawned = function()
                                    v9 = true
                                    spawn(function()
                                        local children = workspace.monster2.monster2.BillboardGui:GetChildren()
                                        while true do
                                            if not wait(Random.new():NextInteger(0.5, 0.7)) then
                                                break
                                            end
                                            if not v9 then
                                                break
                                            end
                                            for _, child in pairs(children) do
                                                child.Visible = false
                                            end
                                            children[math.random(1, #children)].Visible = true
                                        end
                                    end)
                                end
                                v.Debug.OnEntityDespawned = function()
                                    print("Entity has despawned:", v)
                                    v9 = false
                                end
                                v.Debug.OnEntityStartMoving = function()
                                    spawn(function()
                                        local monster2
                                        repeat
                                            wait()
                                            monster2 = workspace.monster2
                                        until monster2
                                        while true do
                                            if not v9 then
                                                break
                                            end
                                            wait(math.random(1, 5))
                                            local track = workspace.monster2.monster2["windy" .. math.random(1, 4)]
                                            track.RollOffMinDistance = 10
                                            track.RollOffMaxDistance = 500
                                            track:Play()
                                            print("Played " .. workspace.monster2.monster2["windy" .. math.random(1, 4)].Name)
                                        end
                                    end)
                                end
                                v.Debug.OnEntityFinishedRebound = function()
                                    print("Entity has finished rebound:", v)
                                end
                                v.Debug.OnEntityEnteredRoom = function(arg2)
                                    print("Entity:", v, "has entered room:", arg2)
                                end
                                v.Debug.OnLookAtEntity = function() end
                                v.Debug.OnDeath = function()
                                    warn("Player has died.")
                                end
                                library.runEntity(v)
                            end)
                            v49()
                        end
                    end
                    local msg7 = msg
                    do
                        if msg7 == "/trollface" or msg == "/troll" then
                            local v = coroutine.wrap(function()
                                local library = loadFixedSpawner()
                                local v9 = library.createEntity({
                                    CustomName = "Trollface",
                                    Model = "rbxassetid://12442908280",
                                    Speed = 150,
                                    DelayTime = 2,
                                    HeightOffset = 0,
                                    CanKill = false,
                                    KillRange = 50,
                                    BackwardsMovement = false,
                                    BreakLights = false,
                                    FlickerLights = {true, 1},
                                    Cycles = {Min = 1, Max = 4, WaitTime = 2},
                                    CamShake = {true, {3.5, 20, 0.1, 1}, 100},
                                    Jumpscare = {
                                        true,
                                        {
                                            Image1 = "rbxassetid://10483855823",
                                            Image2 = "rbxassetid://10483999903",
                                            Shake = true,
                                            Sound1 = {10483790459, {Volume = 0.5}},
                                            Sound2 = {10483837590, {Volume = 0.5}},
                                            Flashing = {true, Color3.fromRGB(255, 255, 255)},
                                            Tease = {Min = 1, Max = 3, true},
                                        },
                                    },
                                    CustomDialog = {"Trolled!!!!!!!", "Balls"},
                                })
                                library.runEntity(v9)
                            end)
                            v()
                        end
                    end
                    if msg ~= "/silence" then
                        if msg ~= "/sil" then
                            skipped = true
                        end
                    end
                    if not skipped then
                        local v9 = coroutine.wrap(function()
                            local library = loadFixedSpawner()
                            local createEntity = library.createEntity
                            local tbl = {
                                Model = "11535812658",
                                Speed = 40,
                                DelayTime = 0,
                                HeightOffset = 0,
                                CanKill = true,
                                BreakLights = true,
                            }
                            str24 = {}
                            str24[1] = false
                            str24[2] = 80
                            tbl.FlickerLights = str24
                            str24 = {}
                            str24.Min = 1
                            str24.Max = 1
                            str24.WaitTime = 0.1
                            tbl.Cycles = str24
                            str24 = {}
                            local tbl2 = {5, 15, 0.1, 1}
                            str24[1] = true
                            str24[2] = tbl2
                            str24[3] = 10
                            tbl.CamShake = str24
                            str24 = {}
                            local tbl3 = {
                                Image1 = "rbxassetid://11394027278",
                                Image2 = "rbxassetid://11395249153",
                                Shake = true,
                                Sound1 = {10483790459, {Volume = 0.5}},
                                Sound2 = {10483837590, {Volume = 0.5}},
                                Flashing = {true, Color3.fromRGB(48, 25, 52)},
                                Tease = {Min = 1, Max = 1, false},
                            }
                            str24[1] = true
                            str24[2] = tbl3
                            tbl.Jumpscare = str24
                            str24 = {}
                            str24[1] = "You died to who you call Silence"
                            str24[2] = "Stay as silent as possible when you suspect its coming, so you know when to hide!"
                            str24[3] = "Its slow, but hard to hear"
                            str24[4] = "so hide!"
                            tbl.CustomDialog = str24
                            local v50 = createEntity(tbl)
                            str24 = game
                            str24 = str24.ReplicatedStorage
                            str24 = str24.CameraShaker
                            local module = require(str24)
                            str24 = workspace
                            str24 = str24.CurrentCamera
                            local v53 = module.new(Enum.RenderPriority.Camera.Value, function(arg2)
                local camera = workspace.CurrentCamera
                if camera and camera.Parent and typeof(arg2) == "CFrame" then
                    pcall(function() camera.CFrame = camera.CFrame * arg2 end)
                end
            end)
                            v50.Debug.OnEntitySpawned = function(arg2) end
                            v50.Debug.OnEntityDespawned = function(arg2)
                                if getgenv().death == false then
                                    local env = getgenv()
                                    env.Title = "Eyes Closed Ears open"
                                    local env2 = getgenv()
                                    env2.Description = "Stay silent or I wont be heard"
                                    local env3 = getgenv()
                                    env3.Reason = "Encounter Silence"
                                    local env4 = getgenv()
                                    env4.BadgeId = 2129524598
                                    local env5 = getgenv()
                                    env5.Category = 10
                    FireHardcoreAchievement()
                                end
                            end
                            v50.Debug.OnEntityStartMoving = function(arg2) end
                            v50.Debug.OnEntityFinishedRebound = function(arg2) end
                            v50.Debug.OnDeath = function()
                                local env = getgenv()
                                env.death = true
                            end
                            library.runEntity(v50)
                        end)
                        v9()
                    end
                end
            end
        end
        return v47
    end
end)
v40()
local v41 = coroutine.wrap(function()
    while true do
        wait(math.random(90, 125))
        if not workspace:FindFirstChild("SeekMovingNewClone") then
            if not workspace.CurrentRooms:FindFirstChild("50") then
                if tick2 == true then
                    coroutine.wrap(a90)()
                end
            end
        end
    end
end)
v41()
local v42 = coroutine.wrap(function()
    while true do
        wait(185)
        if not workspace:FindFirstChild("SeekMovingNewClone") then
            if not workspace.CurrentRooms:FindFirstChild("50") then
                if tick2 == true then
                    coroutine.wrap(dread)()
                end
            end
        end
    end
end)
v42()
