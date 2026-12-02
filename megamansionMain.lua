if game.PlaceId == 8328351891 then

    local _Version = "Cyan Mega v1"

    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()


    local Window = Rayfield:CreateWindow({
       Name = _Version,
       Icon = 0, -- Icon in Topbar. Can use Lucide Icons (string) or Roblox Image (number). 0 to use no icon (default).
       LoadingTitle = _Version,
       LoadingSubtitle = "by 4NTHOcyan",
       ShowText = "Rayfield", -- for mobile users to unhide Rayfield, change if you'd like
       Theme = "Amethyst", -- Check https://docs.sirius.menu/rayfield/configuration/themes

       ToggleUIKeybind = "K", -- The keybind to toggle the UI visibility (string like "K" or Enum.KeyCode)

       DisableRayfieldPrompts = true,
       DisableBuildWarnings = true, -- Prevents Rayfield from emitting warnings when the script has a version mismatch with the interface.

       ConfigurationSaving = {
          Enabled = false,
          FolderName = nil, -- Create a custom folder for your hub/game
          FileName = "Big Hub"
       },

       Discord = {
          Enabled = false, -- Prompt the user to join your Discord server if their executor supports it
          Invite = "cWhpEDYPUB", -- The Discord invite code, do not include Discord.gg/. E.g. Discord.gg/ ABCD would be ABCD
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

    -- Local VARs
    local player = game.Players.LocalPlayer
    local charr = player.Character
    local HRP = charr:FindFirstChild("HumanoidRootPart")

    local MY_COLOR

    local level_one_color = workspace["Zednov's Tycoon Kit"].Tycoons -- .Green.Buttons.Level1

    for _, v in pairs(level_one_color:GetChildren()) do  --// Main locate server color
    
    	if v:IsA("Model") then
        
    		for _, m in pairs(v:GetChildren()) do
            
    			if m:IsA("Model") and string.find(m.Name, "Buttons") then

                    MY_COLOR = v.Name
                    -- print(MY_COLOR)

                else
                    continue
                    --print("No color found...")        
                end

    		end

    	else
    		continue	
    	end

    end


    local index1

    local function ReturnPeople()
        local Names = {}

        for _, item in pairs(game:GetService("Players"):GetPlayers()) do
            if item:IsA("Model") and not table.find(Names, item.Name) then
                table.insert(Names, item.Name)

            elseif item:IsA("Player") and not table.find(Names, item.Name) then
                table.insert(Names, item.Name)
            end

        end

        return Names
    end


    local level_one_objs = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Buttons.Level1 -- mansion
    local level_two_objs = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Buttons.Level2 -- beach
    local level_three_objs = workspace.ClientButtons -- penthouse
    local level_four_objs = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Buttons.Level4 -- tropical
    local level_five_objs = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Buttons.Level5 -- yacht

    local shop_ui = game:GetService("Players").LocalPlayer.PlayerGui.UI.Store
    local mailbox = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Essentials.Giver
    local my_spawn = workspace["Zednov's Tycoon Kit"].Tycoons[MY_COLOR].Essentials.Spawn

    local autobuy = false -- auto buy flag Mansion
    local autobuy2 = false -- auto buy flag Beachhouse
    local autobuy3 = false -- auto buy penthouse flag
    local autobuy4 = false -- tropical house flag
    local autobuy5 = false -- yacht flag

    local showshop = false  -- show shop flag
    local autocollect = false -- auto collect money flag

    local MansionButtonfun = false -- WIP AB/tele flag


    -----------------------------------------------------------------------
    --local driveway = workspace["Zednov's Tycoon Kit"].Tycoons.Green.Buttons.Level1.Driveway.Head -- level 1, model, part w ti
    -- player inside of randomized color , must contain buttons folder



    Rayfield:Notify({
        Title = "Welcome!",
        Content = "Thanks for using CyanHub by 4NTHOcyan",
        Duration = 6.5,
        Image = 4483362458,
    })


    local PlayerTab = Window:CreateTab("Player", "user")
    local TeleTab = Window:CreateTab("Teleport", "grip")
    local MansionTab = Window:CreateTab("Mansion", "warehouse")
    local BeachTab = Window:CreateTab("Beach House", "waves")
    local PentTab = Window:CreateTab("Penthouse", 4483362458)
    local TropicalTab = Window:CreateTab("Tropical House", "shell")
    local YachtTab = Window:CreateTab("Yacht", "sailboat")


    --// Mansion Tab Create

    local MansionInfoLabel = MansionTab:CreateLabel("⚠ ONLY USE WHEN AT YOUR PROPERTY ⚠", "circle-alert") -- Title, Icon, Color, IgnoreTheme

    local ABToggle = MansionTab:CreateToggle({
       Name = "Auto Buy",
       CurrentValue = false,
       Flag = "BuyToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autobuy = Value

            if autobuy then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Buy enabled (MANSION)",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while autobuy do

                for _, I in pairs(level_one_objs:GetChildren()) do

                    if I:IsA("Model") then

                        for _, B in pairs(I:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Head") then

                                firetouchinterest(HRP, B, 0)
                                task.wait()
                                firetouchinterest(HRP, B, 1)

                            end

                        end

                    end

                end

            end

       end,
    })
    local InfoMansionSection = MansionTab:CreateSection("AUTO BUY DISABLES IF TELEPORT USED")

    local Infoproperties = PlayerTab:CreateSection("Properties:")
    local DSToggle = PlayerTab:CreateToggle({
       Name = "Disable Shop Popup",
       CurrentValue = false,
       Flag = "ShopToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            showshop = Value

            if showshop then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Disabled Shop",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while showshop do

                shop_ui.Position = UDim2.new(0,0, -2, 0)
                shop_ui.Visible = false
                task.wait()

            end

       end,
    })


    local ACMToggle = PlayerTab:CreateToggle({
       Name = "Auto Collect Money",
       CurrentValue = false,
       Flag = "MoneyToggle1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autocollect = Value

            if autocollect then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Collect Money enabled",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while autocollect do

                firetouchinterest(HRP, mailbox, 0)
                task.wait()
                firetouchinterest(HRP, mailbox, 1)
                task.wait(1)

            end

       end,
    })

    --// Player tab create
    local Infoproperties = PlayerTab:CreateSection("Player:")
    local SpeedSlider = PlayerTab:CreateSlider({
        Name = "Speed",
        Range = {18, 200},
        Increment = 4,
        Suffix = "",
        CurrentValue = 18,
        Flag = "SpeedSlider1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(Value)
        
            charr.Humanoid.WalkSpeed = Value

        end,
    })

    local JumpSlider = PlayerTab:CreateSlider({
        Name = "Jump",
        Range = {7, 200},
        Increment = 4,
        Suffix = "",
        CurrentValue = 7,
        Flag = "JumpSlider1", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
        Callback = function(Value)
        
            charr.Humanoid.JumpHeight = Value
            charr.Humanoid.JumpPower = Value

        end,
    })

    local windowKB = PlayerTab:CreateKeybind({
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

    local themesDropdown = PlayerTab:CreateDropdown({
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

    --// Beach house Tab create

    local BeachInfoLabel = BeachTab:CreateLabel("⚠ ONLY USE WHEN AT YOUR PROPERTY ⚠", "circle-alert") -- Title, Icon, Color, IgnoreTheme

    local AB2Toggle = BeachTab:CreateToggle({
       Name = "Auto Buy",
       CurrentValue = false,
       Flag = "BuyToggle2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autobuy2 = Value

            if autobuy2 then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Buy enabled (BEACH HOUSE)",
                    Duration = 5,
                    Image = 4483362458,
                })

                ABToggle:Set(false)
                AB3Toggle:Set(false)
                AB4Toggle:Set(false)
                AB5Toggle:Set(false)
            end

            while autobuy2 do

                for _, I in pairs(level_two_objs:GetChildren()) do

                    if I:IsA("Model") then

                        for _, B in pairs(I:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Head") then

                                firetouchinterest(HRP, B, 0)
                                task.wait()
                                firetouchinterest(HRP, B, 1)

                            end

                        end

                    end

                end

            end

       end,
    })
    local InfoBeachSection = BeachTab:CreateSection("AUTO BUY DISABLES IF TELEPORT USED")

    --// Penthouse Tab

    local PentInfoLabel = PentTab:CreateLabel("⚠ ONLY USE WHEN AT YOUR PROPERTY ⚠", "circle-alert") -- Title, Icon, Color, IgnoreTheme

    local AB3Toggle = PentTab:CreateToggle({
       Name = "Auto Buy",
       CurrentValue = false,
       Flag = "BuyToggle2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autobuy3 = Value

            if autobuy3 then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Buy enabled (PENTHOUSE)",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while autobuy3 do

                for _, I in pairs(level_three_objs:GetChildren()) do

                    if I:IsA("Model") then

                        for _, B in pairs(I:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Head") then

                                firetouchinterest(HRP, B, 0)
                                task.wait()
                                firetouchinterest(HRP, B, 1)

                            end

                        end

                    end

                end

            end

       end,
    })
    local InfoPentSection = PentTab:CreateSection("AUTO BUY DISABLES IF TELEPORT USED")

    --// Tropical Tab create

    local TropInfoLabel = TropicalTab:CreateLabel("⚠ ONLY USE WHEN AT YOUR PROPERTY ⚠", "circle-alert") -- Title, Icon, Color, IgnoreTheme

    local AB4Toggle = TropicalTab:CreateToggle({
       Name = "Auto Buy",
       CurrentValue = false,
       Flag = "BuyToggle2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autobuy4 = Value

            if autobuy4 then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Buy enabled (TROPICAL)",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while autobuy4 do

                for _, I in pairs(level_four_objs:GetChildren()) do

                    if I:IsA("Model") then

                        for _, B in pairs(I:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Head") then

                                firetouchinterest(HRP, B, 0)
                                task.wait()
                                firetouchinterest(HRP, B, 1)

                            end

                        end

                    end

                end

            end

       end,
    })
    local InfoTropSection = TropicalTab:CreateSection("AUTO BUY DISABLES IF TELEPORT USED")

    --// Yacht tab create

    local YachtInfoLabel = YachtTab:CreateLabel("⚠ ONLY USE WHEN AT YOUR PROPERTY ⚠", "circle-alert") -- Title, Icon, Color, IgnoreTheme

    local AB5Toggle = YachtTab:CreateToggle({
       Name = "Auto Buy",
       CurrentValue = false,
       Flag = "BuyToggle2", -- A flag is the identifier for the configuration file; make sure every element has a different flag if you're using configuration saving to ensure no overlaps
       Callback = function(Value)
            autobuy5 = Value

            if autobuy5 then
                Rayfield:Notify({
                    Title = "Notification",
                    Content = "Auto Buy enabled (YACHT)",
                    Duration = 5,
                    Image = 4483362458,
                })
            end

            while autobuy5 do

                for _, I in pairs(level_five_objs:GetChildren()) do

                    if I:IsA("Model") then

                        for _, B in pairs(I:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Head") then

                                firetouchinterest(HRP, B, 0)
                                task.wait()
                                firetouchinterest(HRP, B, 1)

                            end

                        end

                    end

                end

            end

       end,
    })
    local InfoYachtSection = YachtTab:CreateSection("AUTO BUY DISABLES IF TELEPORT USED")

    --// Teleport Tab create

    local InfoteleSection = TeleTab:CreateSection("LOCATION MUST BE UNLOCKED TO USE")

    local MansionButton = TeleTab:CreateButton({
        Name = "Mansion 1",
        Callback = function()

            local args = {
    	        "Level1"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("LocationTeleport"):FireServer(unpack(args))

            ABToggle:Set(false)
            AB2Toggle:Set(false)
            AB3Toggle:Set(false)
            AB4Toggle:Set(false)
            AB5Toggle:Set(false)
        end,
    })

    local BeachButton = TeleTab:CreateButton({
        Name = "Beach House 2",
        Callback = function()

            local args = {
    	        "Level2"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("LocationTeleport"):FireServer(unpack(args))

            ABToggle:Set(false)
            AB2Toggle:Set(false)
            AB3Toggle:Set(false)
            AB4Toggle:Set(false)
            AB5Toggle:Set(false)
        end,
    })

    local PentButton = TeleTab:CreateButton({
        Name = "Penthouse",
        Callback = function()

            local args = {
    	        "Level3"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("LocationTeleport"):FireServer(unpack(args))

            ABToggle:Set(false)
            AB2Toggle:Set(false)
            AB3Toggle:Set(false)
            AB4Toggle:Set(false)
            AB5Toggle:Set(false)
        end,
    })

    local TropButton = TeleTab:CreateButton({
        Name = "Tropical House 4",
        Callback = function()

            local args = {
    	        "Level4"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("LocationTeleport"):FireServer(unpack(args))

            ABToggle:Set(false)
            AB2Toggle:Set(false)
            AB3Toggle:Set(false)
            AB4Toggle:Set(false)
            AB5Toggle:Set(false)
        end,
    })

    local YachtButton = TeleTab:CreateButton({
        Name = "Mega Yacht 5 (New)",
        Callback = function()

            local args = {
    	        "Level5"
            }
            game:GetService("ReplicatedStorage"):WaitForChild("RemoteEvents"):WaitForChild("LocationTeleport"):FireServer(unpack(args))

            ABToggle:Set(false)
            AB2Toggle:Set(false)
            AB3Toggle:Set(false)
            AB4Toggle:Set(false)
            AB5Toggle:Set(false)
        end,
    })

end 