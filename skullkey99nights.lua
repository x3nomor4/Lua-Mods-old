local place_id = 126509999114328
local party_placeid = 126371807511901

if game.PlaceId == place_id or game.PlaceId == party_placeid then

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local _Version = "Cyan-99 v1.t"

local Window = Rayfield:CreateWindow({
   Name = _Version,
   Icon = "shell", -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
   LoadingTitle = "Cyan Hubs",
   LoadingSubtitle = "by 4NTHOcyan",
   ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
   Theme = "DarkBlue", -- Check https://docs.sirius.menu/rayfield/configuration/themes

   ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

   DisableRayfieldPrompts = true,
   DisableBuildWarnings = true, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil, -- Create a custom folder for your hub/game
      FileName = "Big Hub"
   },

   Discord = {
      Enabled = true, -- Prompt the user to join your Discord server if their executor supports it
      Invite = "9vxK5cdGy4", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ ABCD would be ABCD
      RememberJoins = true -- Set this to false to make them join the Discord every time they load it up
   },

   KeySystem = false, -- Set this to true to use our key system
   KeySettings = {
      Title = "Untitled",
      Subtitle = "Key System",
      Note = "No method of obtaining the key is provided", -- Use this to tell the user how to get a key
      FileName = "Key", -- It is recommended to use something unique, as other scripts using Rayfield may overwrite your key file
      SaveKey = true, -- The user's key will be saved, but if you change the key, they will be unable to use your script
      GrabKeyFromSite = false, -- If this is true, set Key below to the RAW site you would like Rayfield to get the key from
      Key = {"Hello"} -- List of keys that the system will accept, can be RAW file links (pastebin, github, etc.) or simple strings ("hello", "key22")
   }
})

--// Local VARs
local items = workspace.Items

local player = game.Players.LocalPlayer
local charr = player.Character or player.CharacterAdded:Wait()
local HRP = charr:FindFirstChild("HumanoidRootPart")
local my_humanoid = charr:FindFirstChild("Humanoid")
local my_head = game.Players.LocalPlayer.Character.Head
local MyUserID = game.Players.LocalPlayer.UserId
local my_name = player.Name

local skull_podium_flag = false
local run_toggle_flag = false
local run_speed_flag = false
local jump_toggle_flag = false
local jump_power_flag = false
local auto_cgem_flag = false
local health_flag = false
local kill_flag = false
local chop_trees_flag = false
local always_day_flag = false
local insta_chest_flag = false
local temporal_flag = false
local diamonds_flag = false
local cultist_S_flag = false
local auto_SH_flag = false
local interface_flag = false
local fishing_flag = false
local taming_flag = false
local recycler_flag = false
local recycler_flag_s = false

--workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[4].TouchZone
--local jungle_key1 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[1].TouchZone
--local jungle_key2 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[2].TouchZone
--local jungle_key3 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[3].TouchZone
--local jungle_key4 = workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[4].TouchZone

local LIGHT = game:GetService("Lighting")

local workbench_loc = workspace.Map.Campground.CraftingBench.TouchZone -- .CFrame
local FIREZONE = workspace.Map.Campground.MainFire.InnerTouchZone
local stronghold_loc = workspace.Map.Landmarks
local anvil_loc = workspace.Map.Landmarks
local upg_hut = workspace.Map.Landmarks

local missing_kids_folder_loc = workspace.Map:WaitForChild("MissingKids"):GetAttributes()

--local jung_temp_stair = workspace.Map.Landmarks["Jungle Temple"].Functional.Stairwell.Moving["0"]
--local jung_fight_pit = workspace.Map.Landmarks:FindFirstChild("Jungle Fight Pit").Functional.ArenaLootZones:FindFirstChild("LootZone").Zone

local NPC_enemies = workspace.Characters

local damage_hash = "1_"..tostring(MyUserID)

local function queryBears()
    for _, b in ipairs(NPC_enemies:GetChildren()) do
        if b:IsA("Model") and b.Name == "Bear" then
            for _, h in pairs(b:GetChildren()) do
                if h:IsA("Part") and string.find(h.Name, "HumanoidRootPart") then
                    h.CanQuery = true
                end
                task.wait()
            end
        end
    end

end  

local function addFF()

    local forcefield_part = Instance.new("ForceField")

    forcefield_part.Parent = my_humanoid
    --forcefield_part.Size = Vector3.new(14,14,14)
    --forcefield_part.Position = my_humanoid.Position + Vector3.new(0,0,0)
    --forcefield_part.Anchored = true
    forcefield_part.Visible = true

end

Rayfield:Notify({
    Title = "Infrastructure:",
    Content = "Querying models and detecting NPCs, please wait...",
    Duration = 10,
    Image = 4483362458,
}) 

----------------------------------------
Rayfield:Notify({
    Title = "Welcome!",
    Content = "Thanks for using CyanHub by 4NTHOcyan",
    Duration = 12,
    Image = "file-heart",
})

Rayfield:Notify({
    Title = "Notice",
    Content = "Some features have changed. Join Discord for updates!",
    Duration = 16,
    Image = "file-heart",
})

local LibTab = Window:CreateTab("", "library")
local MainTab = Window:CreateTab("Main", "blend")
local BringTab = Window:CreateTab("Bring", "briefcase")
local MoveTab = Window:CreateTab("Teleport", "move")
local ExtrasTab = Window:CreateTab("Menus", "star")
local TreeTab = Window:CreateTab("Trees", "trees")

local ChestTab = Window:CreateTab("Chests", "package")
local SkullTab = Window:CreateTab("Skulls", "skull") 
local BaseTab = Window:CreateTab("Base", "baseline")
local UpdateTab = Window:CreateTab("UPD", 4483362458)
local CREDITS = Window:CreateTab("Credits", "users") -- Title, Image

--init hidden menus

local scr_bench_init_ = workspace.Map.Campground.CraftingBench.TouchZone.ProximityAttachment.ProximityInteraction
scr_bench_init_.HoldDuration = 0
scr_bench_init_.RequiresLineOfSight = false
task.wait()
fireproximityprompt(scr_bench_init_)
task.wait()

--// create Lib tab -- information & misc.

local libtab_locals = {
    libsection1 = "libsection1",
    welcomeLabel = "welcomeLabel",
    libsection12 = "libsection12",
    quest_att = "quest_att",
    q1Label = "q1Label",
    q2Label = "q2Label",
    q3Label = "q3Label",
    SHsection1 = "SHsection1",
    shady_salesman = "shady_salesman",
    SHtimerLabel = "SHtimerLabel",
    defBiomeLabel = "defBiomeLabel",
    defFlameLabel = "defFlameLabel",
    settings_sec = "settings_sec",
    windowKB = "windowKB",
    themesDropdown = "themesDropdown",
}

addFF() -- adding forcefield to player before information display

libtab_locals.libsection1 = LibTab:CreateSection("Hello!")

libtab_locals.welcomeLabel = LibTab:CreateLabel("Welcome "..player.DisplayName.."!", "activity")

libtab_locals.libsection12 = LibTab:CreateSection("Quests:")

libtab_locals.quest_att = player:GetAttributes()

for ident, questt in pairs(libtab_locals.quest_att) do
    --print(tostring(ident).." - "..tostring(questt))
    --ident = tostring(ident)
    --print(type(ident))
    --print(type(questt))
    if ident == "TrackedQuest1" then
        libtab_locals.q1Label = LibTab:CreateLabel(questt, "diamond") 
    end
    if ident == "TrackedQuest2" then
        libtab_locals.q2Label = LibTab:CreateLabel(questt, "diamond")
    end
    if ident == "TrackedQuest3" then
        libtab_locals.q3Label = LibTab:CreateLabel(questt, "diamond")
    end

end

-- tips and tricks

-- stronghold timer
libtab_locals.SHsection1 = LibTab:CreateSection("Misc:")

libtab_locals.shady_salesman = LibTab:CreateLabel("Sketchy Salesman: ❌", "ghost")
task.spawn(function()
    while true do
        if workspace.Characters:FindFirstChild("Sketchy Salesman") then

            libtab_locals.shady_salesman:Set("Sketchy Salesman: ✅", "ghost")
        else

            libtab_locals.shady_salesman:Set("Sketchy Salesman: ❌", "ghost")
        end
        task.wait(1.1111)
    end
end)

libtab_locals.SHtimerLabel = LibTab:CreateLabel("Stronghold: not found", "timer")
task.spawn(function()
    while true do
        if stronghold_loc:FindFirstChild("Stronghold") then

            local sh_display_time = workspace.Map.Landmarks.Stronghold:WaitForChild("Functional"):WaitForChild("Sign").SurfaceGui.Frame.Body.Text
            --print(sh_display_time)
            local formattedTime = string.format("Stronghold Time: %s", sh_display_time)
            libtab_locals.SHtimerLabel:Set(formattedTime, "timer")
            task.wait(0.5)

        end
        task.wait(0.5)
        --print("sh not found")
    end
end)

local world_attributes = workspace:GetAttributes()

for id, attr in pairs(world_attributes) do

    if id == "Biome" then

        libtab_locals.defBiomeLabel = LibTab:CreateLabel("Biome: "..attr, "globe")

    end
end

libtab_locals.defFlameLabel = LibTab:CreateLabel("Flame Event: waiting...", "globe")

task.spawn(function()
    while true do
        local upd_wrld_att = workspace:GetAttributes()
        for f_id, event in pairs(upd_wrld_att) do

            if f_id == "SelectedEvent" then
                libtab_locals.defFlameLabel:Set("Flame Event: "..event, "globe")
                task.wait(5.555)
            end

            task.wait(0.66)

        end
        task.wait(0.66)
        --print("flame not found")
    end
end)

libtab_locals.settings_sec = LibTab:CreateSection("Settings:")

libtab_locals.windowKB = LibTab:CreateKeybind({
    Name = "Window Visibile On/Off",
    CurrentKeybind = "K",
    HoldToInteract = false,
    Flag = "Keybind1", -- A flag is the identifier for the configuration file. Make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Keybind)
        if Rayfield:IsVisible(true) then
            Rayfield:SetVisibility(false)
        else
            Rayfield:SetVisibility(true)
        end
    -- The function that takes place when the keybind is pressed
    -- The variable (Keybind) is a boolean for whether the keybind is being held or not (HoldToInteract needs to be true)
    end,
})

libtab_locals.themesDropdown = LibTab:CreateDropdown({
    Name = "Select Theme",
    Options = {"Default", "Amethyst", "Bloom", "DarkBlue", "Green", "Light", "Ocean", "Serenity"},
    CurrentOption = {"DarkBlue"},
    MultipleOptions = false,
    Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)
        Window.ModifyTheme(Options[1])
    -- The function that takes place when the selected option is changed
    -- The variable (Options) is a table of strings for the current selected options
    end,
})

--local miscMoreLabel = LibTab:CreateLabel("More Coming Soon!", 0)

--// create main tab 

local maintab_locals = {
    mainsection1 = "mainsection1",
    SpeedSlider = "SpeedSlider",
    runToggle = "runToggle",
    JumpSlider = "JumpSlider",
    jumpToggle = "jumpToggle",
    HealthToggle = "HealthToggle",
    KILLToggle = "KILLToggle",
    DaylightToggle = "DaylightToggle",
    instaChestButton = "instaChestButton",
    autoskipnightButton = "autoskipnightButton",
    cultVolcanoToggle = "cultVolcanoToggle",
    autodiamondsButton = "autodiamondsButton",
    coinsButton = "coinsButton",
    autoSHButton = "autoSHButton",
    strongholdtablabel1 = "strongholdtablabel1",
    fishingToggle = "fishingToggle",
    tamingToggle = "tamingToggle",
}



maintab_locals.mainsection1 = MainTab:CreateSection("Player:")

local speed_index

maintab_locals.SpeedSlider = MainTab:CreateSlider({
        Name = "Speed",
        Range = {16, 200},
        Increment = 2,
        Suffix = "🏃‍♂️",
        CurrentValue = 16,
        Flag = "SpeedSlider1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(Value)

            --charr.Humanoid.WalkSpeed = Value
            speed_index = Value

        end,
})

maintab_locals.runToggle = MainTab:CreateToggle({
    Name = "Enable Speed",
    CurrentValue = false,
    Flag = "runToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        run_toggle_flag = Value

        if run_toggle_flag then

            Rayfield:Notify({
                Title = "Notification",
                Content = "Run Speed enabled",
                Duration = 6,
                Image = 4483362458,
            })

        end

        while run_toggle_flag do

            charr.Humanoid.WalkSpeed = speed_index
            task.wait(0.01)

            if run_toggle_flag == false then

                charr.Humanoid.WalkSpeed = 16

                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Run Speed disabled",
                    Duration = 6,
                    Image = 4483362458,
                })

            end

        end

    end,
})

local jump_index

maintab_locals.JumpSlider = MainTab:CreateSlider({
    Name = "Jump",
    Range = {7, 200},
    Increment = 4,
    Suffix = "",
    CurrentValue = 7,
    Flag = "JumpSlider1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
    
        jump_index = Value

    end,
})

maintab_locals.jumpToggle = MainTab:CreateToggle({
    Name = "Enable Jump",
    CurrentValue = false,
    Flag = "jumpToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        jump_toggle_flag = Value

        if jump_toggle_flag then

            Rayfield:Notify({
                Title = "Notification",
                Content = "Jump enabled",
                Duration = 6,
                Image = 4483362458,
            })

        end

        while jump_toggle_flag do

            charr.Humanoid.JumpHeight = jump_index
            charr.Humanoid.JumpPower = jump_index
            task.wait(0.01)

            if jump_toggle_flag == false then

                charr.Humanoid.JumpHeight = 6.5

                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Jump disabled",
                    Duration = 6,
                    Image = 4483362458,
                })

            end

        end

    end,
})

maintab_locals.HealthToggle = MainTab:CreateToggle({
    Name = "Invincible",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        health_flag = Value

        if health_flag then
            Rayfield:Notify({
                Title = "! IMPORTANT !",
                Content = "Invincibility is not usable. Workaround in progress!",
                Duration = 12,
                Image = 4483362458,
            })
            Rayfield:Notify({
                Title = "4NTHO is sorry D'x",
                Content = "The 99NITF devs have made our lives more difficult.",
                Duration = 8,
                Image = 4483362458,
            })
        end

        while health_flag do -- BROKEN BROKEN BROKEN BROKEN


            my_humanoid.Health = math.huge
            my_humanoid.maxHealth = math.huge
            my_humanoid.MaxHealth = math.huge

            if my_humanoid.Health <= 0 then

                my_humanoid.Health = math.huge
                my_humanoid.maxHealth = math.huge
                my_humanoid.MaxHealth = math.huge

            end


            task.wait(0.1)


            --    local args = {
	        --        -1/0
            --    }
            --    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("DamagePlayer"):FireServer(unpack(args))
            --
            --    task.wait(1.1)
        end
    end,
})

local mainsection22 = MainTab:CreateSection("World:")

local acceptable_weapons_table = {
    "Good Axe",
    "Old Axe",
    "Strong Axe",
    "Spear",
    "Chainsaw",
    "Infernal Sword",
    "Ice Sword",
    "Morningstar",
    "Flamethrower",
    "Poison Spear",
    "Poison Claws",
    "Obsidiron Hammer",
    "Scythe",
    "Vampire Scythe",
    "Katana",
    "Trident",
    "Laser Sword",
}

