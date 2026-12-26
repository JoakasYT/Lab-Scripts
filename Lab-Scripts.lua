-- loader_local.lua — teste rápido: valida MK00MOD localmente e executa o Lab-Scripts
local KEY = "MK00MOD"
local SCRIPT_URL = "https://raw.githubusercontent.com/JoakasYT/Lab-Scripts/refs/heads/main/Lab-Scripts.lua"

local HttpService = game:GetService("HttpService")
local Players = game:GetService("Players")

local function prompt_key()
  local gui = Instance.new("ScreenGui")
  gui.Name = "SystemNotice"
  gui.ResetOnSpawn = false
  gui.IgnoreGuiInset = true
  gui.DisplayOrder = 999
  gui.Parent = game:GetService("CoreGui") or Players.LocalPlayer:WaitForChild("PlayerGui")

  local dim = Instance.new("Frame")
  dim.Size = UDim2.new(1, 0, 1, 0)
  dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  dim.BackgroundTransparency = 0.45
  dim.BorderSizePixel = 0
  dim.Parent = gui

  local panel = Instance.new("Frame")
  panel.Size = UDim2.new(0, 380, 0, 210)
  panel.Position = UDim2.new(0.5, -190, 0.5, -105)
  panel.BackgroundColor3 = Color3.fromRGB(26, 27, 32)
  panel.BorderSizePixel = 0
  panel.Parent = gui
  Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 10)

  local title = Instance.new("TextLabel")
  title.Size = UDim2.new(1, -36, 0, 36)
  title.Position = UDim2.new(0, 18, 0, 12)
  title.BackgroundTransparency = 1
  title.Text = "Verificação de sessão"
  title.TextColor3 = Color3.fromRGB(238, 240, 245)
  title.TextXAlignment = Enum.TextXAlignment.Left
  title.Font = Enum.Font.GothamMedium
  title.TextSize = 16
  title.Parent = panel

  local box = Instance.new("TextBox")
  box.Size = UDim2.new(1, -36, 0, 40)
  box.Position = UDim2.new(0, 18, 0, 86)
  box.BackgroundColor3 = Color3.fromRGB(18, 19, 23)
  box.TextColor3 = Color3.fromRGB(238, 240, 245)
  box.PlaceholderText = "Chave de acesso"
  box.Text = ""
  box.Font = Enum.Font.Gotham
  box.TextSize = 14
  box.Parent = panel
  Instance.new("UICorner", box).CornerRadius = UDim.new(0, 6)

  local confirm = Instance.new("TextButton")
  confirm.Size = UDim2.new(0, 120, 0, 38)
  confirm.Position = UDim2.new(1, -132, 1, -52)
  confirm.BackgroundColor3 = Color3.fromRGB(46, 132, 214)
  confirm.Text = "Confirmar"
  confirm.TextColor3 = Color3.fromRGB(255, 255, 255)
  confirm.Font = Enum.Font.GothamMedium
  confirm.TextSize = 14
  confirm.Parent = panel
  Instance.new("UICorner", confirm).CornerRadius = UDim.new(0, 6)

  local status = Instance.new("TextLabel")
  status.Size = UDim2.new(1, -36, 0, 18)
  status.Position = UDim2.new(0, 18, 0, 132)
  status.BackgroundTransparency = 1
  status.Text = ""
  status.TextColor3 = Color3.fromRGB(230, 90, 90)
  status.TextXAlignment = Enum.TextXAlignment.Left
  status.Font = Enum.Font.Gotham
  status.TextSize = 12
  status.Parent = panel

  local done, result = false, nil
  confirm.MouseButton1Click:Connect(function()
    if box.Text == KEY then
      result = true
      done = true
      gui:Destroy()
    else
      status.Text = "Chave inválida."
    end
  end)
  box.FocusLost:Connect(function(enter)
    if enter then confirm.MouseButton1Click:Fire() end
  end)

  while not done do task.wait(0.05) end
  return result
end

if prompt_key() then
  local body = game:HttpGet(SCRIPT_URL)
  loadstring(body)()
else
  warn("[Auth] acesso negado")
end
