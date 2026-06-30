-- [[ TSUM Beta Fast Root Scanner ]]
-- Author: By Fantom

local CoreGui = game:GetService("CoreGui")

if CoreGui:FindFirstChild("RyzenScannerGui") then
    CoreGui.RyzenScannerGui:Destroy()
end

local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "RyzenScannerGui"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 480, 0, 360)
MainFrame.Position = UDim2.new(0.5, -240, 0.5, -180)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BackgroundTransparency = 0.15
MainFrame.Active = true
MainFrame.Draggable = true

local mainCorner = Instance.new("UICorner", MainFrame)
mainCorner.CornerRadius = UDim.new(0, 12)

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "tsum beta | Fast Scanner"
Title.Font = Enum.Font.GothamBold
Title.TextColor3 = Color3.fromRGB(0, 255, 150)
Title.TextSize = 16
Title.BackgroundTransparency = 1

-- Фон 💸
local MoneyBackground = Instance.new("TextLabel", MainFrame)
MoneyBackground.Size = UDim2.new(1, 0, 1, -40)
MoneyBackground.Position = UDim2.new(0, 0, 0, 40)
MoneyBackground.Text = "💸   💸       💸\n   💸     💸   \n💸    💸      💸"
MoneyBackground.Font = Enum.Font.GothamBold
MoneyBackground.TextSize = 28
MoneyBackground.TextColor3 = Color3.fromRGB(255, 255, 255)
MoneyBackground.TextTransparency = 0.9
MoneyBackground.BackgroundTransparency = 1
MoneyBackground.TextWrapped = true

local ScrollLog = Instance.new("ScrollingFrame", MainFrame)
ScrollLog.Size = UDim2.new(1, -20, 1, -110)
ScrollLog.Position = UDim2.new(0, 10, 0, 50)
ScrollLog.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ScrollLog.BackgroundTransparency = 0.4
ScrollLog.CanvasSize = UDim2.new(0, 0, 6, 0)
ScrollLog.ScrollBarThickness = 6
Instance.new("UICorner", ScrollLog)

local LogText = Instance.new("TextBox", ScrollLog)
LogText.Size = UDim2.new(1, -10, 1, 0)
LogText.Position = UDim2.new(0, 5, 0, 5)
LogText.BackgroundTransparency = 1
LogText.Text = "Нажми кнопку БЫСТРЫЙ СКАН..."
LogText.TextColor3 = Color3.fromRGB(230, 230, 230)
LogText.Font = Enum.Font.Code
LogText.TextSize = 12
LogText.TextXAlignment = Enum.TextXAlignment.Left
LogText.TextYAlignment = Enum.TextYAlignment.Top
LogText.ClearTextOnFocus = false
LogText.MultiLine = true
LogText.TextEditable = false

local ScanBtn = Instance.new("TextButton", MainFrame)
ScanBtn.Size = UDim2.new(0.45, 0, 0, 40)
ScanBtn.Position = UDim2.new(0.02, 0, 1, -50)
ScanBtn.Text = "БЫСТРЫЙ СКАН"
ScanBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 80)
ScanBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ScanBtn.Font = Enum.Font.GothamBold
Instance.new("UICorner", ScanBtn)

local ToggleButton = Instance.new("TextButton", ScreenGui)
ToggleButton.Size = UDim2.new(0, 100, 0, 35)
ToggleButton.Position = UDim2.new(0.02, 0, 0.1, 0)
ToggleButton.Text = "Показать/Скрыть"
ToggleButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
Instance.new("UICorner", ToggleButton)

ToggleButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- [[ ОБЛЕГЧЕННЫЙ СУПЕРБЫСТРЫЙ СКАНЕР ]]
ScanBtn.MouseButton1Click:Connect(function()
    LogText.Text = "Сканирование... Это займет секунду..."
    task.wait(0.1)
    
    local report = "=== КОРНЕВЫЕ ПАПКИ ИГРЫ (ОБЗОР ВЕРХНЕГО УРОВНЯ) ===\n\n"
    
    -- Смотрим только то, что лежит на поверхности Workspace (без ухода вглубь)
    report = report .. "[+] В Workspace найдено:\n"
    for _, v in pairs(workspace:GetChildren()) do
        report = report .. string.format(" • Имя: %s | Класс: %s\n", v.Name, v.ClassName)
        
        -- Если это папка, которая похожа на спавн или лут, заглянем на 1 шаг внутрь
        local n = string.lower(v.Name)
        if n:find("item") or n:find("drop") or n:find("spawn") or n:find("map") or n:find("game") then
            report = report .. "   └─ Содержимое папки (первые 3 объекта):\n"
            local cc = v:GetChildren()
            for i = 1, math.min(#cc, 3) do
                report = report .. string.format("      ▪ %s (%s)\n", cc[i].Name, cc[i].ClassName)
            end
        end
    end
    
    -- Проверим также ReplicatedStorage, где часто лежат шаблоны одежды
    report = report .. "\n[+] В ReplicatedStorage найдено:\n"
    local repStorage = game:GetService("ReplicatedStorage")
    for _, v in pairs(repStorage:GetChildren()) do
        if not v:IsA("RemoteEvent") and not v:IsA("RemoteFunction") then
            report = report .. string.format(" • %s (%s)\n", v.Name, v.ClassName)
        end
    end

    LogText.Text = report
end)
