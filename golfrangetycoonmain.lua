if game.PlaceId == 18838109781 then


    local _Version = "Cyan-SimpleGolf"

        --// call Library
    local Mercury = loadstring(game:HttpGet("https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua"))()

    local GUI = Mercury:Create{
        Name = _Version,
        Size = UDim2.fromOffset(600, 400),
        Theme = Mercury.Themes.Aqua,
        Link = "http://xyz.Cyan-SimpleGolf-v1.0/4NTHOcyan/github?g-r-t",
    }

    --// Local VAR

    local my_person = game.Players.LocalPlayer
    local roott = my_person.Character.HumanoidRootPart

    local my_name_in_W = game.Players.LocalPlayer.Name
    local my_folder_in_W = tostring(my_name_in_W).."Tycoon"

    local moneyy = game.Workspace.MyGame.Generated[my_folder_in_W]

    local collectingg = false
    local touchingg = false
    local actingg = false
    local runningg = false

    function collect_moneyy() --// collect money automatically 

        task.wait()
        for i, v in pairs(moneyy:GetChildren()) do
            if v:IsA("Model") and string.find(v.Name, "MoneyPickup2") then

                local Part = v:FindFirstChild("Part")
                local ball = Part:FindFirstChild("DetectionBall")

                if Part ~= nil and ball ~= nil then

                    firetouchinterest(roott, ball, 0)
                    task.wait()
                    firetouchinterest(roott, ball, 1)
                else
                    continue
                end   
            end

        end

    end


    function auto_buy_buttons()

        task.wait()

        for i, v in pairs(moneyy:GetChildren()) do

            if v:IsA("Model") then

                local inner_button = v
                for _, k in pairs(inner_button:GetChildren()) do

                    if k:IsA("Model") and string.find(k.Name, "BuyButton") then

                        local press_button = k
                        for _, B in pairs(press_button:GetChildren()) do

                            if B:IsA("Part") and string.find(B.Name, "Button") then

                                firetouchinterest(roott, B, 0)
                                task.wait()
                                firetouchinterest(roott, B, 1)

                            else
                                continue

                            end

                        end

                    else
                        continue    
                    end

                end
            task.wait()
            else
                continue 
            end

        end

    end


    function permanent_walkspeed()

        local run_person = my_person.Character
        run_person.Humanoid.WalkSpeed = 66

    end


    ----------
    --// Main Tab

    GUI:Notification{
        Title = "Welcome!",
        Text = "Thanks for using Cyan-SimpleGolf by 4NTHOcyan | Please do not hinder the progress of other players :)",
        Duration = 10,
        Callback = function() end
    }

    local MAINTAB = GUI:Tab{
        Name = "Main",
        Icon = "rbxassetid://2795572800",
    }

    MAINTAB:Toggle{

        Name = "Continuous Collect Money",
        StartingState = false,
        Description = "$ Turn on immediately for best results if you have a large Range $",
        Callback = function(state) 
        
            collectingg = state

            if collectingg == true then
                GUI:Notification{
                    Title = "Notification",
                    Text = "Collect Money enabled",
                    Duration = 8,
                    Callback = function() end
                }
            end

            while collectingg do

                pcall(collect_moneyy)

            end
        
        end

    }

    MAINTAB:Toggle{

        Name = "Auto Buy Upgrades",
        StartingState = false,
        Description = "Automatically buy your upgrades and Rebirth",
        Callback = function(state) 
        
            touchingg = state

            if touchingg == true then

                GUI:Notification{
                    Title = "Notification",
                    Text = "Auto Buy enabled",
                    Duration = 8,
                    Callback = function() end
                }

            end

            while touchingg do

                auto_buy_buttons()

            end
        
        end

    }


    MAINTAB:Toggle{

        Name = "Super Run",
        StartingState = false,
        Description = "Makes you infinitely fast!",
        Callback = function(state) 
        
            runningg = state

            if runningg == true then

                GUI:Notification{
                    Title = "Notification",
                    Text = "Super Run enabled",
                    Duration = 8,
                    Callback = function() end
                }

            end

            while runningg do

                task.wait()
                permanent_walkspeed()

            end
        
        end

    }


    


end