maintab_locals.KILLToggle = MainTab:CreateToggle({
    Name = "Kill Aura",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        kill_flag = Value

        if kill_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Kill Aura enabled, please wait...",
                Duration = 12.5,
                Image = 4483362458,
            })

            task.wait()
            pcall(queryBears)

            Rayfield:Notify({
                Title = "Notification",
                Content = "EQUIP A TOOL TO KILL (AXE, MORNINGSTAR, ETC.)",
                Duration = 12.5,
                Image = 4483362458,
            })

        end

        while kill_flag do
            local weap_name_ = workspace[my_name]:WaitForChild("ToolHandle"):WaitForChild("OriginalItem").Value
            --print("equipped "..tostring(weap_name_))
            if table.find(acceptable_weapons_table, tostring(weap_name_)) then
                local includeparams = OverlapParams.new()
                local excludeparams = OverlapParams.new()
                includeparams.FilterType = Enum.RaycastFilterType.Include
                includeparams.FilterDescendantsInstances = {NPC_enemies}
                --includeparams.CollisionGroup = "NPCs"
                excludeparams.FilterType = Enum.RaycastFilterType.Exclude
                excludeparams.FilterDescendantsInstances = {}
                excludeparams.MaxParts = 620 -- #original 220 ~ heartbeatkill #trial 620 
                local worldrootradius = workspace:GetPartBoundsInBox(HRP.CFrame, Vector3.new(180,60,180), includeparams, excludeparams)

                for _, v in pairs(worldrootradius) do
                    if v:IsA("Part") and v.Name == "HumanoidRootPart" or v.Name == "Head" then
                        --v.CanQuery = true
                        --print(v.Parent)
                        task.wait()

                        local args = {
                            v.Parent,
                            game.Players.LocalPlayer.Inventory:WaitForChild(tostring(weap_name_)),
                            damage_hash,
                            v.CFrame * CFrame.new(0,0,0)
                        }
                        game.ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(unpack(args))

                    end

                end
            else
                task.wait(0.01)
                continue
            end
            --print(worldrootradius)

            task.wait()
        end
    end,
})
local Label = MainTab:CreateLabel("Kill Aura uses your held weapon", "swords")
local createdatmos = false
maintab_locals.DaylightToggle = MainTab:CreateToggle({
    Name = "Night Vision",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value) 
    
        always_day_flag = Value

        if always_day_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Night Vision enabled",
                Duration = 10,
                Image = 4483362458,
            })

            for _, v in pairs(LIGHT:GetChildren()) do
                if v.ClassName == "Atmosphere" and string.find(v.Name, "Atmosphere") then
                    createdatmos = true
                end
            end

            if createdatmos == false then 
                local new_AS = Instance.new("Atmosphere")
                new_AS.Parent = game.Lighting
                new_AS.Density = 0
                new_AS.Color = Color3.new(255,255,255)
                new_AS.Decay = Color3.new(255,255,255)
            end


        end


        while always_day_flag do

            LIGHT.ClockTime = 14.5
            LIGHT.FogColor = Color3.new(139,139,139)
            LIGHT.FogEnd = 10000
            LIGHT.FogStart = 5000
            task.wait()

        end
    
    end,

})

maintab_locals.instaChestButton = MainTab:CreateToggle({
    Name = "Instant-Open Chests",
    CurrentValue = false,
    Callback = function(Value)

        insta_chest_flag = Value
        if insta_chest_flag then

            Rayfield:Notify({
                Title = "Notification",
                Content = "Instant-Open Chests enabled",
                Duration = 10,
                Image = 4483362458,
            })

        end

        while insta_chest_flag do
            for _, Chest in pairs(workspace.Items:GetChildren()) do

                if Chest.Name == "Item Chest" or Chest.Name == "Item Chest2" or Chest.Name == "Item Chest3" or Chest.Name == "Item Chest4" or Chest.Name == "Item Chest5" or Chest.Name == "Item Chest6" or Chest.Name == "Jungle Chest1" or Chest.Name == "Jungle Chest2" or Chest.Name == "Stronghold Diamond Chest" or Chest.Name == "Stone Chest1" or Chest.Name == "Stone Chest2" or Chest.Name == "Mossy Chest" or Chest.Name == "Obsidiron Chest" or Chest.Name == "Small Present" or Chest.Name == "Giant Present" then

                    for _, m in pairs(Chest:GetChildren()) do

                        if m:IsA("Part") and m.Name == "Main" then

                            if m:FindFirstChild("ProximityAttachment") then
                                local inner_prox = m.ProximityAttachment.ProximityInteraction
                                inner_prox.HoldDuration = 0
                            else
                                continue
                            end
                        else
                            continue
                        end

                    end

                end

            end
            task.wait(2.899)
        end
    end,
})

local temporal_activ = game:GetService("Players").LocalPlayer.PlayerGui.Interface.GemActivateMenu.Amount.Frame.BuyButton
local day_timer = game:GetService("Players").LocalPlayer.PlayerGui.Interface.TopRight.Frame.SunDial.RealTimer
local sun_pic = game:GetService("Players").LocalPlayer.PlayerGui.Interface.TopRight.Frame.SunDial.RainLabel.Image
local day_tell = game:GetService("Lighting").Brightness -- 2.5 for night, 1 for day

maintab_locals.autoskipnightButton = MainTab:CreateToggle({
    Name = "Auto-Skip Nights",
    CurrentValue = false,
    Callback = function(Value) 
    
        temporal_flag = Value

        if temporal_flag then

            Rayfield:Notify({
                Title = "Notification",
                Content = "Auto-Skip Nights enabled",
                Duration = 10,
                Image = 4483362458,
            })

        end

        while temporal_flag do
            task.wait(0.25)
            if day_timer.Text == "1:30" then
                print("con met")
                if game:GetService("Players").LocalPlayer.PlayerGui.Interface.TopRight.Frame.SunDial.RainLabel.Image == "rbxassetid://71043129916600" then

                    local args = {
	                    workspace.Structures:FindFirstChild("Temporal Accelerometer")
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestActivateNightSkipMachine"):FireServer(unpack(args))
                end
            else
                continue
            end
            task.wait(0.25)
        end
    
    end,

})

maintab_locals.cultVolcanoToggle = MainTab:CreateToggle({
    Name = "Auto Sacrifice 🌋",
    CurrentValue = false,
    Flag = "cultToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        cultist_S_flag = Value

        if cultist_S_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Auto Sacrifice enabled",
                Duration = 10,
                Image = 4483362458,
            })

            --festivecultToggle:Set(false)
        end

        while cultist_S_flag do

            task.wait(0.15)
            if workspace.Map.Landmarks.Volcano.Functional:FindFirstChild("Lava") then


                for _, cult in pairs(workspace.Items:GetChildren()) do
                    if cult.Name == "Cultist" or cult.Name == "Crossbow Cultist" then
                        local args = {
	                        cult,
	                        workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Volcano"):WaitForChild("Functional"):WaitForChild("Lava")
                        }
                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestLavaBurnItem"):InvokeServer(unpack(args))

                    end

                end

            else
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "No Lava detected!",
                    Duration = 10,
                    Image = 4483362458,
                })
                task.wait(4.5)
            end
            task.wait(0.25)

        end
    end,
})

-- workspace.Map.Landmarks.Stronghold.Functional.Sign.SurfaceGui.Frame.Body.Text

maintab_locals.autodiamondsButton = MainTab:CreateToggle({
    Name = "Auto Pick up Diamonds",
    CurrentValue = false,
    Callback = function(Value) 
        diamonds_flag = Value

        if diamonds_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Auto Pick up Diamonds enabled",
                Duration = 10,
                Image = 4483362458,
            })
        end

        while diamonds_flag do
            task.wait(0.5)

            for _, d in pairs(workspace.Items:GetChildren()) do
                if d.Name == "Diamond" then
                    local args = {
                        d,
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeDiamonds"):FireServer(unpack(args))
                end
                task.wait()
            end
            task.wait()
        end
    end,

})

maintab_locals.coinsButton = MainTab:CreateButton({
    Name = "Collect All Coins",
    Callback = function()
        Rayfield:Notify({
            Title = "Notification",
            Content = "Collecting all Coins",
            Duration = 10,
            Image = 4483362458,
        })
        task.wait()
        for _, coins in pairs(workspace.Items:GetChildren()) do
            if coins.Name == "Coin Stack" then
                local args = {
                    coins
                    }
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestCollectCoints"):InvokeServer(unpack(args))
            end
            task.wait()
        end
        task.wait()


    end,
})

maintab_locals.autoSHButton = MainTab:CreateToggle({ -- workspace.Map.Landmarks.Stronghold.Functional.FinalGate.Main CFrame Y changes when done **
    Name = "Auto Stronghold",
    CurrentValue = false,
    Callback = function(Value) 
        auto_SH_flag = Value

        if auto_SH_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Auto Stronghold enabled",
                Duration = 10,
                Image = 4483362458,
            })
        end

        while auto_SH_flag do
            task.wait()
            if stronghold_loc:FindFirstChild("Stronghold") then

                local internal_time = workspace.Map.Landmarks.Stronghold.Functional.Sign.SurfaceGui.Frame.Body.Text

                if internal_time == "00s" then
                    local init_sh = false
                    local done_sh = false
                    for i=1, 4 do
                        HRP.CFrame = workspace.Map.Landmarks.Stronghold.Functional.EnemyWaves12.Wave1.TriggerZone.CFrame * CFrame.new(0,13,0)
                        task.wait(6.5)
                        --task.wait()
                        HRP.CFrame = workspace.Map.Landmarks.Stronghold.Functional.EnemyWaves12.Wave1.TriggerZone.CFrame * CFrame.new(0,26,0)
                        task.wait(4)
                    end
                    repeat
                        --task.wait(6.5)
                        --HRP.CFrame = workspace.Map.Landmarks.Stronghold.Functional.EnemyWaves12.Wave1.TriggerZone.CFrame * CFrame.new(0,13,0)
                        task.wait(4)
                        --HRP.CFrame = workspace.Map.Landmarks.Stronghold.Functional.EnemyWaves12.Wave1.TriggerZone.CFrame * CFrame.new(0,26,0)
                        if workspace.Map.Landmarks.Stronghold.Functional.Braziers.Brazier.Main.FireAttach.Fire.Enabled == false then

                            local temporary_camera_obj = workspace.Camera
                            temporary_camera_obj.CameraType = Enum.CameraType.Scriptable
                            task.wait()
                            temporary_camera_obj.CFrame = workspace.Items["Stronghold Diamond Chest"].Platform.CFrame * CFrame.new(0,11,0,0.999961853, -0.0085936822, 0.00151530001, 0, 0.173648357, 0.98480773, -0.00872625411, -0.984770179, 0.173641771)

                            HRP.CFrame = workspace.Items["Stronghold Diamond Chest"].Platform.CFrame * CFrame.new(0,6,0)
                            task.wait()

                            local d_chest_prox = workspace.Items["Stronghold Diamond Chest"].Main.ProximityAttachment.ProximityInteraction
                            task.wait()
                            d_chest_prox.RequiresLineOfSight = false
                            task.wait(1)
                            fireproximityprompt(d_chest_prox)

                            task.wait(1)

                            for _, d in pairs(workspace.Items:GetChildren()) do
                                if d.Name == "Diamond" then
                                    local args = {
                                        d,
                                    }
                                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestTakeDiamonds"):FireServer(unpack(args))
                                end
                            end
                            task.wait(1)
                            temporary_camera_obj.CameraType = Enum.CameraType.Custom
                            task.wait()
                            HRP.CFrame = FIREZONE.CFrame * CFrame.new(0,6,0)
                            task.wait()
                            done_sh = true
                        end
                        task.wait()
                    until done_sh
                    
                    if done_sh then
                         
                        task.wait(600)
                        done_sh = false
                        --doing_sh = false
                    end
                    task.wait(1)

                end
                task.wait()

            else
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "No Stronghold Detected!",
                    Duration = 10,
                    Image = 4483362458,
                })
            end
            task.wait()
            
        end

    end,
})

maintab_locals.strongholdtablabel1 = MainTab:CreateLabel("Not recommended without Invincibility", "forward")

local fishSuccessArea = game:GetService("Players").LocalPlayer.PlayerGui.Interface.FishingCatchFrame.TimingBar.SuccessArea

local UICorner_F = Instance.new("UICorner",fishSuccessArea)
UICorner_F.CornerRadius = UDim.new(0, 20)

maintab_locals.fishingToggle = MainTab:CreateToggle({
    Name = "Easy Fishing 🎣",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        fishing_flag = Value

        if fishing_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Easy Fishing enabled",
                Duration = 10,
                Image = 4483362458,
            })
        end

        while fishing_flag do

            task.wait()
            fishSuccessArea.Position = UDim2.new(0.5, 0, 1.19999996e-07, 0)
            fishSuccessArea.Size = UDim2.new(1, 0, 1, 0)
            task.wait()

        end

    end,
})

local tamingsuccessArea = game:GetService("Players").LocalPlayer.PlayerGui.Interface.TamingFluteFrame.TimingBar.SuccessArea
local UICorner_T = Instance.new("UICorner",tamingsuccessArea)
UICorner_T.CornerRadius = UDim.new(0, 20)

maintab_locals.tamingToggle = MainTab:CreateToggle({
    Name = "Easy Taming 🐾",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        taming_flag = Value

        if taming_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Easy Taming enabled",
                Duration = 10,
                Image = 4483362458,
            })
        end

        while taming_flag do

            task.wait()
            tamingsuccessArea.Position = UDim2.new(0.5, 0, 0, 0)
            tamingsuccessArea.Size = UDim2.new(1, 0, 1, 0)
            task.wait()

        end

    end,
})

--


--// Create Move teleport Tab

local movesection1 = MoveTab:CreateSection("Teleport to:")

local CampButton = MoveTab:CreateButton({
    Name = "Camp",
    Callback = function()

        HRP.CFrame = FIREZONE.CFrame * CFrame.new(0,6,0)   

    end,
})

local volcanobutton = MoveTab:CreateButton({
    Name = "Volcano Sacrifice",
    Callback = function()
        if workspace.Map.Landmarks:FindFirstChild("Volcano") then
            HRP.CFrame = workspace.Map.Landmarks.Volcano.Functional.Sacrifice.Altar.Platform.CFrame * CFrame.new(0,10,0)
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Volcano detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end

    end,
})

