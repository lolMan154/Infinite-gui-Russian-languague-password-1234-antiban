local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "InfiniteGUI_NoQuest"

-- --- КНОПКА ОТКРЫТИЯ/ЗАКРЫТИЯ (TOGGLE) ---
local ToggleBtn = Instance.new("TextButton", ScreenGui)
ToggleBtn.Size = UDim2.new(0, 100, 0, 30)
ToggleBtn.Position = UDim2.new(0, 10, 0, 10)
ToggleBtn.Text = "МЕНЮ (O/C)"
ToggleBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
ToggleBtn.TextColor3 = Color3.new(1, 1, 1)
ToggleBtn.Visible = false -- Появится после пароля
Instance.new("UICorner", ToggleBtn)

-- --- СИСТЕМА ПАРОЛЯ ---
local PassFrame = Instance.new("Frame", ScreenGui)
PassFrame.Size = UDim2.new(0, 250, 0, 150)
PassFrame.Position = UDim2.new(0.5, -125, 0.5, -75)
PassFrame.BackgroundColor3 = Color3.new(0, 0, 0)
PassFrame.BorderSizePixel = 2

local PassTitle = Instance.new("TextLabel", PassFrame)
PassTitle.Size = UDim2.new(1, 0, 0, 30)
PassTitle.Text = "ВВЕДИТЕ ПАРОЛЬ"
PassTitle.TextColor3 = Color3.new(1, 1, 1)
PassTitle.BackgroundTransparency = 1

local PassInput = Instance.new("TextBox", PassFrame)
PassInput.Size = UDim2.new(0, 200, 0, 40)
PassInput.Position = UDim2.new(0, 25, 0, 45)
PassInput.PlaceholderText = "Пароль тут..."
PassInput.Text = ""
PassInput.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
PassInput.TextColor3 = Color3.new(1, 1, 1)

local PassBtn = Instance.new("TextButton", PassFrame)
PassBtn.Size = UDim2.new(0, 200, 0, 40)
PassBtn.Position = UDim2.new(0, 25, 0, 95)
PassBtn.Text = "ВОЙТИ"
PassBtn.BackgroundColor3 = Color3.fromRGB(60, 0, 0)
PassBtn.TextColor3 = Color3.new(1, 1, 1)

-- --- ГЛАВНОЕ ОКНО ---
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 220, 0, 485)
MainFrame.Position = UDim2.new(0.5, -110, 0.5, -242)
MainFrame.BackgroundColor3 = Color3.new(0, 0, 0)
MainFrame.BorderSizePixel = 2
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 40)
Title.Text = "INFINITE GUI v2025"
Title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Title.TextColor3 = Color3.new(1, 0, 0)

local function createBtn(text, pos, color)
    local b = Instance.new("TextButton", MainFrame)
    b.Size = UDim2.new(0, 200, 0, 45)
    b.Position = pos
    b.Text = text
    b.BackgroundColor3 = color or Color3.fromRGB(30, 30, 30)
    b.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", b)
    return b
end

local ESPBtn = createBtn("ПОДСВЕТКА ИГРОКОВ", UDim2.new(0, 10, 0, 50))
local LightBtn = createBtn("ВКЛЮЧИТЬ ФОНАРИК", UDim2.new(0, 10, 0, 105))
local GunBtn = createBtn("ВЗЯТЬ ДРОБОВИК", UDim2.new(0, 10, 0, 160), Color3.fromRGB(100, 0, 0))
local GodBtn = createBtn("БЕССМЕРТИЕ: ВЫКЛ", UDim2.new(0, 10, 0, 215), Color3.fromRGB(0, 100, 0))
local BypassBtn = createBtn("ОТКЛЮЧИТЬ ВИЗУАЛ", UDim2.new(0, 10, 0, 270), Color3.fromRGB(50, 50, 50))
local KillAllBtn = createBtn("УБИТЬ ВСЕХ", UDim2.new(0, 10, 0, 325), Color3.fromRGB(150, 0, 0))

-- --- ЛОГИКА ОТКРЫТИЯ/ЗАКРЫТИЯ ---
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

