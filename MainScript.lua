-- Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local PlayerGui = LocalPlayer:WaitForChild("PlayerGui")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

-- ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = PlayerGui
ScreenGui.Name = "AUDI_X_GUI"

-- Main Frame
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.BackgroundColor3 = Color3.fromRGB(0,0,0)
MainFrame.Visible = false
MainFrame.Parent = ScreenGui

local UiCorner = Instance.new("UICorner")
UiCorner.CornerRadius = UDim.new(0, 20)
UiCorner.Parent = MainFrame

-- Open Button
local OpenButton = Instance.new("TextButton")
OpenButton.Size = UDim2.new(0, 100, 0, 40)
OpenButton.Position = UDim2.new(0, 10, 0, 10)
OpenButton.BackgroundColor3 = Color3.fromRGB(0,0,0)
OpenButton.Text = "AUDI X"
OpenButton.TextColor3 = Color3.fromRGB(255,255,255)
OpenButton.Parent = MainFrame

OpenButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Random Bio Data
local function randomData()
    local countries = {"USA","UK","Germany","France","Japan","Ukraine","Canada"}
    local cities = {"New York","London","Berlin","Paris","Tokyo","Kyiv","Toronto"}
    local domains = {"example.com","mydomain.net","site.org","webpage.io"}
    local ip = table.concat({math.random(1,255), math.random(0,255), math.random(0,255), math.random(0,255)}, ".")
    return {
        Nickname = LocalPlayer.Name,
        Country = countries[math.random(1,#countries)],
        City = cities[math.random(1,#cities)],
        IP = ip,
        Domain = domains[math.random(1,#domains)]
    }
end

-- Bio Label
local bioLabel = Instance.new("TextLabel")
bioLabel.Size = UDim2.new(0, 380, 0, 100)
bioLabel.Position = UDim2.new(0, 10, 0, 60)
bioLabel.BackgroundColor3 = Color3.fromRGB(20,20,20)
bioLabel.TextColor3 = Color3.fromRGB(255,255,255)
bioLabel.TextWrapped = true
bioLabel.Parent = MainFrame

local UiCornerBio = Instance.new("UICorner")
UiCornerBio.CornerRadius = UDim.new(0, 15)
UiCornerBio.Parent = bioLabel

-- Update Bio
local function updateBio()
    local data = randomData()
    bioLabel.Text = string.format("Nickname: %s\nCountry: %s\nIP: %s\nCity: %s\nDomain: %s",
        data.Nickname, data.Country, data.IP, data.City, data.Domain)
end

updateBio()
RunService.Heartbeat:Connect(updateBio)

-- Functions Buttons
local functions = {"Disco","Fly","Speed","Noclip","Attack","Skin Coolkid","Jail"}
local flying = false
local speedValue = 50

for i, funcName in ipairs(functions) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(0, 120, 0, 40)
    Button.Position = UDim2.new(0, 10, 0, 180 + (i-1)*50)
    Button.Text = funcName
    Button.BackgroundColor3 = Color3.fromRGB(30,30,30)
    Button.TextColor3 = Color3.fromRGB(255,255,255)
    Button.Parent = MainFrame

    local UiCornerBtn = Instance.new("UICorner")
    UiCornerBtn.CornerRadius = UDim.new(0, 10)
    UiCornerBtn.Parent = Button

    Button.MouseButton1Click:Connect(function()
        local char = LocalPlayer.Character
        if not char then return end
        local humanoid = char:FindFirstChildOfClass("Humanoid")

        if funcName == "Disco" then
            for _, part in pairs(char:GetChildren()) do
                if part:IsA("BasePart") then
                    spawn(function()
                        while MainFrame.Visible do
                            part.BrickColor = BrickColor.Random()
                            wait(0.2)
                        end
                    end)
                end
            end
        elseif funcName == "Fly" then
            flying = not flying
            if flying then
                local bodyVelocity = Instance.new("BodyVelocity")
                bodyVelocity.MaxForce = Vector3.new(400000,400000,400000)
                bodyVelocity.Velocity = Vector3.new(0,0,0)
                bodyVelocity.Name = "FlyVelocity"
                bodyVelocity.Parent = char:FindFirstChild("HumanoidRootPart")

                UserInputService.InputBegan:Connect(function(input, gp)
                    if gp then return end
                    local vel = char.HumanoidRootPart:FindFirstChild("FlyVelocity")
                    if input.KeyCode == Enum.KeyCode.W then
                        vel.Velocity = Vector3.new(0,0,-speedValue)
                    elseif input.KeyCode == Enum.KeyCode.S then
                        vel.Velocity = Vector3.new(0,0,speedValue)
                    elseif input.KeyCode == Enum.KeyCode.A then
                        vel.Velocity = Vector3.new(-speedValue,0,0)
                    elseif input.KeyCode == Enum.KeyCode.D then
                        vel.Velocity = Vector3.new(speedValue,0,0)
                    end
                end)
            else
                if char:FindFirstChild("HumanoidRootPart"):FindFirstChild("FlyVelocity") then
                    char.HumanoidRootPart:FindFirstChild("FlyVelocity"):Destroy()
                end
            end
        elseif funcName == "Speed" then
            if humanoid then
                humanoid.WalkSpeed = speedValue
            end
        elseif funcName == "Noclip" then
            for _, part in pairs(char:GetChildren()) do
                if part:IsA("BasePart") then
                    part.CanCollide = not part.CanCollide
                end
            end
        elseif funcName == "Attack" then
            print("Attack function triggered!") -- здесь можно добавить анимацию атаки
        elseif funcName == "Skin Coolkid" then
            -- пример: просто поменяем цвет всех частей на синий
            for _, part in pairs(char:GetChildren()) do
                if part:IsA("BasePart") then
                    part.BrickColor = BrickColor.new("Bright blue")
                end
            end
        elseif funcName == "Jail" then
            -- отправим персонажа в координаты тюрьмы (пример)
            char:SetPrimaryPartCFrame(CFrame.new(0,50,0))
        end
    end)
end