local TempleButton = MoveTab:CreateButton({
    Name = "Jungle Temple",
    Callback = function()
        if workspace.Map.Landmarks:FindFirstChild("Jungle Temple") then

            HRP.CFrame = workspace.Map.Landmarks["Jungle Temple"].Functional.Stairwell.Moving["0"].CFrame * CFrame.new(0,6,0)   
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Jungle Temple detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local fightpitButton = MoveTab:CreateButton({
    Name = "Jungle Fight Pit",
    Callback = function()
        if workspace.Map.Landmarks:FindFirstChild("Jungle Fight Pit") then

            HRP.CFrame = workspace.Map.Landmarks:FindFirstChild("Jungle Fight Pit").Functional.ArenaLootZones:FindFirstChild("LootZone").Zone.CFrame * CFrame.new(0,16,0)
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Fight Pit detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local SHButton = MoveTab:CreateButton({
    Name = "Stronghold",
    Callback = function()
        if stronghold_loc:FindFirstChild("Stronghold") then
            if stronghold_loc.Stronghold.Building.Exterior:GetChildren()[12]:FindFirstChild("Model") then
                HRP.CFrame = stronghold_loc.Stronghold.Building.Exterior:GetChildren()[12].Model:GetChildren()[2].CFrame * CFrame.new(0,6,0)
            else
                Rayfield:Notify({
                Title = "Notification",
                Content = "No Stronghold detected!",
                Duration = 10,
                Image = 4483362458,
            })
            end
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Stronghold detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local ShadysalesmanButton = MoveTab:CreateButton({
    Name = "Sketchy Salesman",
    Callback = function()

        if workspace.Characters:FindFirstChild("Sketchy Salesman") then
            task.wait()
            HRP.CFrame = workspace.Characters:FindFirstChild("Sketchy Salesman"):FindFirstChild("Head").CFrame * CFrame.new(0,6,0)
        
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Salesman detected",
                Duration = 10,
                Image = 4483362458,
            })
        end

    end,
})

local SHDCButton = MoveTab:CreateButton({
    Name = "Stronghold - Diamond Chest",
    Callback = function()
        if workspace.Items:FindFirstChild("Stronghold Diamond Chest") then
            if workspace.Items["Stronghold Diamond Chest"]:FindFirstChild("Platform") then
                HRP.CFrame = workspace.Items["Stronghold Diamond Chest"].Platform.CFrame * CFrame.new(0,6,0)
            
            else
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "No Diamond Chest detected!",
                    Duration = 10,
                    Image = 4483362458,
                })
            end
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Diamond Chest detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local function anv_func()

    if workspace.Map.Landmarks:FindFirstChild("ToolWorkshopMeteorShower") then
        HRP.CFrame = CFrame.new(anvil_loc.ToolWorkshopMeteorShower.Functional.ToolBench.Main.CFrame.Position + Vector3.new(-8,8,0)) 
    elseif workspace.Map.Landmarks:FindFirstChild("ToolWorkshop") then
        HRP.CFrame = anvil_loc.ToolWorkshop.Functional.ToolBench.Main.CFrame * CFrame.new(-8,8,0)
    end


end

local AnvButton = MoveTab:CreateButton({
    Name = "Anvil",
    Callback = function()

        local success, error = pcall(anv_func)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Anvil Type detected!",
                Duration = 10,
                Image = 4483362458,
            })

            print(error)
        end

    end,
})

local FairyButton = MoveTab:CreateButton({
    Name = "Fairy House",
    Callback = function()
        if workspace.Map.Landmarks:FindFirstChild("Fairy House") then
            local qFpart = workspace.Map.Landmarks["Fairy House"].Main
            qFpart.CanQuery = true
            HRP.CFrame = CFrame.new(qFpart.CFrame.Position + Vector3.new(-10,28,-10))
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Fairy House detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local CaravanButton = MoveTab:CreateButton({
    Name = "Furniture Caravan",
    Callback = function()
        if workspace.Characters:FindFirstChild("HorseAndCaravan") then
            HRP.CFrame = CFrame.new(workspace.Characters.HorseAndCaravan.Torso.TorsoMain.CFrame.Position + Vector3.new(0,28,0))
        else
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Furniture Caravan detected!",
                Duration = 10,
                Image = 4483362458,
            })
        end
    end,
})

local function upgHut_func()

    if workspace.Map.Landmarks:FindFirstChild("ToolSmith") then
        HRP.CFrame = CFrame.new(upg_hut.ToolSmith["Tool Trader"].Head.CFrame.Position + Vector3.new(0,8,0)) 
    elseif workspace.Map.Landmarks:FindFirstChild("ToolWorkshop") then
        HRP.CFrame = upg_hut.ToolSmith["Tool Trader"].Head.CFrame * CFrame.new(0,8,0)
    end


end

local UpgButton = MoveTab:CreateButton({
    Name = "Upgrades",
    Callback = function()

        local success, error = pcall(upgHut_func)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Toolsmith detected!",
                Duration = 10,
                Image = 4483362458,
            })

            print(error)
        end
    end,
})

local function cave1_func()

    if workspace.Map.Landmarks:FindFirstChild("Cave Entrance1") then
        HRP.CFrame = CFrame.new(workspace.Map.Landmarks["Cave Entrance1"].Main.CFrame.Position + Vector3.new(0,20,0)) 
    elseif workspace.Map.Landmarks:FindFirstChild("ToolWorkshop") then
        HRP.CFrame = workspace.Map.Landmarks["Cave Entrance1"].Main.CFrame * CFrame.new(0,20,0)
    end


end

local Cave1Button = MoveTab:CreateButton({
    Name = "Cave Entrance",
    Callback = function()

        local success, error = pcall(cave1_func)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "No Cave Entrance detected!",
                Duration = 10,
                Image = 4483362458,
            })

            print(error)
        end
    end,
})

local waypontsection = MoveTab:CreateSection("Custom Waypoints:") --// Waypoints


local HRP_table = {
    HRP0 = "nil",
    HRP1 = "nil",
    HRP2 = "nil",
    HRP3 = "nil",
}

local travelwaypointButton1 = MoveTab:CreateButton({
    Name = "[1] Not Ready!",
    Callback = function()
        for key, value in pairs(HRP_table) do
            if key == "HRP1" then
                if value == "nil" then
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "No waypoint set!",
                        Duration = 10,
                        Image = 4483362458,
                    })

                else
                    HRP.CFrame = value
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "Going to Waypoint 1",
                        Duration = 10,
                        Image = 4483362458,
                    })
                end
                
            end
        end

    end,
})

local setwaypointButton1 = MoveTab:CreateButton({
    Name = "[1] Store Waypoint",
    Callback = function()
        local set_hrp_cord = HRP.CFrame
        HRP_table["HRP1"] = set_hrp_cord

        travelwaypointButton1:Set("⏩ Waypoint 1")
    end,
})

local travelwaypointButton2 = MoveTab:CreateButton({
    Name = "[2] Not Ready!",
    Callback = function()
        for key, value in pairs(HRP_table) do
            if key == "HRP2" then
                if value == "nil" then
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "No waypoint set!",
                        Duration = 10,
                        Image = 4483362458,
                    })

                else
                    HRP.CFrame = value
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "Going to Waypoint 2",
                        Duration = 10,
                        Image = 4483362458,
                    })
                end
                
            end
        end

    end,
})

local setwaypointButton2 = MoveTab:CreateButton({
    Name = "[2] Store Waypoint",
    Callback = function()
        local set_hrp_cord = HRP.CFrame
        HRP_table["HRP2"] = set_hrp_cord

        travelwaypointButton2:Set("⏩ Waypoint 2")
    end,
})

local travelwaypointButton3 = MoveTab:CreateButton({
    Name = "[3] Not Ready!",
    Callback = function()
        for key, value in pairs(HRP_table) do
            if key == "HRP3" then
                if value == "nil" then
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "No waypoint set!",
                        Duration = 10,
                        Image = 4483362458,
                    })

                else
                    HRP.CFrame = value
                    Rayfield:Notify({
                        Title = "Notification",
                        Content = "Going to Waypoint 3",
                        Duration = 10,
                        Image = 4483362458,
                    })
                end
                
            end
        end

    end,
})

local setwaypointButton3 = MoveTab:CreateButton({
    Name = "[3] Store Waypoint",
    Callback = function()
        local set_hrp_cord = HRP.CFrame
        HRP_table["HRP3"] = set_hrp_cord

        travelwaypointButton3:Set("⏩ Waypoint 3")
    end,
})


local movesection2 = MoveTab:CreateSection("Lost Children:") --// CHILDREN

local function kid1_loc()
    local kid_1_found = false
    if workspace.Characters:FindFirstChild("Lost Child") then
            
        --local distance1kid = (workspace.Characters["Lost Child"].Head.CFrame.Position - workspace.Map.Campground.Scrapper:GetChildren()[8].Position).Magnitude

        HRP.CFrame = CFrame.new(workspace.Characters["Lost Child"].Head.CFrame.Position + Vector3.new(0,4,0))

    else

        for _, v in pairs(missing_kids_folder_loc) do

            if _ == "DinoKid" then
                HRP.CFrame = CFrame.new(v) * CFrame.new(0,-14,0)
            end

        end
    end
end

local Kid1Button = MoveTab:CreateButton({
    Name = "Dino Kid",
    Callback = function()
        local success, error = pcall(kid1_loc)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Child not located",
                Duration = 10,
                Image = 4483362458,
            })

            print(error)
        end
    end,
})

local function kid2_loc()
    local kid_2_found = false
    if workspace.Characters:FindFirstChild("Lost Child2") then
            
        --local distance1kid = (workspace.Characters["Lost Child2"].Head.CFrame.Position - workspace.Map.Campground.Scrapper:GetChildren()[8].Position).Magnitude

        HRP.CFrame = CFrame.new(workspace.Characters["Lost Child2"].Head.CFrame.Position + Vector3.new(0,4,0))

    else

        for _, v in pairs(missing_kids_folder_loc) do

            if _ == "SquidKid" then
                HRP.CFrame = CFrame.new(v) * CFrame.new(0,-14,0)
            end

        end
    end
end

local Kid2Button = MoveTab:CreateButton({
    Name = "Squid Kid",
    Callback = function()
        local success, error = pcall(kid2_loc)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Child not located, explore the map more",
                Duration = 10,
                Image = 4483362458,
            })

            print(error)
        end
    end,
})

local function kid3_loc()
    local kid_3_found = false
    if workspace.Characters:FindFirstChild("Lost Child3") then
            
        --local distance1kid = (workspace.Characters["Lost Child3"].Head.CFrame.Position - workspace.Map.Campground.Scrapper:GetChildren()[8].Position).Magnitude
        HRP.CFrame = CFrame.new(workspace.Characters["Lost Child3"].Head.CFrame.Position + Vector3.new(0,4,0))

    else

        for _, v in pairs(missing_kids_folder_loc) do

            if _ == "KrakenKid" then
                HRP.CFrame = CFrame.new(v) * CFrame.new(0,-16,0)
            end

        end
    end
end

local Kid3Button = MoveTab:CreateButton({
    Name = "Kraken Kid",
    Callback = function()
        local success, error = pcall(kid3_loc)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Child not located, explore the map more",
                Duration = 10,
                Image = 4483362458,
            })
        end 
    end,
})

local function kid4_loc()
    local kid_4_found = false
    if workspace.Characters:FindFirstChild("Lost Child4") then
            
        --local distance1kid = (workspace.Characters["Lost Child4"].Head.CFrame.Position - workspace.Map.Campground.Scrapper:GetChildren()[8].Position).Magnitude
        HRP.CFrame = CFrame.new(workspace.Characters["Lost Child4"].Head.CFrame.Position + Vector3.new(0,4,0))

    else

        for _, v in pairs(missing_kids_folder_loc) do

            if _ == "KoalaKid" then
                HRP.CFrame = CFrame.new(v) * CFrame.new(0,-15,0)
            end

        end
    end
end

local Kid4Button = MoveTab:CreateButton({
    Name = "Koala Kid",
    Callback = function()
        local success, error = pcall(kid4_loc)

        if not success then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Child not located, explore the map more",
                Duration = 10,
                Image = 4483362458,
            })
        end    

    end,
})


--// Trees tab create

local chopToggle = TreeTab:CreateToggle({
    Name = "Tree Chop Aura",
    CurrentValue = false,
    Flag = "treeToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        chop_trees_flag = Value

        if chop_trees_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Tree Chop Aura enabled",
                Duration = 8,
                Image = 4483362458,
            })
        end

        while chop_trees_flag do
            local includeparams = OverlapParams.new()
            local excludeparams = OverlapParams.new()
            includeparams.FilterType = Enum.RaycastFilterType.Include
            includeparams.FilterDescendantsInstances = {workspace.Map.Foliage}
            excludeparams.FilterType = Enum.RaycastFilterType.Exclude
            excludeparams.FilterDescendantsInstances = {NPC_enemies}
            local worldrootradiustrees = workspace:GetPartBoundsInBox(HRP.CFrame, Vector3.new(200,60,200), includeparams, excludeparams)

            for _, foliage in pairs(worldrootradiustrees) do
                --print(foliage)
                if foliage.Name == "Trunk" then
                    --print(foliage.Name)
                    
                    if not foliage.Parent then break end

                        for _, tool in pairs(game:GetService("Players").LocalPlayer.Inventory:GetChildren()) do

                            if string.find(tool.Name, "Old Axe") then

                                local args = {
                                    foliage.Parent,
                                    game.Players.LocalPlayer.Inventory:WaitForChild("Old Axe"),
                                    damage_hash,
                                    CFrame.new(foliage.Parent:GetPivot().Position + Vector3.new(-5,-3,-6))
                                }
                                game.ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(unpack(args))

                            elseif string.find(tool.Name, "Good Axe") then


                                local args = {
                                    foliage.Parent,
                                    game.Players.LocalPlayer.Inventory:WaitForChild("Good Axe"),
                                    damage_hash,
                                    CFrame.new(foliage.Parent:GetPivot().Position + Vector3.new(-5,-3,-6))
                                }
                                game.ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(unpack(args))    

                            elseif string.find(tool.Name, "Strong Axe") then


                                local args = {
                                    foliage.Parent,
                                    game.Players.LocalPlayer.Inventory:WaitForChild("Strong Axe"),
                                    damage_hash,
                                    CFrame.new(foliage.Parent:GetPivot().Position + Vector3.new(-5,-3,-6))
                                }
                                game.ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(unpack(args))

                            elseif string.find(tool.Name, "Chainsaw") then


                                local args = {
                                    foliage.Parent,
                                    game.Players.LocalPlayer.Inventory:WaitForChild("Chainsaw"),
                                    damage_hash,
                                    CFrame.new(foliage.Parent:GetPivot().Position + Vector3.new(-5,-3,-6))
                                }
                                game.ReplicatedStorage.RemoteEvents.ToolDamageObject:InvokeServer(unpack(args))
                            else
                                continue
                            end
                        end
                end

                

            end
            task.wait()

        end

    end,
})
local cuttingLabel = TreeTab:CreateLabel("Hold Strong Axe / Chainsaw for quicker results", "axe")

local sapling_var_locals = {
    saplingsection = "saplingsection",
    treeplaceDropdown = "treeplaceDropdown",
    UNIVERSAL_VECTOR = "UNIVERSAL_VECTOR",
    radius = "radius",
    test_number = "test_number",
    angle = "angle",
    x = "x",
    z = "z",
    args = "args",
    plantSurroundButton = "plantSurroundButton",
    saplingsLabel = "saplingsLabel",
}

sapling_var_locals.saplingsection = TreeTab:CreateSection("Plant Saplings:")
local saplingindex
sapling_var_locals.treeplaceDropdown = TreeTab:CreateDropdown({
    Name = "Plant Location:",
    Options = {"Surround Base", "At Feet"},
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)
        saplingindex = Options[1]
    end,
})

sapling_var_locals.UNIVERSAL_VECTOR = Vector3.new(0, 0.5, 0)
sapling_var_locals.radius = 130

sapling_var_locals.test_number = 0

local function plantSappscircle()
    for i = 0, 300, 1 do

        sapling_var_locals.angle = i * (math.pi * 2) / 300
        sapling_var_locals.x = sapling_var_locals.UNIVERSAL_VECTOR.X + sapling_var_locals.radius * math.cos(sapling_var_locals.angle)
        sapling_var_locals.z = sapling_var_locals.UNIVERSAL_VECTOR.Z + sapling_var_locals.radius * math.sin(sapling_var_locals.angle)

        sapling_var_locals.args = {
            workspace.Items:FindFirstChild("Sapling") or workspace.Items:FindFirstChild("Brightwood Sapling"),
            vector.create(sapling_var_locals.x, sapling_var_locals.UNIVERSAL_VECTOR.Y, sapling_var_locals.z)
        }
        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack(sapling_var_locals.args))
        --print("planted")
        sapling_var_locals.test_number = sapling_var_locals.test_number + 1
        --print("test num: "..tostring(test_number))
    end
    task.wait(0.133)
    print("done / 300")
end

-- local plant_feet_cord = Vector3.new(HRP.CFrame.Position.X, 0.45, HRP.CFrame.Position.Z)