PassBtn.MouseButton1Click:Connect(function()
    if PassInput.Text == "1234" then
        PassFrame.Visible = false
        MainFrame.Visible = true
        ToggleBtn.Visible = true
    else
        PassInput.Text = ""
        PassInput.PlaceholderText = "НЕВЕРНЫЙ ПАРОЛЬ!"
    end
end)

-- --- ВОССТАНОВЛЕННАЯ ЛОГИКА BYPASS ---
local bypassActive = false
local foundRE = nil
BypassBtn.MouseButton1Click:Connect(function()
    BypassBtn.Text = "ПОИСК RE..."
    task.wait(1)
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("RemoteEvent") and (v.Name:lower():find("damage") or v.Name:lower():find("hit")) then
            foundRE = v
            break
        end
    end
    if foundRE then
        bypassActive = trueBypassBtn.Text = "RE НАЙДЕНО!"
        BypassBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
    else
        BypassBtn.Text = "ОШИБКА: RE НЕ НАЙДЕН"
        BypassBtn.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
        task.wait(1.5)
        BypassBtn.Text = "ОТКЛЮЧИТЬ ВИЗУАЛ"
        BypassBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end
end)

-- --- УБИТЬ ВСЕХ ---
KillAllBtn.MouseButton1Click:Connect(function()
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer and p.Character and p.Character:FindFirstChild("Humanoid") then
            if bypassActive and foundRE then
                foundRE:FireServer(p.Character.Humanoid, 9999)
            else
                p.Character.Humanoid.Health = 0
            end
        end
    end
    KillAllBtn.Text = "ГОТОВО"
    task.wait(1)
    KillAllBtn.Text = "УБИТЬ ВСЕХ"
end)

-- --- БЕССМЕРТИЕ ---
local godActive = false
GodBtn.MouseButton1Click:Connect(function()
    godActive = not godActive
    GodBtn.Text = godActive and "БЕССМЕРТИЕ: ВКЛ" or "БЕССМЕРТИЕ: ВЫКЛ"
end)
task.spawn(function()
    while task.wait(0.1) do
        if godActive then
            local h = game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
            if h then h.Health = h.MaxHealth end
        end
    end
end)

-- --- ESP ---
local espOn = false
ESPBtn.MouseButton1Click:Connect(function()
    espOn = not espOn
    ESPBtn.Text = espOn and "ESP: ВКЛ" or "ESP: ВЫКЛ"
    for _, p in pairs(game.Players:GetPlayers()) do
        if p ~= game.Players.LocalPlayer and p.Character then
            if espOn then
                if not p.Character:FindFirstChild("Highlight") then
                    local hl = Instance.new("Highlight", p.Character)
                    hl.FillColor = Color3.new(1,0,0)
                end
            else
                if p.Character:FindFirstChild("Highlight") then p.Character.Highlight:Destroy() end
            end
        end
    end
end)

-- --- ФОНАРИК ---
local lOn = false
LightBtn.MouseButton1Click:Connect(function()
    lOn = not lOn
    local char = game.Players.LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then
        if lOn then
            local s = Instance.new("SpotLight", root)
            s.Name = "LightX"
            s.Range = 150
            s.Brightness = 5
            LightBtn.Text = "ФОНАРИК: ВКЛ"
        else
            if root:FindFirstChild("LightX") then root.LightX:Destroy() end
            LightBtn.Text = "ФОНАРИК: ВЫКЛ"
        end
    end
end)

-- --- ДРОБОВИК ---
GunBtn.MouseButton1Click:Connect(function()
    local tool = Instance.new("Tool")
    tool.Name = "Shotgun"
    local part = Instance.new("Part", tool)
    part.Name = "Handle"
    part.Size = Vector3.new(0.5, 4, 0.5)
    tool.Parent = game.Players.LocalPlayer.Backpack
    part.Touched:Connect(function(hit)
        local hum = hit.Parent:FindFirstChild("Humanoid")
        if hum and game.Players:GetPlayerFromCharacter(hit.Parent) ~= game.Players.LocalPlayer then
            if bypassActive and foundRE then 
                foundRE:FireServer(hum, 100) 
            else 
                hum.Health = 0 
            end
        end
    end)
end)
