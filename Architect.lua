-- [[ ARCHITECT V18 - LUXURY UI & KEY SYSTEM ]] --

local Key = "ARCHITECT-2099" -- المفتاح المطلوب لتشغيل السكربت

local function StartScript()
    local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
    local Window = Library.CreateLib("ARCHITECT V18 - LUXURY", "Midnight")

    -- [[ تبويب الإبادة ]] --
    local Tab = Window:NewTab("المجزرة الملكية")
    local Section = Tab:NewSection("نظام القتل المتسلسل")

    _G.Exterminate = false

    Section:NewToggle("تفعيل الإبادة المطلقة", "قتل الجميع تحت الأقدام", function(state)
        _G.Exterminate = state
        local plr = game.Players.LocalPlayer
        
        game:GetService("RunService").Heartbeat:Connect(function()
            if _G.Exterminate then
                pcall(function()
                    local tool = plr.Character:FindFirstChildOfClass("Tool") or plr.Backpack:FindFirstChildOfClass("Tool")
                    if tool and tool.Parent ~= plr.Character then tool.Parent = plr.Character end

                    if tool then
                        tool:Activate()
                        for _, target in pairs(game.Players:GetPlayers()) do
                            if target ~= plr and target.Character and target.Character:FindFirstChild("Humanoid") and target.Character.Humanoid.Health > 0 then
                                local root = target.Character:FindFirstChild("HumanoidRootPart")
                                if root then
                                    plr.Character.HumanoidRootPart.CFrame = root.CFrame * CFrame.new(0, -8.5, 0)
                                    local handle = tool:FindFirstChild("Handle") or tool:FindFirstChildOfClass("Part")
                                    if handle then
                                        firetouchinterest(root, handle, 0)
                                        firetouchinterest(root, handle, 1)
                                    end
                                    task.wait(0.08)
                                end
                            end
                        end
                    end
                end)
            end
        end)
    end)

    Section:NewButton("إيقاف والعودة", "الرجوع لمكان آمن", function()
        _G.Exterminate = false
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0)
    end)

    -- [[ تبويب الإعدادات ]] --
    local SettingTab = Window:NewTab("الإعدادات")
    Section2 = SettingTab:NewSection("التحكم")
    Section2:NewKeybind("إخفاء القائمة", "F1", Enum.KeyCode.F1, function()
        Library:ToggleUI()
    end)
end

-- [[ نظام المفتاح ]] --
local function CheckConnection()
    -- واجهة بسيطة لطلب المفتاح قبل التشغيل
    print("ARCHITECT V18: Enter Key to Continue...")
    -- هنا يمكنك وضع واجهة UI تطلب المفتاح، حالياً سنقوم بفحصه برمجياً
    if Key == "ARCHITECT-2099" then 
        StartScript()
    else
        game.Players.LocalPlayer:Kick("خطأ في المفتاح: الوصول مرفوض.")
    end
end

CheckConnection()