local function plantSappsFeet()

    for i = 0, 300, 1 do

        sapling_var_locals.args = {
            workspace.Items:FindFirstChild("Sapling") or workspace.Items:FindFirstChild("Brightwood Sapling"),
            vector.create(HRP.CFrame.Position.X, HRP.CFrame.Position.Y - 3.5, HRP.CFrame.Position.Z)
        }
        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlantItem"):InvokeServer(unpack(sapling_var_locals.args))

    end
    task.wait(0.133)
    print("done / 300")
end

sapling_var_locals.plantSurroundButton = TreeTab:CreateButton({
    Name = "Plant Saplings",
    Callback = function()
        if saplingindex == "Surround Base" then
            local success, error = pcall(plantSappscircle)

            if error then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "No Saplings detected",
                    Duration = 8,
                    Image = 4483362458,
                })
            print(error)
            end

        elseif saplingindex == "At Feet" then
            local success, error = pcall(plantSappsFeet)

            if error then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "No Saplings detected",
                    Duration = 8,
                    Image = 4483362458,
                })
            print(error)
            end


        end
    end,
})

local saplingsLabel = TreeTab:CreateLabel("Plants all Saplings - up to 300", "sprout")

--// Update Focused Tab create

update_tab_locals = {
    local_variable = "local_variable",
    updInfoLabel = "updInfoLabel",
    updInfoLabel2 = "updInfoLabel2",
    updInfoLabel3 = "updInfoLabel3",
    discord_lecture = "discord_lecture",
}

update_tab_locals.updInfoLabel = UpdateTab:CreateLabel("Weekly update focused functions", 4483362458)
update_tab_locals.updInfoLabel2 = UpdateTab:CreateLabel("Latest Gem Code: forestwakesup26", 4483362458)
update_tab_locals.updInfoLabel3 = UpdateTab:CreateLabel("Improvements are being made. More info soon.", 4483362458)
update_tab_locals.discord_lecture = UpdateTab:CreateSection("Join the Discord for a chance to win a free Key every week!")
--
--local function basiceggs()
--    local basicS = {}
--    for _, easteregg in pairs(workspace.Items:GetChildren()) do
--        if easteregg.Name == "Basic Egg" then
--            update_tab_locals.new_basic_egg = easteregg:GetPivot().Position
--            if not update_tab_locals.new_basic_egg then break end
--            if not table.find(basicS, tostring(update_tab_locals.new_basic_egg)) then
--                table.insert(basicS, tostring(update_tab_locals.new_basic_egg))
--            end
--        end
--    end
--    return basicS
--end
--
--update_tab_locals.basicEggDropdown = UpdateTab:CreateDropdown({
--    Name = "Basic Eggs",
--    Options = basiceggs(),
--    CurrentOption = Options,
--    MultipleOptions = false,
--    Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
--    Callback = function(Options)
--        local basiceggselected = Options[1]
--        task.wait()
--        local function basiceggcframe(split)
--            local split = string.split(basiceggselected, ",")
--            return Vector3.new(split[1],split[2],split[3])
--        end
--        task.wait()
--        HRP.CFrame = CFrame.new(basiceggcframe(basiceggselected) + Vector3.new(0,5,0))
--        task.wait()
--    end,
--})
--
--update_tab_locals.refreshbasicSbutton = UpdateTab:CreateButton({
--    Name = "Refresh List",
--    Callback = function()
--        local basicS = {}
--        for _, easteregg in pairs(workspace.Items:GetChildren()) do
--            if easteregg.Name == "Basic Egg" then
--                update_tab_locals.new_basic_egg = easteregg:GetPivot().Position
--                if not update_tab_locals.new_basic_egg then break end
--                if not table.find(basicS, tostring(update_tab_locals.new_basic_egg)) then
--                    table.insert(basicS, tostring(update_tab_locals.new_basic_egg))
--                end
--            end
--        end
--        update_tab_locals.basicEggDropdown:Refresh(basicS)
--        return basicS
--    end,
--})
--
--update_tab_locals.bringEasterEggsButton = UpdateTab:CreateButton({
--    Name = "Bring Uncommon Eggs to Player",
--    Callback = function()
--        for _, easteregg in pairs(workspace.Items:GetChildren()) do
--
--            if easteregg.Name == "Lightning Egg" or easteregg.Name == "Basketball Egg" or easteregg.Name == "Frog Egg" or easteregg.Name == "Firefly Egg" then
--                update_tab_locals.args = {
--                    easteregg
--                }
--                game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(update_tab_locals.args))
--
--                update_tab_locals.args = {
--                    easteregg
--                }
--                game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(update_tab_locals.args))
--
--                easteregg:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
--            end
--
--        end
--    end,
--})
--
--update_tab_locals.eggsafehouseButton = UpdateTab:CreateButton({
--    Name = "Teleport to Bunny's Safehouse",
--    Callback = function()
--        if workspace.Map.Landmarks:FindFirstChild("Easter Bunny's Safe") then
--            if workspace.Map.Landmarks:FindFirstChild("Easter Bunny's Safe").Pedestal:FindFirstChild("Top") then
--
--                HRP.CFrame = workspace.Map.Landmarks:FindFirstChild("Easter Bunny's Safe").Pedestal:FindFirstChild("Top").CFrame * CFrame.new(0,40,0)
--
--                task.wait()
--
--            else
--                Rayfield:Notify({
--                    Title = "Notification",
--                    Content = "No Easter Bunny Safehouse detected",
--                    Duration = 8,
--                    Image = 4483362458,
--                })
--            end
--        else
--            Rayfield:Notify({
--                Title = "Notification",
--                Content = "No Easter Bunny Safehouse detected",
--                Duration = 8,
--                Image = 4483362458,
--            })
--        end
--    end,
--})
--
--update_tab_locals.carrotsection = UpdateTab:CreateSection("Carrots:")
--
--update_tab_locals.bringtheCarrotsButton = UpdateTab:CreateButton({
--    Name = "Bring Carrots to Player",
--    Callback = function()
--        for _, carrot in pairs(workspace.Items:GetChildren()) do
--
--            if carrot.Name == "Carrot" then
--                local args = {
--                    carrot
--                }
--                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
--
--                local args = {
--                    carrot
--                }
--                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(args))
--
--                carrot:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
--            end   
--        end
--    end,
--})
--
--update_tab_locals.peltsection = UpdateTab:CreateSection("Pelts:")
--update_tab_locals.bringEasterPelts = UpdateTab:CreateButton({
--    Name = "Bring Easter Pelts to Player",
--    Callback = function()
--        for _, easterPelt in pairs(workspace.Items:GetChildren()) do
--
--            if easterPelt.Name == "Easter Wolf Pelt" or easterPelt.Name == "Easter Alpha Wolf Pelt" or easterPelt.Name == "Easter Bear Pelt" then
--                update_tab_locals.args = {
--                    easterPelt
--                }
--                game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(update_tab_locals.args))
--
--                update_tab_locals.args = {
--                    easterPelt
--                }
--                game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(update_tab_locals.args))
--
--                easterPelt:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
--                task.wait()
--            end
--
--        end
--
--    end,
--})
--
--update_tab_locals.cultsection = UpdateTab:CreateSection("Festive Cultists:")
--local festcult_flag = false
--local festivecultToggle = UpdateTab:CreateToggle({
--    Name = "Auto Sacrifice ",
--    CurrentValue = false,
--    Flag = "cultFFToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
--    Callback = function(Value)
--        festcult_flag = Value
--
--        if festcult_flag then
--            Rayfield:Notify({
--                Title = "Notification",
--                Content = "Auto Sacrifice  enabled",
--                Duration = 10,
--                Image = 4483362458,
--            })
--
--            maintab_locals.cultVolcanoToggle:Set(false)
--        end
--
--        while festcult_flag do
--
--            task.wait(0.15)
--            if workspace.Map.Landmarks.Volcano.Functional:FindFirstChild("Lava") then
--
--
--                for _, cult in pairs(workspace.Items:GetChildren()) do
--                    if cult.Name == "Cultist" and cult:FindFirstChild("BunnyEars") or cult.Name == "Crossbow Cultist" and cult:FindFirstChild("BunnyEars") then
--                        
--                        local args = {
--                            cult,
--                            workspace:WaitForChild("Map"):WaitForChild("Landmarks"):WaitForChild("Volcano"):WaitForChild("Functional"):WaitForChild("Lava")
--                        }
--                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestLavaBurnItem"):InvokeServer(unpack(args))
--                      
--                    end
--
--                end
--
--            else
--                Rayfield:Notify({
--                    Title = "Notification",
--                    Content = "No Lava detected!",
--                    Duration = 10,
--                    Image = 4483362458,
--                })
--                task.wait(4.5)
--            end
--            task.wait(0.25)
--
--        end
--    end,
--})
--update_tab_locals.cultist_desc = UpdateTab:CreateLabel("Produces Volcanic Eggs (Volcano Biome Only)", "flame")


--// Bring Items Tab create

local bring_items_locals = {
    selectbringsection = "selectbringsection",
    locationDropdown = "locationDropdown",
    describe2section = "describe2section",
    args = "args",
}
bring_items_locals.selectbringsection = BringTab:CreateSection("Choose Location:")

local bring_to_loc_table = {"Player", "Scrapper", "Fire"}
local bring_index
bring_items_locals.locationDropdown = BringTab:CreateDropdown({
    Name = "Bring to:",
    Options = bring_to_loc_table,
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)
        
        bring_index = Options[1]

    end,
})

bring_items_locals.describe2section = BringTab:CreateSection("Resources:")

local fuel_100_Button = BringTab:CreateButton({
    Name = "Bring 100 Fuel",
    Callback = function()
        if bring_index == "Player" then
            for _, fuel_item in pairs(workspace.Items:GetChildren()) do
                for i=1, 101, 1 do
                    if fuel_item.Name == "Coal" or fuel_item.Name == "Fuel Canister" or fuel_item.Name == "Oil Barrel" or fuel_item.Name == "Biofuel" then
                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(bring_items_locals.args))

                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(bring_items_locals.args))

                        fuel_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                    end
                    
                end
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, fuel_item in pairs(workspace.Items:GetChildren()) do
                for i=1, 101, 1 do
                    if fuel_item.Name == "Coal" or fuel_item.Name == "Fuel Canister" or fuel_item.Name == "Oil Barrel" or fuel_item.Name == "Biofuel" then
                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(bring_items_locals.args))

                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(bring_items_locals.args))

                        fuel_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 20, 0))
                    end
                    
                end
            end
            task.wait()
        
        elseif bring_index == "Fire" then
            for _, fuel_item in pairs(workspace.Items:GetChildren()) do
                for i=1, 101, 1 do
                    if fuel_item.Name == "Coal" or fuel_item.Name == "Fuel Canister" or fuel_item.Name == "Oil Barrel" or fuel_item.Name == "Biofuel" then
                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(bring_items_locals.args))

                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(bring_items_locals.args))

                        fuel_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 20, 0))
                    end
                end
            end
            task.wait()
        end
    end,
})

local allLogsButton = BringTab:CreateButton({   --// CRASH AREA BELOW
    Name = "Bring All Logs",
    Callback = function()
        if bring_index == "Player" then
            for _, fuel_item in pairs(workspace.Items:GetChildren()) do
                for i=1, 101, 1 do
                    if fuel_item.Name == "Log" or fuel_item.Name == "Chair" then
                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.RequestStartDraggingItem:FireServer(unpack(bring_items_locals.args))

                        bring_items_locals.args = {
	                        fuel_item
                        }
                        game:GetService("ReplicatedStorage").RemoteEvents.StopDraggingItem:FireServer(unpack(bring_items_locals.args))

                        fuel_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                    end
                    
                end
            end
            task.wait()
        elseif bring_index == "Scrapper" then
            for _, logg in pairs(workspace.Items:GetChildren()) do

                if logg.Name == "Log" or logg.Name == "Chair" then
                    bring_items_locals.args = {
                        logg
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        logg
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    logg:PivotTo(workbench_loc.CFrame * CFrame.new(0, 2, 0))
                end 
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, logg in pairs(workspace.Items:GetChildren()) do

                if logg.Name == "Log" or logg.Name == "Chair" then
                    bring_items_locals.args = {
                        logg
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        logg
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    logg:PivotTo(FIREZONE.CFrame * CFrame.new(0, 20, 0))
                end 
            end
            task.wait()
        end
    end,
})

local allGearsButton = BringTab:CreateButton({
    Name = "Bring All Scrap",
    Callback = function()
        if bring_index == "Player" then
            for _, gear_item in pairs(workspace.Items:GetChildren()) do

                if gear_item.Name == "Broken Fan" or gear_item.Name == "Broken Microwave" or gear_item.Name == "Old Car Engine" or gear_item.Name == "Old Radio" or gear_item.Name == "Tyre" or gear_item.Name == "Sheet Metal" or gear_item.Name == "Washing Machine" then
                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    gear_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, gear_item in pairs(workspace.Items:GetChildren()) do

                if gear_item.Name == "Broken Fan" or gear_item.Name == "Broken Microwave" or gear_item.Name == "Old Car Engine" or gear_item.Name == "Old Radio" or gear_item.Name == "Sheet Metal" or gear_item.Name == "Tyre" or gear_item.Name == "Washing Machine" then
                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    gear_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 2, 0))
                end 
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, gear_item in pairs(workspace.Items:GetChildren()) do

                if gear_item.Name == "Broken Fan" or gear_item.Name == "Broken Microwave" or gear_item.Name == "Old Car Engine" or gear_item.Name == "Old Radio" or gear_item.Name == "Sheet Metal" or gear_item.Name == "Tyre" or gear_item.Name == "Washing Machine" then
                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        gear_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    gear_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 20, 0))
                end  
            end
            task.wait()
        end
    end,
})

local mainsectionheal = BringTab:CreateSection("Healing:")

local healButton = BringTab:CreateButton({
    Name = "Bring ALL Meds",
    Callback = function()
        if bring_index == "Player" then
            for _, med_item in pairs(workspace.Items:GetChildren()) do

                if med_item.Name == "Bandage" or med_item.Name == "MedKit" then
                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    med_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, med_item in pairs(workspace.Items:GetChildren()) do

                if med_item.Name == "Bandage" or med_item.Name == "MedKit" then
                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    med_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, med_item in pairs(workspace.Items:GetChildren()) do

                if med_item.Name == "Bandage" or med_item.Name == "MedKit" then
                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        med_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    med_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        end
    end,
})

local mainsection2 = BringTab:CreateSection("Cultist Gems:")

local CGButton = BringTab:CreateButton({
    Name = "Bring All Cultist Gems to Workbench",
    Callback = function() 
    
        for _, c_gem in pairs(workspace.Items:GetChildren()) do

            if c_gem:IsA("Model") and string.find(c_gem.Name, "Cultist Gem") then

                bring_items_locals.args = {
	                c_gem
                }
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                bring_items_locals.args = {
	                c_gem
                }
                game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                c_gem:PivotTo(workbench_loc.CFrame * CFrame.new(0, 5, -2))

                task.wait(0.255)

            end

        end
    
    end,
})

local c_gemToggle = BringTab:CreateToggle({
    Name = "[Auto] Bring Cultist Gems",
    CurrentValue = false,
    Flag = "cgemToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        auto_cgem_flag = Value
        if auto_cgem_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "[Auto] Bring Cultist Gems enabled",
                Duration = 6.5,
                Image = 4483362458,
            })
        end


        while auto_cgem_flag do

            for _, c_gem in pairs(workspace.Items:GetChildren()) do

                if c_gem:IsA("Model") and string.find(c_gem.Name, "Cultist Gem") then

                    bring_items_locals.args = {
	                    c_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
	                    c_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    c_gem:PivotTo(workbench_loc.CFrame * CFrame.new(0, 5, -2))
                    task.wait()
                    task.wait(0.255)
                
                end

            end
            task.wait(2.011)

        end


    end,
})

