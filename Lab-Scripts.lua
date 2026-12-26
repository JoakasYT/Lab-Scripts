-- SpecTurne Key Gate (keys do gerador)

local MAIN_URL = "https://raw.githubusercontent.com/JoakasYT/Lab-Scripts/refs/heads/main/Lab-Scripts.lua" -- link raw do seu script principal
local KEY_FILE = "SpecTurne_key.txt" -- key salva no aparelho
local SECRET = "st-9fQ2-lab-7xKp"

local function validKey(k)
  local day, rand, sig = k:upper():match("^ST%-(%d+)%-(%d+)%-(%d+)$")
  if not day or tonumber(day) < math.floor(os.time() / 86400) then return false end
  local h = 7
  for _, c in ipairs({ string.byte(SECRET .. day .. "-" .. rand .. SECRET, 1, -1) }) do
    h = (h * 131 + c) % 1000000007
  end
  return tostring(h) == sig
end

local function loadSavedKey()
  local ok, k = pcall(function()
    if isfile and isfile(KEY_FILE) then return readfile(KEY_FILE) end
  end)
  if ok and type(k) == "string" then
    k = k:gsub("%s", "")
    if validKey(k) then return k end
  end
end

local function saveKey(k)
  local ok = pcall(function() writefile(KEY_FILE, k) end)
  if not ok then warn("SpecTurne: seu executor não deixou salvar a key.") end
end

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")

