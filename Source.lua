--// Services
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

--// Colores
local MURDER_COLOR = Color3.fromRGB(255, 0, 0)
local SHERIFF_COLOR = Color3.fromRGB(0, 0, 255)

--// Estado
local espEnabled = false
local connection

--// Rayfield UI
local Rayfield = loadstring(game:HttpGet("https://raw.githubusercontent.com/shlexware/Rayfield/main/source"))()

local Window = Rayfield:CreateWindow({
    Name = "MM2 ESP (Mobile)",
    LoadingTitle = "Cargando ESP",
    LoadingSubtitle = "By Alu",
    ConfigurationSaving = {
        Enabled = false
    }
})

local MainTab = Window:CreateTab("ESP", 4483362458)

--// Función ESP
local function updateESP()
    for _, p in pairs(Players:GetPlayers()) do
        if p == Players.LocalPlayer then continue end

        local char = p.Character
        local backpack = p:FindFirstChild("Backpack")

        if char and backpack then
            local highlight = char:FindFirstChild("ModdedHighlight")

            if espEnabled then
                local hasKnife = char:FindFirstChild("Knife") or backpack:FindFirstChild("Knife")
                local hasGun = char:FindFirstChild("Gun") or backpack:FindFirstChild("Gun")

                if hasKnife or hasGun then
                    if not highlight then
                        highlight = Instance.new("Highlight")
                        highlight.Name = "ModdedHighlight"
                        highlight.Parent = char
                        highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                    end
                    highlight.FillColor = hasKnife and MURDER_COLOR or SHERIFF_COLOR
                elseif highlight then
                    highlight:Destroy()
                end
            else
                if highlight then highlight:Destroy() end
            end
        end
    end
end

--// Toggle Rayfield
MainTab:CreateToggle({
    Name = "ESP Murder / Sheriff",
    CurrentValue = false,
    Callback = function(Value)
        espEnabled = Value

        if espEnabled then
            connection = RunService.Heartbeat:Connect(updateESP)
        else
            if connection then
                connection:Disconnect()
                connection = nil
            end

            -- Limpiar highlights
            for _, p in pairs(Players:GetPlayers()) do
                local h = p.Character and p.Character:FindFirstChild("ModdedHighlight")
                if h then h:Destroy() end
            end
        end
    end
})