local Label = BringTab:CreateLabel("Produce Cultist Gems automatically to the Workbench")
local Label = BringTab:CreateLabel("every 2 seconds")

local mainsection3 = BringTab:CreateSection("Gem of the Forest Fragments:")

local FFButton = BringTab:CreateButton({
    Name = "Bring All Forest Gems",
    Callback = function() 
        if bring_index == "Player" then
    
            for _, FF_gem in pairs(workspace.Items:GetChildren()) do

                if FF_gem.Name == "Gem of the Forest Fragment" or FF_gem.Name == "Gem of the Forest" then

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    FF_gem:PivotTo(my_head.CFrame * CFrame.new(0, 6, -2))

                    task.wait(0.2)

                end

            end
        elseif bring_index == "Scrapper" then
            for _, FF_gem in pairs(workspace.Items:GetChildren()) do

                if FF_gem.Name == "Gem of the Forest Fragment" or FF_gem.Name == "Gem of the Forest" then

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    FF_gem:PivotTo(workbench_loc.CFrame * CFrame.new(0, 6, -2))

                    task.wait(0.2)

                end

            end
        elseif bring_index == "Fire" then
            for _, FF_gem in pairs(workspace.Items:GetChildren()) do

                if FF_gem.Name == "Gem of the Forest Fragment" or FF_gem.Name == "Gem of the Forest" then

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
	                    FF_gem
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    FF_gem:PivotTo(FIREZONE.CFrame * CFrame.new(0, 6, -2))

                    task.wait(0.2)

                end

            end
        end
    end,
})

local autorecsection = BringTab:CreateSection("(New!) Recycler:")

local auto_recyclerToggle = BringTab:CreateToggle({
    Name = "[Auto] Cultist Gems > Scrap",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        recycler_flag_s = Value
        if recycler_flag_s then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Cultist Gems > Scrap enabled",
                Duration = 6.5,
                Image = 4483362458,
            })
        end

        while recycler_flag_s do

            task.wait(6.999)
            bring_items_locals.args = {
	            workspace:WaitForChild("Structures"):WaitForChild("Recycler"),
	            "TotalGems"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestRecycleMaterial"):FireServer(unpack(bring_items_locals.args))

            if not recycler_flag_s then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Cultist Gems > Scrap disabled",
                    Duration = 6.5,
                    Image = 4483362458,
                })
                task.wait()
            end

        end


    end,
})

local auto_recyclerToggle = BringTab:CreateToggle({
    Name = "[Auto] Forest Fragments > Cultist Gems",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        recycler_flag = Value
        if recycler_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Forest Fragments > Cultist Gems enabled",
                Duration = 6.5,
                Image = 4483362458,
            })
        end

        while recycler_flag do

            task.wait(6.666)
            bring_items_locals.args = {
	            workspace:WaitForChild("Structures"):WaitForChild("Recycler"),
	            "TotalGreenGems"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestRecycleMaterial"):FireServer(unpack(bring_items_locals.args))

            if not recycler_flag then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Forest Fragments > Cultist Gems disabled",
                    Duration = 6.5,
                    Image = 4483362458,
                })

            end

        end


    end,
})

local mainsectionweapontools = BringTab:CreateSection("Weapons/Tools:")

local highendweaponsButton = BringTab:CreateButton({
    Name = "Bring Weapons/Tools",
    Callback = function()
        if bring_index == "Player" then
            for _, w_tool in pairs(workspace.Items:GetChildren()) do

                if w_tool.Name == "Giant Sack" or w_tool.Name == "Strong Axe" or w_tool.Name == "Rifle" or w_tool.Name == "Revolver" or w_tool.Name == "Strong Flashlight" or w_tool.Name == "Old Rod" or w_tool.Name == "Spear" or w_tool.Name == "Tactical Shotgun" or w_tool.Name == "Morningstar" then
                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_tool:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        elseif bring_index == "Scrapper" then
            for _, w_tool in pairs(workspace.Items:GetChildren()) do

                if w_tool.Name == "Giant Sack" or w_tool.Name == "Strong Axe" or w_tool.Name == "Rifle" or w_tool.Name == "Revolver" or w_tool.Name == "Strong Flashlight" or w_tool.Name == "Old Rod" or w_tool.Name == "Spear" or w_tool.Name == "Tactical Shotgun" or w_tool.Name == "Morningstar" then
                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_tool:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait() 
        elseif bring_index == "Fire" then
            for _, w_tool in pairs(workspace.Items:GetChildren()) do

                if w_tool.Name == "Giant Sack" or w_tool.Name == "Strong Axe" or w_tool.Name == "Rifle" or w_tool.Name == "Revolver" or w_tool.Name == "Strong Flashlight" or w_tool.Name == "Old Rod" or w_tool.Name == "Spear" or w_tool.Name == "Tactical Shotgun" or w_tool.Name == "Morningstar" then
                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_tool
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_tool:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()  
        end  
    end,
})

local mainsectionAMMO = BringTab:CreateSection("Ammo:")

local highendammoButton = BringTab:CreateButton({
    Name = "Bring Ammo",
    Callback = function()
        if bring_index == "Player" then
            for _, w_ammo in pairs(workspace.Items:GetChildren()) do

                if w_ammo.Name == "Rifle Ammo" or w_ammo.Name == "Revolver Ammo" then
                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_ammo:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        elseif bring_index == "Scrapper" then
            for _, w_ammo in pairs(workspace.Items:GetChildren()) do

                if w_ammo.Name == "Rifle Ammo" or w_ammo.Name == "Revolver Ammo" then
                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_ammo:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, w_ammo in pairs(workspace.Items:GetChildren()) do

                if w_ammo.Name == "Rifle Ammo" or w_ammo.Name == "Revolver Ammo" then
                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        w_ammo
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    w_ammo:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        end
    end,
})

local mainsectionfood = BringTab:CreateSection("Pelts:")

local highendammoButton = BringTab:CreateButton({
    Name = "Bring Animal Pelts",
    Callback = function()
        if bring_index == "Player" then
            for _, pelt1 in pairs(workspace.Items:GetChildren()) do

                if pelt1.Name == "Bunny Foot" or pelt1.Name == "Wolf Pelt" or pelt1.Name == "Alpha Wolf Pelt" or pelt1.Name == "Bear Pelt" then
                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    pelt1:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        elseif bring_index == "Scrapper" then
            for _, pelt1 in pairs(workspace.Items:GetChildren()) do

                if pelt1.Name == "Bunny Foot" or pelt1.Name == "Wolf Pelt" or pelt1.Name == "Alpha Wolf Pelt" or pelt1.Name == "Bear Pelt" then
                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    pelt1:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, pelt1 in pairs(workspace.Items:GetChildren()) do

                if pelt1.Name == "Bunny Foot" or pelt1.Name == "Wolf Pelt" or pelt1.Name == "Alpha Wolf Pelt" or pelt1.Name == "Bear Pelt" then
                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        pelt1
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    pelt1:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end
            end
            task.wait()
        end
    end,
})

local mainsectionfood = BringTab:CreateSection("Food:")

local meatsncakeButton = BringTab:CreateButton({
    Name = "Bring Meats",
    Callback = function()
        if bring_index == "Player" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Steak" or food_item.Name == "Morsel" or food_item.Name == "Cooked Morsel" or food_item.Name == "Cooked Steak" or food_item.Name == "Ribs" or food_item.Name == "Cooked Ribs" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Steak" or food_item.Name == "Morsel" or food_item.Name == "Cooked Morsel" or food_item.Name == "Cooked Steak" or food_item.Name == "Ribs" or food_item.Name == "Cooked Ribs" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Steak" or food_item.Name == "Morsel" or food_item.Name == "Cooked Morsel" or food_item.Name == "Cooked Steak" or food_item.Name == "Ribs" or food_item.Name == "Cooked Ribs" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        end
    end,
})

local cakeButton = BringTab:CreateButton({
    Name = "Bring Cake",
    Callback = function()
        if bring_index == "Player" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Cake" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Cake" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Cake" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        end
    end,
})

local vegetablesButton = BringTab:CreateButton({
    Name = "Bring Carrots & Corn",
    Callback = function()
        if bring_index == "Player" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Carrot" or food_item.Name == "Corn" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Carrot" or food_item.Name == "Corn" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Carrot" or food_item.Name == "Corn" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                end   
            end
            task.wait()
        end
    end,
})

local applesButton = BringTab:CreateButton({
    Name = "Bring Apples",
    Callback = function()
        if bring_index == "Player" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Apple" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(my_head.CFrame * CFrame.new(0, 10, 0))
                    task.wait()
                end   
            end
            task.wait()

        elseif bring_index == "Scrapper" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Apple" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(workbench_loc.CFrame * CFrame.new(0, 10, 0))
                    task.wait()
                end   
            end
            task.wait()
        elseif bring_index == "Fire" then
            for _, food_item in pairs(workspace.Items:GetChildren()) do

                if food_item.Name == "Apple" then
                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    bring_items_locals.args = {
                        food_item
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(bring_items_locals.args))

                    food_item:PivotTo(FIREZONE.CFrame * CFrame.new(0, 10, 0))
                    task.wait()
                end   
            end
            task.wait()
        end
    end,
})

--// Chest Tab create

local Section1chests = ChestTab:CreateSection("Chest Type / Location:")