local function prompt_key()
  local parent = (gethui and gethui()) or game:GetService("CoreGui") or Players.LocalPlayer:WaitForChild("PlayerGui")
  local old = parent:FindFirstChild("SpecTurneAuth")
  if old then old:Destroy() end

  local gui = Instance.new("ScreenGui")
  gui.Name = "SpecTurneAuth"
  gui.ResetOnSpawn = false
  gui.IgnoreGuiInset = true
  gui.DisplayOrder = 1000
  gui.Parent = parent

  local dim = Instance.new("Frame")
  dim.Size = UDim2.new(1, 0, 1, 0)
  dim.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  dim.BackgroundTransparency = 0.5
  dim.BorderSizePixel = 0
  dim.Parent = gui

  -- Sombra externa
  local shadow = Instance.new("Frame")
  shadow.Size = UDim2.new(0, 410, 0, 240)
  shadow.Position = UDim2.new(0.5, -205, 0.5, -120)
  shadow.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
  shadow.BackgroundTransparency = 0.65
  shadow.BorderSizePixel = 0
  shadow.Parent = gui
  Instance.new("UICorner", shadow).CornerRadius = UDim.new(0, 14)

  local panel = Instance.new("Frame")
  panel.Size = UDim2.new(0, 400, 0, 230)
  panel.Position = UDim2.new(0.5, -200, 0.5, -115)
  panel.BackgroundColor3 = Color3.fromRGB(50, 50, 57)
  panel.BorderSizePixel = 0
  panel.Parent = gui
  Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

  local bgGrad = Instance.new("UIGradient", panel)
  bgGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(78, 78, 88)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(54, 54, 61)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(36, 36, 42)),
  })
  bgGrad.Rotation = 105

  local RAINBOW = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 128)),
    ColorSequenceKeypoint.new(0.25, Color3.fromRGB(168, 85, 247)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 200, 255)),
    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(85, 255, 130)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 60, 60)),
  })

  local rootStroke = Instance.new("UIStroke", panel)
  rootStroke.Thickness = 1.8
  rootStroke.Transparency = 0.1
  local rootGrad = Instance.new("UIGradient", rootStroke)
  rootGrad.Color = RAINBOW

  -- Header
  local avWrap = Instance.new("Frame")
  avWrap.Size = UDim2.new(0, 38, 0, 38)
  avWrap.Position = UDim2.new(0, 16, 0, 12)
  avWrap.BackgroundColor3 = Color3.fromRGB(28, 28, 34)
  avWrap.BorderSizePixel = 0
  avWrap.Parent = panel
  Instance.new("UICorner", avWrap).CornerRadius = UDim.new(0, 19)

  local avStroke = Instance.new("UIStroke", avWrap)
  avStroke.Thickness = 2
  local avGrad = Instance.new("UIGradient", avStroke)
  avGrad.Color = RAINBOW

  local avatar = Instance.new("ImageLabel")
  avatar.Size = UDim2.new(1, -6, 1, -6)
  avatar.Position = UDim2.new(0, 3, 0, 3)
  avatar.BackgroundTransparency = 1
  avatar.Parent = avWrap
  Instance.new("UICorner", avatar).CornerRadius = UDim.new(0, 19)
  task.spawn(function()
    local ok, img = pcall(function()
      return Players:GetUserThumbnailAsync(Players.LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
    end)
    if ok and img then avatar.Image = img end
  end)

  local title = Instance.new("TextLabel")
  title.Size = UDim2.new(0, 240, 0, 24)
  title.Position = UDim2.new(0, 64, 0, 10)
  title.BackgroundTransparency = 1
  title.Text = "SpecTurne"
  title.TextColor3 = Color3.fromRGB(255, 255, 255)
  title.TextXAlignment = Enum.TextXAlignment.Left
  title.Font = Enum.Font.GothamBlack
  title.TextSize = 18
  title.Parent = panel
  local titleGrad = Instance.new("UIGradient", title)
  titleGrad.Color = RAINBOW

  local sub = Instance.new("TextLabel")
  sub.Size = UDim2.new(0, 240, 0, 14)
  sub.Position = UDim2.new(0, 64, 0, 32)
  sub.BackgroundTransparency = 1
  sub.Text = "Verificação de acesso  •  v8"
  sub.TextColor3 = Color3.fromRGB(170, 170, 182)
  sub.TextXAlignment = Enum.TextXAlignment.Left
  sub.Font = Enum.Font.GothamMedium
  sub.TextSize = 10
  sub.Parent = panel

  local div = Instance.new("Frame")
  div.Size = UDim2.new(1, -28, 0, 2)
  div.Position = UDim2.new(0, 14, 0, 58)
  div.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  div.BorderSizePixel = 0
  div.Parent = panel
  local divGrad = Instance.new("UIGradient", div)
  divGrad.Color = RAINBOW

  -- Animação arco-íris em background
  task.spawn(function()
    while gui.Parent do
      local dt = task.wait(0.04)
      rootGrad.Rotation = (rootGrad.Rotation + dt * 120) % 360
      avGrad.Rotation = (avGrad.Rotation - dt * 130) % 360
      titleGrad.Rotation = (titleGrad.Rotation + dt * 90) % 360
      divGrad.Rotation = (divGrad.Rotation + dt * 150) % 360
    end
  end)

  -- Input
  local box = Instance.new("TextBox")
  box.Size = UDim2.new(1, -32, 0, 40)
  box.Position = UDim2.new(0, 16, 0, 74)
  box.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
  box.TextColor3 = Color3.fromRGB(240, 240, 245)
  box.PlaceholderText = "Insira a chave de acesso..."
  box.PlaceholderColor3 = Color3.fromRGB(120, 120, 132)
  box.Text = ""
  box.ClearTextOnFocus = false
  box.Font = Enum.Font.Gotham
  box.TextSize = 14
  box.Parent = panel
  Instance.new("UICorner", box).CornerRadius = UDim.new(0, 8)
  local boxStroke = Instance.new("UIStroke", box)
  boxStroke.Color = Color3.fromRGB(70, 70, 82)
  boxStroke.Thickness = 1

  -- Botão Confirmar com gradiente
  local confirm = Instance.new("TextButton")
  confirm.Size = UDim2.new(0, 140, 0, 38)
  confirm.Position = UDim2.new(1, -156, 1, -52)
  confirm.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
  confirm.BorderSizePixel = 0
  confirm.Text = "Confirmar"
  confirm.TextColor3 = Color3.fromRGB(255, 255, 255)
  confirm.Font = Enum.Font.GothamBold
  confirm.TextSize = 14
  confirm.AutoButtonColor = false
  confirm.Active = true
  confirm.Parent = panel
  Instance.new("UICorner", confirm).CornerRadius = UDim.new(0, 8)
  local confirmGrad = Instance.new("UIGradient", confirm)
  confirmGrad.Color = RAINBOW
  local confirmStroke = Instance.new("UIStroke", confirm)
  confirmStroke.Thickness = 1
  confirmStroke.Transparency = 0.7

  task.spawn(function()
    while gui.Parent do
      local dt = task.wait(0.04)
      confirmGrad.Rotation = (confirmGrad.Rotation + dt * 160) % 360
    end
  end)

  local status = Instance.new("TextLabel")
  status.Size = UDim2.new(1, -32, 0, 18)
  status.Position = UDim2.new(0, 16, 0, 122)
  status.BackgroundTransparency = 1
  status.Text = ""
  status.TextColor3 = Color3.fromRGB(235, 85, 85)
  status.TextXAlignment = Enum.TextXAlignment.Left
  status.Font = Enum.Font.Gotham
  status.TextSize = 12
  status.Parent = panel

  local cancel = Instance.new("TextButton")
  cancel.Size = UDim2.new(0, 90, 0, 38)
  cancel.Position = UDim2.new(1, -256, 1, -52)
  cancel.BackgroundColor3 = Color3.fromRGB(64, 64, 72)
  cancel.BorderSizePixel = 0
  cancel.Text = "Cancelar"
  cancel.TextColor3 = Color3.fromRGB(210, 214, 224)
  cancel.Font = Enum.Font.GothamMedium
  cancel.TextSize = 13
  cancel.AutoButtonColor = false
  cancel.Active = true
  cancel.Parent = panel
  Instance.new("UICorner", cancel).CornerRadius = UDim.new(0, 8)

  local passed = false

  local function submit()
    if passed then return end
    local txt = box.Text:gsub("%s", "")
    if txt == "" then
      status.TextColor3 = Color3.fromRGB(235, 85, 85)
      status.Text = "Informe a chave."
      return
    end
    if validKey(txt) then
      passed = true
      saveKey(txt)
      status.TextColor3 = Color3.fromRGB(95, 230, 115)
      status.Text = "Acesso liberado. Carregando..."
      confirm.Text = "Aguarde..."
      confirm.Active = false
      task.delay(0.35, function()
        gui:Destroy()
      end)
    else
      status.TextColor3 = Color3.fromRGB(235, 85, 85)
      status.Text = "Chave inválida."
      TweenService:Create(boxStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(200, 60, 60) }):Play()
      task.delay(0.6, function()
        if not passed and box.Parent then
          TweenService:Create(boxStroke, TweenInfo.new(0.15), { Color = Color3.fromRGB(70, 70, 82) }):Play()
        end
      end)
    end
  end

  confirm.Activated:Connect(submit)
  box.FocusLost:Connect(function(enter) if enter then submit() end end)
  cancel.Activated:Connect(function() gui:Destroy() end)

  local waited = 0
  while not passed and gui.Parent do
    task.wait(0.05)
    waited += 0.05
    if waited > 120 then gui:Destroy() break end
  end

  return passed
end

local function loadMain()
  local ok, src = pcall(function() return game:HttpGet(MAIN_URL) end)
  if not ok then return warn("SpecTurne: não consegui baixar o script: " .. tostring(src)) end
  if src:find("SpecTurneAuth", 1, true) then
    return warn("SpecTurne: o link ainda tem a tela de key. Coloque o script principal nele.")
  end
  local fn, err = loadstring(src)
  if not fn then return warn("SpecTurne: erro no script: " .. tostring(err)) end
  fn()
end

if loadSavedKey() or prompt_key() then
  loadMain()
end