local function returnItemChest1()
    local chest1s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest1loc = m.CFrame.Position
                    print("found ch1")
                    if not table.find(chest1s, tostring(chest1loc)) then
                        table.insert(chest1s, tostring(chest1loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest1s
end
local chest1selected = nil
local chest1Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 1 - Common",
    Options = returnItemChest1(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest1selected = Options[1]


    end,
})

local function chest1cframe(split)
    local split = string.split(chest1selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest1Button = ChestTab:CreateButton({
    Name = "[1] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest1cframe(chest1selected) + Vector3.new(0,5,0))
    end,
})
-- 
local function returnItemChest2()
    local chest2s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest2" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest2loc = m.CFrame.Position
                    print("found ch2")
                    if not table.find(chest2s, tostring(chest2loc)) then
                        table.insert(chest2s, tostring(chest2loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest2s
end
local chest2selected = nil
local chest2Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 2 - Uncommon",
    Options = returnItemChest2(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest2selected = Options[1]


    end,
})

local function chest2cframe(split)
    local split = string.split(chest2selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest2Button = ChestTab:CreateButton({
    Name = "[2] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest2cframe(chest2selected) + Vector3.new(0,5,0))
    end,
})
-- 
local function returnItemChest3()
    local chest3s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest3" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest3loc = m.CFrame.Position
                    print("found ch3")
                    if not table.find(chest3s, tostring(chest3loc)) then
                        table.insert(chest3s, tostring(chest3loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest3s
end
local chest3selected = nil
local chest3Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 3 - Rare",
    Options = returnItemChest3(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest3selected = Options[1]


    end,
})

local function chest3cframe(split)
    local split = string.split(chest3selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest3Button = ChestTab:CreateButton({
    Name = "[3] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest3cframe(chest3selected) + Vector3.new(0,5,0))
    end,
})
-- 
local function returnItemChest4()
    local chest4s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest4" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest4loc = m.CFrame.Position
                    print("found ch4")
                    if not table.find(chest4s, tostring(chest4loc)) then
                        table.insert(chest4s, tostring(chest4loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest4s
end
local chest4selected = nil
local chest4Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 4 - Gold I",
    Options = returnItemChest4(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest4selected = Options[1]


    end,
})

local function chest4cframe(split)
    local split = string.split(chest4selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest4Button = ChestTab:CreateButton({
    Name = "[4] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest4cframe(chest4selected) + Vector3.new(0,5,0))
    end,
})
-- 
local function returnItemChest5()
    local chest5s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest5" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest5loc = m.CFrame.Position
                    print("found ch5")
                    if not table.find(chest5s, tostring(chest5loc)) then
                        table.insert(chest5s, tostring(chest5loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest5s
end
local chest5selected = nil
local chest5Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 5 - Gold II",
    Options = returnItemChest5(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest5selected = Options[1]


    end,
})

local function chest5cframe(split)
    local split = string.split(chest5selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest5Button = ChestTab:CreateButton({
    Name = "[5] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest5cframe(chest5selected) + Vector3.new(0,5,0))
    end,
})
-- 
local function returnItemChest6()
    local chest6s = {}
    for _, Chest in pairs(workspace.Items:GetChildren()) do

        if Chest.Name == "Item Chest6" then

            for _, m in pairs(Chest:GetChildren()) do

                if m:IsA("Part") and m.Name == "Main" then
                    local chest6loc = m.CFrame.Position
                    print("found ch6")
                    if not table.find(chest6s, tostring(chest6loc)) then
                        table.insert(chest6s, tostring(chest6loc))
                    end
                else
                    continue
                end

            end

        end

    end
    return chest6s
end
local chest6selected = nil
local chest6Dropdown = ChestTab:CreateDropdown({
    Name = "Chest 6 - RUBY RED",
    Options = returnItemChest6(),
    CurrentOption = Options,
    MultipleOptions = false,
    Flag = "Dropdown2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Options)

        chest6selected = Options[1]


    end,
})

local function chest6cframe(split)
    local split = string.split(chest6selected, ",")
    return Vector3.new(split[1],split[2],split[3])
end

local gochest6Button = ChestTab:CreateButton({
    Name = "[6] Go",
    Callback = function()
        
        HRP.CFrame = CFrame.new(chest6cframe(chest6selected) + Vector3.new(0,5,0))
    end,
})


local bottomchestsDivider = ChestTab:CreateDivider()
local refreshChestsButton = ChestTab:CreateButton({
    Name = "Refresh Chests",
    Callback = function()
        local chest1s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest1loc = m.CFrame.Position
                        print("found ch1")
                        if not table.find(chest1s, tostring(chest1loc)) then
                            table.insert(chest1s, tostring(chest1loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        local chest2s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest2" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest2loc = m.CFrame.Position
                        print("found ch2")
                        if not table.find(chest2s, tostring(chest2loc)) then
                            table.insert(chest2s, tostring(chest2loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        local chest3s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest3" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest3loc = m.CFrame.Position
                        print("found ch3")
                        if not table.find(chest3s, tostring(chest3loc)) then
                            table.insert(chest3s, tostring(chest3loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        local chest4s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest4" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest4loc = m.CFrame.Position
                        print("found ch4")
                        if not table.find(chest4s, tostring(chest4loc)) then
                            table.insert(chest4s, tostring(chest4loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        local chest5s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest5" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest5loc = m.CFrame.Position
                        print("found ch5")
                        if not table.find(chest5s, tostring(chest5loc)) then
                            table.insert(chest5s, tostring(chest5loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        local chest6s = {}
        for _, Chest in pairs(workspace.Items:GetChildren()) do

            if Chest.Name == "Item Chest6" then

                for _, m in pairs(Chest:GetChildren()) do

                    if m:IsA("Part") and m.Name == "Main" then
                        local chest6loc = m.CFrame.Position
                        print("found ch6")
                        if not table.find(chest6s, tostring(chest6loc)) then
                            table.insert(chest6s, tostring(chest6loc))
                        end
                    else
                        continue
                    end

                end

            end

        end
        chest1Dropdown:Refresh(chest1s)
        chest2Dropdown:Refresh(chest2s)
        chest3Dropdown:Refresh(chest3s)
        chest4Dropdown:Refresh(chest4s)
        chest5Dropdown:Refresh(chest5s)
        chest6Dropdown:Refresh(chest6s)

        task.wait()
        return chest1s, chest2s, chest3s, chest4s, chest5s, chest6s
    end,
})

--// Create Skulls auto Tab

local skulls_locals_ = {
    Section1 = "Section1",
    SkullPodiumToggle = "SkullPodiumToggle",
    args = "args",
}

skulls_locals_.Section1 = SkullTab:CreateSection("Produce Crystal Skull Keys:")

skulls_locals_.SkullPodiumToggle = SkullTab:CreateToggle({
    Name = "[Auto] Skulls > Podium",
    CurrentValue = false,
    Flag = "SkullToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        skull_podium_flag = Value
        if skull_podium_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Skull > Podium enabled",
                Duration = 6.5,
                Image = 4483362458,
            })
        end

        local index = 1
        local p_index = 1

        while skull_podium_flag do
            --print("flag on")
            for s = 1, 4 do
            --for _, skull in pairs(workspace.Items:GetChildren()) do
                if workspace.Items:FindFirstChild("Crystal Skull Key") then
                --if skull:IsA("Model") and skull.Name == "Crystal Skull Key" then

                    --if index == 1 then
                    task.wait()
                    skulls_locals_.args = {
                        workspace.Items:FindFirstChild("Crystal Skull Key")
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(skulls_locals_.args))
                    task.wait()

                    skulls_locals_.args = {
                        workspace.Items:FindFirstChild("Crystal Skull Key")
                    }
                    game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(skulls_locals_.args))
                    task.wait()
                    workspace.Items:FindFirstChild("Crystal Skull Key"):PivotTo(workspace.Map.Landmarks["Jungle Temple"].Functional.Podiums:GetChildren()[p_index].TouchZone.CFrame * CFrame.new(0,1,0))
                    print("times moved: "..tostring(index))
                    task.wait(1)
                    index = index + 1
                    p_index = p_index + 1
                    
                end

            end
            task.wait()
            p_index = 1
            index = 1
            print("Final indx: "..tostring(index))
            task.wait(315)

        end

    end,
})

local skulltab_label_locals = {
    Label = "Label",
    Label2 = "Label2",
    Label3 = "Label3",
    Paragraph = "Paragraph",
}
skulltab_label_locals.Label = SkullTab:CreateLabel("Opens the Jungle Temple every 5-6 minutes")
skulltab_label_locals.Label2 = SkullTab:CreateLabel(" --- Max Fire Recommended --- ")
skulltab_label_locals.Label3 = SkullTab:CreateLabel(" --- Didn't work? Try teleporting to the temple first --- ")
skulltab_label_locals.Paragraph = SkullTab:CreateParagraph({Title = "Important Notice", Content = "You must have atleast 3-4 skulls on the ground somewhere NOT in your sack. Do not interact with the crystal skulls."})

local function create_exp_UI()

    --20.03.2026 - 01:55 : 33

local Interface_i = Instance.new("ScreenGui") do
	Interface_i.Name = "Interface_i"
	Interface_i.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    Interface_i.Parent = game.Players.LocalPlayer.PlayerGui
end

local HolderFrame = Instance.new("Frame",Interface_i) do
	HolderFrame.Name = "HolderFrame"
	HolderFrame.BackgroundColor3 = Color3.new(0.58,0.58,0.58)
	HolderFrame.BorderColor3 = Color3.new(0,0,0)
	HolderFrame.BorderSizePixel = 0
	HolderFrame.Position = UDim2.new(0.746,0,0.44,0)
	HolderFrame.Size = UDim2.new(0.155,0,0.255,0)
end

local UICorner = Instance.new("UICorner",HolderFrame)
local UIGradient = Instance.new("UIGradient",HolderFrame) do
	UIGradient.Color = ColorSequence.new(Color3.new(0.839,0.839,0.839))
	UIGradient.Transparency = NumberSequence.new(0.12)
end
local TopbarFrame = Instance.new("Frame",HolderFrame) do
	TopbarFrame.Name = "TopbarFrame"
	TopbarFrame.BackgroundColor3 = Color3.new(0.118,0.118,0.118)
	TopbarFrame.BorderColor3 = Color3.new(0,0,0)
	TopbarFrame.BorderSizePixel = 0
	TopbarFrame.Position = UDim2.new(0,0,0,1)
	TopbarFrame.Selectable = true
	TopbarFrame.Size = UDim2.new(1,0,0.154,0)
end

local UICorner_1 = Instance.new("UICorner",TopbarFrame)
local UIGradient_1 = Instance.new("UIGradient",TopbarFrame) do
	UIGradient_1.Color = ColorSequence.new(Color3.new(0.839,0.839,0.839))
	UIGradient_1.Transparency = NumberSequence.new(0.12)
end
local TextLabeltopbinfo = Instance.new("TextLabel",TopbarFrame) do
	TextLabeltopbinfo.Name = "TextLabeltopbinfo"
	TextLabeltopbinfo.BackgroundColor3 = Color3.new(1,1,1)
	TextLabeltopbinfo.BackgroundTransparency = 1
	TextLabeltopbinfo.BorderColor3 = Color3.new(0,0,0)
	TextLabeltopbinfo.BorderSizePixel = 0
	TextLabeltopbinfo.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextLabeltopbinfo.Position = UDim2.new(0,1,0,1)
	TextLabeltopbinfo.Size = UDim2.new(0.996,0,0.97,0)
	TextLabeltopbinfo.Text = " 4NTHOSkybase v2"
	TextLabeltopbinfo.TextColor3 = Color3.new(1,1,1)
	TextLabeltopbinfo.TextScaled = true
	TextLabeltopbinfo.TextSize = 14
	TextLabeltopbinfo.TextWrapped = true
	TextLabeltopbinfo.TextXAlignment = Enum.TextXAlignment.Left
end
local maininnerFrame = Instance.new("Frame",HolderFrame) do
	maininnerFrame.Name = "maininnerFrame"
	maininnerFrame.BackgroundColor3 = Color3.new(0.118,0.118,0.118)
	maininnerFrame.BackgroundTransparency = 0.55
	maininnerFrame.BorderColor3 = Color3.new(0,0,0)
	maininnerFrame.BorderSizePixel = 0
	maininnerFrame.Position = UDim2.new(0,0,0,34)
	maininnerFrame.Size = UDim2.new(1,0,0.841,0)
end

local UICorner_2 = Instance.new("UICorner",maininnerFrame)
local UIGradient_2 = Instance.new("UIGradient",maininnerFrame) do
	UIGradient_2.Color = ColorSequence.new(Color3.new(0.839,0.839,0.839))
	UIGradient_2.Transparency = NumberSequence.new(0.12)
end
local TextBoxLength = Instance.new("TextBox",maininnerFrame) do
	TextBoxLength.Name = "TextBoxLength"
	TextBoxLength.BackgroundColor3 = Color3.new(1,1,1)
	TextBoxLength.BorderColor3 = Color3.new(0,0,0)
	TextBoxLength.BorderSizePixel = 0
	TextBoxLength.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal)
	TextBoxLength.Position = UDim2.new(0.52,0,0.056,0)
	TextBoxLength.Size = UDim2.new(0.419,0,0.278,0)
	TextBoxLength.Text = ""
	TextBoxLength.TextColor3 = Color3.new(0,0,0)
	TextBoxLength.TextSize = 14
end

local UICorner_3 = Instance.new("UICorner",TextBoxLength)
local TextBoxWidth = Instance.new("TextBox",maininnerFrame) do
	TextBoxWidth.Name = "TextBoxWidth"
	TextBoxWidth.BackgroundColor3 = Color3.new(1,1,1)
	TextBoxWidth.BorderColor3 = Color3.new(0,0,0)
	TextBoxWidth.BorderSizePixel = 0
	TextBoxWidth.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Regular,Enum.FontStyle.Normal)
	TextBoxWidth.Position = UDim2.new(0.52,0,0.361,0)
	TextBoxWidth.Size = UDim2.new(0.419,0,0.278,0)
	TextBoxWidth.Text = ""
	TextBoxWidth.TextColor3 = Color3.new(0,0,0)
	TextBoxWidth.TextSize = 14
end

local UICorner_4 = Instance.new("UICorner",TextBoxWidth)
local lengthID = Instance.new("TextLabel",maininnerFrame) do
	lengthID.Name = "lengthID"
	lengthID.BackgroundColor3 = Color3.new(1,1,1)
	lengthID.BackgroundTransparency = 1
	lengthID.BorderColor3 = Color3.new(0,0,0)
	lengthID.BorderSizePixel = 0
	lengthID.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	lengthID.Position = UDim2.new(0.057,0,0.056,0)
	lengthID.Size = UDim2.new(0.458,0,0.278,0)
	lengthID.Text = "L: "
	lengthID.TextColor3 = Color3.new(0,0,0)
	lengthID.TextScaled = true
	lengthID.TextSize = 14
	lengthID.TextWrapped = true
end

local UICorner_5 = Instance.new("UICorner",lengthID)
local widthID = Instance.new("TextLabel",maininnerFrame) do
	widthID.Name = "widthID"
	widthID.BackgroundColor3 = Color3.new(1,1,1)
	widthID.BackgroundTransparency = 1
	widthID.BorderColor3 = Color3.new(0,0,0)
	widthID.BorderSizePixel = 0
	widthID.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	widthID.Position = UDim2.new(0.057,0,0.361,0)
	widthID.Size = UDim2.new(0.458,0,0.278,0)
	widthID.Text = "W: "
	widthID.TextColor3 = Color3.new(0,0,0)
	widthID.TextScaled = true
	widthID.TextSize = 14
	widthID.TextWrapped = true
end

local UICorner_6 = Instance.new("UICorner",widthID)
local TextButtoncreate = Instance.new("TextButton",maininnerFrame) do
	TextButtoncreate.Name = "TextButtoncreate"
	TextButtoncreate.BackgroundColor3 = Color3.new(0.2,0.675,0.176)
	TextButtoncreate.BorderColor3 = Color3.new(0,0,0)
	TextButtoncreate.BorderSizePixel = 0
	TextButtoncreate.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtoncreate.Position = UDim2.new(0.057,0,0.672,0)
	TextButtoncreate.Size = UDim2.new(0.881,0,0.292,0)
	TextButtoncreate.Text = "create"
	TextButtoncreate.TextColor3 = Color3.new(0,0,0)
	TextButtoncreate.TextScaled = true
	TextButtoncreate.TextSize = 14
	TextButtoncreate.TextWrapped = true
end

local UICorner_7 = Instance.new("UICorner",TextButtoncreate)
local TextButtondelete = Instance.new("TextButton",maininnerFrame) do
	TextButtondelete.Name = "TextButtondelete"
	TextButtondelete.BackgroundColor3 = Color3.new(0.8,0.584,0.078)
	TextButtondelete.BorderColor3 = Color3.new(0,0,0)
	TextButtondelete.BorderSizePixel = 0
	TextButtondelete.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtondelete.Position = UDim2.new(0.286,0,0.715,0)
	TextButtondelete.Size = UDim2.new(0.432,0,0.205,0)
	TextButtondelete.Text = "DEL ❌"
	TextButtondelete.TextColor3 = Color3.new(0,0,0)
	TextButtondelete.TextScaled = true
	TextButtondelete.TextSize = 14
	TextButtondelete.TextWrapped = true
	TextButtondelete.Visible = false
end

local UICorner_8 = Instance.new("UICorner",TextButtondelete)
local colorsFrame = Instance.new("Frame",HolderFrame) do
	colorsFrame.Name = "colorsFrame"
	colorsFrame.BackgroundColor3 = Color3.new(1,1,1)
	colorsFrame.BackgroundTransparency = 1
	colorsFrame.BorderColor3 = Color3.new(0,0,0)
	colorsFrame.BorderSizePixel = 0
	colorsFrame.Position = UDim2.new(1,0,0.005,0)
	colorsFrame.Size = UDim2.new(0.534,0,0.995,0)
end

local UICorner_9 = Instance.new("UICorner",colorsFrame)
local coloractivButton = Instance.new("TextButton",colorsFrame) do
	coloractivButton.Name = "coloractivButton"
	coloractivButton.BackgroundColor3 = Color3.new(0.78,0.259,0.392)
	coloractivButton.BorderColor3 = Color3.new(0,0,0)
	coloractivButton.BorderSizePixel = 0
	coloractivButton.FontFace = Font.new("rbxasset://fonts/families/PermanentMarker.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	coloractivButton.Position = UDim2.new(-0.479,0,0.347,0)
	coloractivButton.Rotation = -90
	coloractivButton.Size = UDim2.new(1.68,0,0.292,0)
	coloractivButton.Text = "COLORS"
	coloractivButton.TextColor3 = Color3.new(1,1,1)
	coloractivButton.TextScaled = true
	coloractivButton.TextSize = 14
	coloractivButton.TextStrokeColor3 = Color3.new(0.8,0.8,0.8)
	coloractivButton.TextWrapped = true
	coloractivButton.Visible = false
end

local UICorner_10 = Instance.new("UICorner",coloractivButton)
local COLORSELECTwhite = Instance.new("TextButton",colorsFrame) do
	COLORSELECTwhite.Name = "COLORSELECTwhite"
	COLORSELECTwhite.BackgroundColor3 = Color3.new(1,1,1)
	COLORSELECTwhite.BorderColor3 = Color3.new(0,0,0)
	COLORSELECTwhite.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	COLORSELECTwhite.Position = UDim2.new(0.083,0,0.07,0)
	COLORSELECTwhite.Size = UDim2.new(0.897,0,0.192,0)
	COLORSELECTwhite.Text = "White"
	COLORSELECTwhite.TextColor3 = Color3.new(0,0,0)
	COLORSELECTwhite.TextScaled = true
	COLORSELECTwhite.TextSize = 14
	COLORSELECTwhite.TextWrapped = true
end
local COLORSELECTpink = Instance.new("TextButton",colorsFrame) do
	COLORSELECTpink.Name = "COLORSELECTpink"
	COLORSELECTpink.BackgroundColor3 = Color3.new(1,0.294,0.565)
	COLORSELECTpink.BorderColor3 = Color3.new(0,0,0)
	COLORSELECTpink.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	COLORSELECTpink.Position = UDim2.new(0.083,0,0.324,0)
	COLORSELECTpink.Size = UDim2.new(0.897,0,0.192,0)
	COLORSELECTpink.Text = "Pink"
	COLORSELECTpink.TextColor3 = Color3.new(0,0,0)
	COLORSELECTpink.TextScaled = true
	COLORSELECTpink.TextSize = 14
	COLORSELECTpink.TextWrapped = true
end
local COLORSELECTyellow = Instance.new("TextButton",colorsFrame) do
	COLORSELECTyellow.Name = "COLORSELECTyellow"
	COLORSELECTyellow.BackgroundColor3 = Color3.new(1,1,0)
	COLORSELECTyellow.BorderColor3 = Color3.new(0,0,0)
	COLORSELECTyellow.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	COLORSELECTyellow.Position = UDim2.new(0.083,0,0.577,0)
	COLORSELECTyellow.Size = UDim2.new(0.897,0,0.192,0)
	COLORSELECTyellow.Text = "Yellow"
	COLORSELECTyellow.TextColor3 = Color3.new(0,0,0)
	COLORSELECTyellow.TextScaled = true
	COLORSELECTyellow.TextSize = 14
	COLORSELECTyellow.TextWrapped = true
end
local COLORSELECTdefault = Instance.new("TextButton",colorsFrame) do
	COLORSELECTdefault.Name = "COLORSELECTdefault"
	COLORSELECTdefault.BackgroundColor3 = Color3.new(0.235,0.745,0.122)
	COLORSELECTdefault.BorderColor3 = Color3.new(0,0,0)
	COLORSELECTdefault.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	COLORSELECTdefault.Position = UDim2.new(0.083,0,0.826,0)
	COLORSELECTdefault.Size = UDim2.new(0.897,0,0.192,0)
	COLORSELECTdefault.Text = "Default (Green)"
	COLORSELECTdefault.TextColor3 = Color3.new(0,0,0)
	COLORSELECTdefault.TextScaled = true
	COLORSELECTdefault.TextSize = 14
	COLORSELECTdefault.TextWrapped = true
end
local COLORexit = Instance.new("TextButton",colorsFrame) do
	COLORexit.Name = "COLORexit"
	COLORexit.BackgroundColor3 = Color3.new(0.745,0,0)
	COLORexit.BorderColor3 = Color3.new(0,0,0)
	COLORexit.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	COLORexit.Position = UDim2.new(0.33,0,1.126,0)
	COLORexit.Size = UDim2.new(0.393,0,0.192,0)
	COLORexit.Text = "X"
	COLORexit.TextColor3 = Color3.new(1,1,1)
	COLORexit.TextScaled = true
	COLORexit.TextSize = 14
	COLORexit.TextWrapped = true
end
local circledirectional = Instance.new("Frame",HolderFrame) do
	circledirectional.Name = "circledirectional"
	circledirectional.BackgroundColor3 = Color3.new(0.263,0.757,0.208)
	circledirectional.BorderColor3 = Color3.new(0,0,0)
	circledirectional.BorderSizePixel = 0
	circledirectional.Position = UDim2.new(-0.687,0,0.173,0)
	circledirectional.Size = UDim2.new(0.654,0,0.654,0)
end

local UICorner_11 = Instance.new("UICorner",circledirectional) do
	UICorner_11.CornerRadius = UDim.new(0,99)
end
local innercircledir = Instance.new("Frame",circledirectional) do
	innercircledir.Name = "innercircledir"
	innercircledir.BackgroundColor3 = Color3.new(0.169,0.796,0.122)
	innercircledir.BorderColor3 = Color3.new(0,0,0)
	innercircledir.BorderSizePixel = 0
	innercircledir.Position = UDim2.new(0.161,0,0.143,0)
	innercircledir.Size = UDim2.new(0,100,0,100)
end

local UICorner_12 = Instance.new("UICorner",innercircledir) do
	UICorner_12.CornerRadius = UDim.new(0,99)
end
local UIGradient_3 = Instance.new("UIGradient",innercircledir) do
	UIGradient_3.Color = ColorSequence.new(Color3.new(0.839,0.839,0.839))
	UIGradient_3.Transparency = NumberSequence.new(0.5)
end
local TextButtonUP = Instance.new("TextButton",circledirectional) do
	TextButtonUP.Name = "TextButtonUP"
	TextButtonUP.BackgroundColor3 = Color3.new(1,0,0)
	TextButtonUP.BorderColor3 = Color3.new(0,0,0)
	TextButtonUP.BorderSizePixel = 0
	TextButtonUP.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonUP.Position = UDim2.new(0.296,0,-0,0)
	TextButtonUP.Size = UDim2.new(0.407,0,0.157,0)
	TextButtonUP.Text = "UP"
	TextButtonUP.TextColor3 = Color3.new(0,0,0)
	TextButtonUP.TextScaled = true
	TextButtonUP.TextSize = 14
	TextButtonUP.TextWrapped = true
end

local UICorner_13 = Instance.new("UICorner",TextButtonUP)
local TextButtonDOWN = Instance.new("TextButton",circledirectional) do
	TextButtonDOWN.Name = "TextButtonDOWN"
	TextButtonDOWN.BackgroundColor3 = Color3.new(1,0.969,0)
	TextButtonDOWN.BorderColor3 = Color3.new(0,0,0)
	TextButtonDOWN.BorderSizePixel = 0
	TextButtonDOWN.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonDOWN.Position = UDim2.new(0.291,0,0.85,0)
	TextButtonDOWN.Size = UDim2.new(0.407,0,0.157,0)
	TextButtonDOWN.Text = "DOWN"
	TextButtonDOWN.TextColor3 = Color3.new(0,0,0)
	TextButtonDOWN.TextScaled = true
	TextButtonDOWN.TextSize = 14
	TextButtonDOWN.TextWrapped = true
end

local UICorner_14 = Instance.new("UICorner",TextButtonDOWN)
local TextButtonLEFT = Instance.new("TextButton",circledirectional) do
	TextButtonLEFT.Name = "TextButtonLEFT"
	TextButtonLEFT.BackgroundColor3 = Color3.new(0.047,0.792,0.741)
	TextButtonLEFT.BorderColor3 = Color3.new(0,0,0)
	TextButtonLEFT.BorderSizePixel = 0
	TextButtonLEFT.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonLEFT.Position = UDim2.new(-0.194,0,0.42,0)
	TextButtonLEFT.Size = UDim2.new(0.407,0,0.157,0)
	TextButtonLEFT.Text = "LEFT"
	TextButtonLEFT.TextColor3 = Color3.new(0,0,0)
	TextButtonLEFT.TextScaled = true
	TextButtonLEFT.TextSize = 14
	TextButtonLEFT.TextWrapped = true
end

local UICorner_15 = Instance.new("UICorner",TextButtonLEFT)
local TextButtonRIGHT = Instance.new("TextButton",circledirectional) do
	TextButtonRIGHT.Name = "TextButtonRIGHT"
	TextButtonRIGHT.BackgroundColor3 = Color3.new(0.843,0.055,1)
	TextButtonRIGHT.BorderColor3 = Color3.new(0,0,0)
	TextButtonRIGHT.BorderSizePixel = 0
	TextButtonRIGHT.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonRIGHT.Position = UDim2.new(0.782,0,0.421,0)
	TextButtonRIGHT.Size = UDim2.new(0.407,0,0.157,0)
	TextButtonRIGHT.Text = "RIGHT"
	TextButtonRIGHT.TextColor3 = Color3.new(0,0,0)
	TextButtonRIGHT.TextScaled = true
	TextButtonRIGHT.TextSize = 14
	TextButtonRIGHT.TextWrapped = true
end

local UICorner_16 = Instance.new("UICorner",TextButtonRIGHT)
local TextButtonFORWARD = Instance.new("TextButton",circledirectional) do
	TextButtonFORWARD.Name = "TextButtonFORWARD"
	TextButtonFORWARD.BackgroundColor3 = Color3.new(1,0.322,0.204)
	TextButtonFORWARD.BorderColor3 = Color3.new(0,0,0)
	TextButtonFORWARD.BorderSizePixel = 0
	TextButtonFORWARD.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonFORWARD.Position = UDim2.new(0.291,0,0.285,0)
	TextButtonFORWARD.Size = UDim2.new(0.407,0,0.207,0)
	TextButtonFORWARD.Text = "FORWARD"
	TextButtonFORWARD.TextColor3 = Color3.new(0,0,0)
	TextButtonFORWARD.TextScaled = true
	TextButtonFORWARD.TextSize = 14
	TextButtonFORWARD.TextWrapped = true
end

local UICorner_17 = Instance.new("UICorner",TextButtonFORWARD)
local TextButtonBACK = Instance.new("TextButton",circledirectional) do
	TextButtonBACK.Name = "TextButtonBACK"
	TextButtonBACK.BackgroundColor3 = Color3.new(0.22,0.22,1)
	TextButtonBACK.BorderColor3 = Color3.new(0,0,0)
	TextButtonBACK.BorderSizePixel = 0
	TextButtonBACK.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json",Enum.FontWeight.Bold,Enum.FontStyle.Normal)
	TextButtonBACK.Position = UDim2.new(0.291,0,0.516,0)
	TextButtonBACK.Size = UDim2.new(0.407,0,0.207,0)
	TextButtonBACK.Text = "BACK"
	TextButtonBACK.TextColor3 = Color3.new(0,0,0)
	TextButtonBACK.TextScaled = true
	TextButtonBACK.TextSize = 14
	TextButtonBACK.TextWrapped = true
end

local UICorner_18 = Instance.new("UICorner",TextButtonBACK)
end

local main_base_locals = {
    baseSection1 = "baseSection21",
    baseRadiusSlider = "baseRadiusSlider",
    logwallsCIRCLEButton = "logwallsCIRCLEButton",
    descriptlogwallblueprintParagraph = "descriptlogwallblueprintParagraph",
    decoDivider2 = "decoDivider2",
    baseSection21 = "baseSection21",
}

main_base_locals.baseSection1 = BaseTab:CreateSection("Base:")

local walls_index

main_base_locals.baseRadiusSlider = BaseTab:CreateSlider({
    Name = "Walls",
    Range = {40, 70},
    Increment = 5,
    Suffix = " Blueprints",
    CurrentValue = 0,
    Flag = "Slider1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        walls_index = Value
    end,
})

local univ_vector = Vector3.new(0, 0.45, 0)
local univ_cframe = CFrame.new(0, 0.45, 0)

main_base_locals.logwallsCIRCLEButton = BaseTab:CreateButton({
    Name = "[Circle] Auto Place Log Walls",
    Callback = function()
        for i = 1, walls_index do

            task.wait()
            print(tostring(i))

            local radius = walls_index

            local angle = i * (math.pi * 2) / walls_index

            local x = univ_vector.X + radius * math.cos(angle)
            local z = univ_vector.Z + radius * math.sin(angle)

            local xc = univ_cframe.X + radius * math.cos(angle)
            local xz = univ_cframe.Z + radius * math.sin(angle)

            local args = {
                game:GetService("Players").LocalPlayer.Inventory:FindFirstChild("Log Wall Blueprint"),
            {
                Valid = true,
                CFrame = CFrame.lookAt(vector.create(x, univ_vector.Y, z), Vector3.new(0,0,0)),--* CFrame.Angles(0, math.rad(90), 0)),
                Position = vector.create(x, univ_vector.Y, z)
            },
                CFrame.lookAt(vector.create(x, univ_vector.Y, z), Vector3.new(0,0,0)) -- CFrame.new(xc, univ_cframe.Y, xz) * CFrame.Angles(0, math.rad(90) - 40, 0)
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestPlaceStructure"):InvokeServer(unpack(args))


        end
    end,
})
main_base_locals.descriptlogwallblueprintParagraph = BaseTab:CreateParagraph({Title = "Note:", Content = "Placement is based on the number of Log Wall Blueprints you have.\n40 Walls ~ 75 studs radius\n70 Walls ~ 130 studs radius (MAX)\nTorches are not necessary."})

main_base_locals.decoDivider2 = BaseTab:CreateDivider()
main_base_locals.baseSection21 = BaseTab:CreateSection("SkyBase:")

create_exp_UI()
task.wait()
local _interface = game.Players.LocalPlayer.PlayerGui.Interface_i
_interface.Enabled = false
task.wait(1)
-- exp UI toggle
local skybaseToggle = BaseTab:CreateToggle({
    Name = "Enable Interface Interaction",
    CurrentValue = false,
    Flag = "Toggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
    Callback = function(Value)
        interface_flag = Value
        if interface_flag then
            Rayfield:Notify({
                Title = "Notification",
                Content = "Skybase Interface enabled",
                Duration = 7,
                Image = 4483362458,
            })
   
            task.wait(2)

            --_interface.Enabled = true

            --local _interface = game.Players.LocalPlayer.PlayerGui.Interface_i

            local UIS = game:GetService("UserInputService")
            local frame = _interface.HolderFrame
            local dragToggle = nil
            local dragSpeed = 20
            local dragStart = nil
            local startPos = nil

            --// DRAG SERVICE

            local function updateInput(input)
                local delta = input.Position - dragStart
                local position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
                game:GetService("TweenService"):Create(frame, TweenInfo.new(0.30), {Position = position}):Play()
            end

            frame.InputBegan:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
                    dragToggle = true
                    dragStart = input.Position
                    startPos = frame.Position
                    input.Changed:Connect(function()
                        if (input.UserInputState == Enum.UserInputState.End) then
                            dragToggle = false
                        end
                    end)
                end
            end)

            UIS.InputChanged:Connect(function(input)
                if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and dragToggle then
                    updateInput(input)
                end
            end)

            --// MAIN CREATE FUNCTION(S) & local vars

            local sky_ui_locals_ = {
                create_plat_button = "create_plat_button",
                delete_plat_button = "delete_plat_button",
                move_plat_up = "move_plat_up",
                move_plat_down = "move_plat_down",
                move_plat_left = "move_plat_left",
                move_plat_right = "move_plat_right",
                move_plat_forward = "move_plat_forward",
                move_plat_back = "move_plat_back",
                length_index = "length_index",
                width_index = "width_index",
                colorsframe = "colorsframe",
                color1 = "color1",
                color2 = "color2",
                color3 = "color3",
                color_def = "color_def",
                color_activate = "color_activate",
                color_exit = "color_exit",
            }

            sky_ui_locals_.create_plat_button = frame.maininnerFrame:FindFirstChild("TextButtoncreate")
            sky_ui_locals_.delete_plat_button = frame.maininnerFrame:FindFirstChild("TextButtondelete")
            sky_ui_locals_.move_plat_up = frame.circledirectional:FindFirstChild("TextButtonUP")
            sky_ui_locals_.move_plat_down = frame.circledirectional:FindFirstChild("TextButtonDOWN")
            sky_ui_locals_.move_plat_left = frame.circledirectional:FindFirstChild("TextButtonLEFT")
            sky_ui_locals_.move_plat_right = frame.circledirectional:FindFirstChild("TextButtonRIGHT")
            sky_ui_locals_.move_plat_forward = frame.circledirectional:FindFirstChild("TextButtonFORWARD")
            sky_ui_locals_.move_plat_back = frame.circledirectional:FindFirstChild("TextButtonBACK")
            sky_ui_locals_.length_index = frame.maininnerFrame:FindFirstChild("TextBoxLength")
            sky_ui_locals_.width_index = frame.maininnerFrame:FindFirstChild("TextBoxWidth")

            sky_ui_locals_.colorsframe = frame:FindFirstChild("colorsFrame")
            sky_ui_locals_.color1 = sky_ui_locals_.colorsframe:FindFirstChild("COLORSELECTwhite")
            sky_ui_locals_.color2 = sky_ui_locals_.colorsframe:FindFirstChild("COLORSELECTpink")
            sky_ui_locals_.color3 = sky_ui_locals_.colorsframe:FindFirstChild("COLORSELECTyellow")
            sky_ui_locals_.color_def = sky_ui_locals_.colorsframe:FindFirstChild("COLORSELECTdefault")

            sky_ui_locals_.color_activate = sky_ui_locals_.colorsframe:FindFirstChild("coloractivButton")
            sky_ui_locals_.color_exit = sky_ui_locals_.colorsframe:FindFirstChild("COLORexit")

            sky_ui_locals_.delete_plat_button.Visible = false
            sky_ui_locals_.color1.Visible = false
            sky_ui_locals_.color2.Visible = false
            sky_ui_locals_.color3.Visible = false
            sky_ui_locals_.color_def.Visible = false
            sky_ui_locals_.color_exit.Visible = false
            sky_ui_locals_.color_activate.Visible = true

            -- inputs

            local lengthtextBox = frame.maininnerFrame:FindFirstChild("TextBoxLength")

            local function allowOnlyNumbers()
                lengthtextBox.Text = string.gsub(lengthtextBox.Text, "%D", "")
            end

            lengthtextBox:GetPropertyChangedSignal("Text"):Connect(allowOnlyNumbers)

            local widthtextBox = frame.maininnerFrame:FindFirstChild("TextBoxWidth")

            local function allowOnlyNumbers2()
                widthtextBox.Text = string.gsub(widthtextBox.Text, "%D", "")
            end	

            widthtextBox:GetPropertyChangedSignal("Text"):Connect(allowOnlyNumbers2)

            -- Creating general platform

            local function createPlatform()
                print("attempt")
            
                local my_current_pos = HRP.CFrame
                local length_input = sky_ui_locals_.length_index.Text
                local width_input = sky_ui_locals_.width_index.Text
            
                if length_input == "" then
                    length_input = 10
                end
            
                if width_input == "" then
                    width_input = 10
                end
            
                local platPart = Instance.new("Part") do
                    platPart.Name = "Grass"
                    platPart.BrickColor = BrickColor.new("Parsley green")
                    platPart.brickColor = BrickColor.new("Parsley green")
                    platPart.Parent = workspace.Map.Ground
                    platPart.CanCollide = true
                    platPart.CanQuery = true
                    platPart.CanTouch = true
                    platPart.Anchored = true
                    platPart.Transparency = 0.5
                    platPart.BottomSurface = Enum.SurfaceType.Inlet
                    platPart.Material = Enum.Material.Grass
                    platPart.Position = vector.create(my_current_pos.Position.X, 2, my_current_pos.Position.Z)
                    platPart.Size = vector.create(tonumber(length_input),0.6,tonumber(width_input))
                    platPart.TopSurface = Enum.SurfaceType.Smooth
                end
            
            end


            sky_ui_locals_.create_plat_button.MouseButton1Click:Connect(function()
                createPlatform()
                print("platform created")
                task.wait()
                sky_ui_locals_.create_plat_button.Selectable = false
                sky_ui_locals_.create_plat_button.Active = false
                sky_ui_locals_.create_plat_button.Interactable = false
                sky_ui_locals_.create_plat_button.Visible = false
                sky_ui_locals_.delete_plat_button.Visible = true
            end)

            -- deleting and replacing platform button

            local function deletePlatform()
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                        ground:Destroy()
                        print("deleted")
                        
                    end
                end
            
            end

            sky_ui_locals_.delete_plat_button.MouseButton1Click:Connect(function()
                deletePlatform()
                sky_ui_locals_.create_plat_button.Selectable = true
                sky_ui_locals_.create_plat_button.Active = true
                sky_ui_locals_.create_plat_button.Interactable = true
                sky_ui_locals_.create_plat_button.Visible = true
                sky_ui_locals_.delete_plat_button.Visible = false
                task.wait()
            end)

            -- move plat UP

            local function movePlatUp()
            
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X, prev_pos.Y + 0.5, prev_pos.Z)
                    ground.Position = new_pos
                    print("moved up")
                    end
                
                end
            
            end

            sky_ui_locals_.move_plat_up.MouseButton1Click:Connect(function()
                movePlatUp()
                task.wait()
            end)

            -- move plat DOWN

            local function movePlatDown()
            
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X, prev_pos.Y - 0.5, prev_pos.Z)
                    ground.Position = new_pos
                    print("moved down")
                    end
                
                end
            
            end

            sky_ui_locals_.move_plat_down.MouseButton1Click:Connect(function()
                movePlatDown()
                task.wait()
            end)

            -- move plat LEFT

            local function movePlatLeft()
            
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X - 0.5, prev_pos.Y, prev_pos.Z)
                    ground.Position = new_pos
                    print("moved left")
                    end
                
                end
            
            end	

            sky_ui_locals_.move_plat_left.MouseButton1Click:Connect(function()
                movePlatLeft()
                task.wait()
            end)

            -- move plat RIGHT

            local function movePlatRight()
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X + 0.5, prev_pos.Y, prev_pos.Z)
                    ground.Position = new_pos
                    print("moved right")
                    end
                
                end
            
            end

            sky_ui_locals_.move_plat_right.MouseButton1Click:Connect(function()
                movePlatRight()
                task.wait()
            end)

            -- move plat FORWARD

            local function movePlatForward()
            
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X, prev_pos.Y, prev_pos.Z + 0.5)
                    ground.Position = new_pos
                    print("moved forward")
                    end
                
                end
            
            end	

            sky_ui_locals_.move_plat_forward.MouseButton1Click:Connect(function()
                movePlatForward()
                task.wait()
            end)

            -- move plat BACKWARD

            local function movePlatBackward()
            
                for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                    
                    local prev_pos = ground.Position
                    local new_pos = vector.create(prev_pos.X, prev_pos.Y, prev_pos.Z - 0.5)
                    ground.Position = new_pos
                    print("moved backward")
                    end
                
                end
            
            end	

            sky_ui_locals_.move_plat_back.MouseButton1Click:Connect(function()
                movePlatBackward()
                task.wait()
            end)
            task.wait()

            local function changeColorWhite()
	
	            for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                
	            	    ground.BrickColor = BrickColor.new("White")
                    end
                
	            end
	
            end

            sky_ui_locals_.color1.MouseButton1Click:Connect(function()
            	changeColorWhite()
            	task.wait()
            end)

            local function changeColorPink()
            
            	for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                
            		    ground.BrickColor = BrickColor.new("Light pink")
                    end
                
            	end
            end

            sky_ui_locals_.color2.MouseButton1Click:Connect(function()
            	changeColorPink()
            	task.wait()
            end)

            local function changeColorYellow()
            	for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                
            		    ground.BrickColor = BrickColor.new("Cool yellow")
                    end
                
            	end
            end

            sky_ui_locals_.color3.MouseButton1Click:Connect(function()
            	changeColorYellow()
            	task.wait()
            end)

            local function changeColorDefault()
            	for _, ground in pairs(workspace.Map.Ground:GetChildren()) do

                    if ground.Transparency == 0.5 then
                
            		    ground.BrickColor = BrickColor.new("Parsley green")
                    end
                
            	end
            end

            sky_ui_locals_.color_def.MouseButton1Click:Connect(function()
            	changeColorDefault()
            	task.wait()
            end)

            local function colorsExit()
            	sky_ui_locals_.color1.Visible = false
            	sky_ui_locals_.color2.Visible = false
            	sky_ui_locals_.color3.Visible = false
            	sky_ui_locals_.color_def.Visible = false
            	sky_ui_locals_.color_exit.Visible = false
            	sky_ui_locals_.color_activate.Visible = true
            end

            sky_ui_locals_.color_exit.MouseButton1Click:Connect(function()
            	colorsExit()
            	task.wait()
            end)

            local function colorsActivate()
            	sky_ui_locals_.color1.Visible = true
            	sky_ui_locals_.color2.Visible = true
            	sky_ui_locals_.color3.Visible = true
            	sky_ui_locals_.color_def.Visible = true
            	sky_ui_locals_.color_exit.Visible = true
            	sky_ui_locals_.color_activate.Visible = false
            end

            sky_ui_locals_.color_activate.MouseButton1Click:Connect(function()
            	colorsActivate()
            	task.wait()
            end)
   
        end 
            
        if interface_flag == false then
            Rayfield:Notify({
                Title = "- WARNING -",
                Content = "Skybase Interface disabled - Multiple Platforms Possible!",
                Duration = 12,
                Image = 4483362458,
            })

            task.wait()
            --_interface.Enabled = false
        end
        task.wait()
   
    end,
})

local basetab_warnlocals = {
    warnlabel1 = "warnlabel1",
    warnlabel2 = "warnlabel2",
    warnlabel3 = "warnlabel3",
    warnlabel4 = "warnlabel4",
}

basetab_warnlocals.warnlabel1 = BaseTab:CreateLabel("**ONLY ENABLE THIS TOGGLE ONCE**", 0)
basetab_warnlocals.warnlabel2 = BaseTab:CreateLabel("Then, select between Show or Hide Interface below", 0)
basetab_warnlocals.warnlabel3 = BaseTab:CreateLabel("**YOU WILL CREATE MULTIPLE PLATFORMS AND LAG**", 0)
basetab_warnlocals.warnlabel4 = BaseTab:CreateLabel("**work in progress :) thanks**", 0)

local showskybaseButton = BaseTab:CreateButton({
    Name = "Show Interface",
    Callback = function()
        _interface.Enabled = true
        task.wait()
    end,
})

local removeskybaseButton = BaseTab:CreateButton({
    Name = "Hide Interface",
    Callback = function()
        _interface.Enabled = false
        task.wait()
    end,
})

-- Extras tab create 

local extrastab_locals = {
    warnlabel1ex = "warnlabel1ex",
    warnlabel2ex = "warnlabel2ex",
    mainextrasSection = "mainextrasSection",
    craftingmenuButton = "craftingmenuButton",
    crafting_menu_path = "crafting_menu_path",
    fairyflowersmenuButton = "fairyflowersmenuButton",
    flowerfairy_menu_path = "flowerfairy_menu_path",
    skilltoolsmenuButton = "skilltoolsmenuButton",
    skilltool_menu_path = "skilltool_menu_path",
    decoSection = "decoSection",
    furnituremenuButton = "furnituremenuButton",
    furn_menu_path = "furn_menu_path",
    hallSection = "hallSection",
    haloweencostumesmenuButton = "haloweencostumesmenuButton",
    halloweencostume_path = "halloweencostume_path",
    chrisSection = "chrisSection",
    santamenuButton = "santamenuButton",
    santasack_path = "santasack_path",

}

--local Paragraph = Tab:CreateParagraph({Title = "Paragraph Example", Content = "Paragraph Example"})

extrastab_locals.warnlabel1ex = ExtrasTab:CreateParagraph({Title = "NOTE:", Content = "Before you enable any menus, you MUST open the Crafting Table menu manually atleast once :)" })

extrastab_locals.mainextrasSection = ExtrasTab:CreateSection("Main/Crafting:")

extrastab_locals.craftingmenuButton = ExtrasTab:CreateButton({
    Name = "Show Crafting Table",
    Callback = function()
        extrastab_locals.crafting_menu_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.CraftingTable

        extrastab_locals.crafting_menu_path.Visible = true
        extrastab_locals.crafting_menu_path.Active = true
    end,
})

extrastab_locals.fairyflowersmenuButton = ExtrasTab:CreateButton({
    Name = "Show Flower Menu (Fairy)",
    Callback = function()
        extrastab_locals.flowerfairy_menu_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.Flower

        extrastab_locals.flowerfairy_menu_path.Visible = true
        extrastab_locals.flowerfairy_menu_path.Active = true
    end,
})

extrastab_locals.skilltoolsmenuButton = ExtrasTab:CreateButton({
    Name = "Show Buy Skill Tools",
    Callback = function()
        extrastab_locals.skilltool_menu_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.ToolSmith

        extrastab_locals.skilltool_menu_path.Visible = true
        extrastab_locals.skilltool_menu_path.Active = true
    end,
})

extrastab_locals.decoSection = ExtrasTab:CreateSection("Deco:")

extrastab_locals.furnituremenuButton = ExtrasTab:CreateButton({
    Name = "Show Furniture Menu",
    Callback = function()
        extrastab_locals.furn_menu_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.Furniture

        extrastab_locals.furn_menu_path.Visible = true
        extrastab_locals.furn_menu_path.Active = true
    end,
})

extrastab_locals.hallSection = ExtrasTab:CreateSection("Halloween:")

extrastab_locals.haloweencostumesmenuButton = ExtrasTab:CreateButton({
    Name = "Halloween Costumes Menu",
    Callback = function()
        extrastab_locals.halloweencostume_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.HalloweenCostumesFrame

        extrastab_locals.halloweencostume_path.Visible = true
        extrastab_locals.halloweencostume_path.Active = true
    end,
})

extrastab_locals.chrisSection = ExtrasTab:CreateSection("Christmas:")

extrastab_locals.santamenuButton = ExtrasTab:CreateButton({
    Name = "Santa Sack Menu",
    Callback = function()
        extrastab_locals.santasack_path = game:GetService("Players").LocalPlayer.PlayerGui.Interface.SantaSack

        extrastab_locals.santasack_path.Visible = true
        extrastab_locals.santasack_path.Active = true
    end,
})

local secretTabsection = ExtrasTab:CreateSection("Secret:")

local current_sec_value = ""
local secretTextInput = ExtrasTab:CreateInput({
    Name = "Dev Password",
    CurrentValue = "",
    PlaceholderText = "¿ secret ¿",
    RemoveTextAfterFocusLost = true,
    Flag = "Input1",
    Callback = function(Text)
        current_sec_value = Text
        if current_sec_value == "punishpet" then                        -- The function that takes place when the input is changed


            local function ReturnPeople()
                local Names = {}

                for _, item in pairs(game:GetService("Players"):GetPlayers()) do
                    if item:IsA("Player") and not table.find(Names, item.Name) then
                        table.insert(Names, item.Name)
                    end
                
                end
            
                return Names
            end


            local punish_player_index
            local Dropdown = ExtrasTab:CreateDropdown({
                Name = "Players",
                Options = ReturnPeople(),
                CurrentOption = "",
                MultipleOptions = false,
                Flag = "Dropdown1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
                Callback = function(Options)
                    punish_player_index = Options[1]
                end,
            })                                            -- The variable (Text) is a string for the value in the text box


            local beartrapButton = ExtrasTab:CreateButton({
                Name = "Bear Trap Selected Player",
                Callback = function()
                    local beartrap = workspace.Structures:FindFirstChild("Bear Trap") or workspace.Structures:FindFirstChild("Volcanic Bear Trap")
                    local bear_prox = beartrap:WaitForChild("Main").ProximityAttachment.ProximityInteraction

                    if workspace:FindFirstChild(punish_player_index) then

                        for i = 1, 20 do
                            if not workspace:FindFirstChild(punish_player_index) then
                                break
                            end

	                        local args = {
	                        	beartrap
	                        }
	                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("RequestStartDraggingItem"):FireServer(unpack(args))
	                        beartrap:PivotTo(workspace:FindFirstChild(punish_player_index):FindFirstChild("HumanoidRootPart").CFrame * CFrame.new(0,-1,0))
	                        local args = {
	                        	beartrap
	                        }
	                        game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("StopDraggingItem"):FireServer(unpack(args))
                            task.wait()
                            bear_prox.HoldDuration = 0
                            task.wait(0.099)
	                        fireproximityprompt(bear_prox)
	                        task.wait(0.44)
                        end

                    end

                end,
            })


        end
    end,
})



--// credits tab create
local creditstab_locals = {cred_label1 = "creditlabel1",
    cred_label2 = "creditlabel2",
    cred_label3 = "creditlabel3",
    cred_label4 = "creditlabel4",
    cred_label5 = "creditlabel5",
    cred_label6 = "creditlabel6",
    cred_label7 = "creditlabel7",
    cred_label8 = "creditlabel8",
    cred_label9 = "creditlabel9",
    cred_label10 = "creditlabel10",
}
creditstab_locals.cred_label1 = CREDITS:CreateLabel("Developer: 4NTHOcyan", 0)
creditstab_locals.cred_label10 = CREDITS:CreateLabel("Copyright © 2026 4NTHOcyan", 0)
creditstab_locals.cred_label2 = CREDITS:CreateLabel("Find all my game menus on  Discord.gg/cWhpEDYPUB", 0)
creditstab_locals.cred_label3 = CREDITS:CreateLabel("or  rscripts.net/@4NTHOcyan", 0)
creditstab_locals.cred_label4 = CREDITS:CreateLabel("-----", 0)
creditstab_locals.cred_label5 = CREDITS:CreateLabel("Thanks for using Cyan-99! All of your support is helpful and appreciated.", 0) -- edit here 3/21/26
creditstab_locals.cred_label6 = CREDITS:CreateLabel("¡Gracias por usar Cyan-99! Todo su apoyo es útil y muy apreciado.", 0)
creditstab_locals.cred_label7 = CREDITS:CreateLabel("Cyan-99를 이용해 주셔서 감사합니다! 여러분의 모든 성원은 큰 도움이 되며, 깊이 감사드립니다.", 0)
creditstab_locals.cred_label8 = CREDITS:CreateLabel("Salamat sa paggamit ng Cyan-99! Malaking tulong at lubos ang inyong suporta.", 0)
creditstab_locals.cred_label9 = CREDITS:CreateParagraph({Title = "Legal Notice:", Content ="THE SOFTWARE IS PROVIDED 'AS IS', WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE."})

end