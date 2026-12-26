-- SpecTurne Key Gate (keys do gerador)

local KEY_FILE = "specturne_key.txt"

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
      pcall(function() writefile(KEY_FILE, txt) end)
      passed = true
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

-- usa a key salva neste aparelho, se ainda for valida
local function savedKey()
  local ok, k = pcall(function() return readfile(KEY_FILE) end)
  return ok and type(k) == "string" and validKey(k)
end

local function open_menu()
  local Players = game:GetService("Players")
  local Lighting = game:GetService("Lighting")
  local RunService = game:GetService("RunService")
  local TeleportService = game:GetService("TeleportService")
  local player = Players.LocalPlayer
  local parent = (gethui and gethui()) or game:GetService("CoreGui")

  local env = getgenv and getgenv() or _G
  if env.SpecTurneClose then env.SpecTurneClose() end

  local gui = Instance.new("ScreenGui")
  gui.Name, gui.ResetOnSpawn, gui.Parent = "SpecTurneMenu", false, parent

  local function button(text, x, y, w, holder)
    local b = Instance.new("TextButton")
    b.Position, b.Size = UDim2.fromOffset(x, y), UDim2.fromOffset(w, 36)
    b.Text, b.Font, b.TextSize = text, Enum.Font.GothamMedium, 14
    b.TextColor3, b.BorderSizePixel = Color3.new(1, 1, 1), 0
    b.BackgroundColor3 = Color3.fromRGB(56, 56, 66)
    b.Parent = holder
    Instance.new("UICorner", b)
    return b
  end

  local open = button("ST", 8, 90, 44, gui)
  local panel = Instance.new("Frame")
  panel.Position, panel.Size = UDim2.fromOffset(60, 60), UDim2.fromOffset(200, 222)
  panel.BackgroundColor3 = Color3.fromRGB(36, 36, 44)
  panel.Parent = gui
  Instance.new("UICorner", panel)
  open.Activated:Connect(function() panel.Visible = not panel.Visible end)

  local restore = {}
  local function toggle(name, y, turnOn)
    local b = button(name .. ": OFF", 10, y, 180, panel)
    b.Activated:Connect(function()
      if restore[name] then
        restore[name]()
        restore[name] = nil
      else
        restore[name] = turnOn()
      end
      b.Text = name .. (restore[name] and ": ON" or ": OFF")
    end)
  end

  local function setProps(object, props)
    local before = {}
    for k, v in pairs(props) do before[k], object[k] = object[k], v end
    return function()
      for k, v in pairs(before) do object[k] = v end
    end
  end

  toggle("Claridade", 10, function()
    return setProps(Lighting, { Brightness = 2, ClockTime = 14, Ambient = Color3.fromRGB(170, 170, 170) })
  end)

  toggle("Modo FPS", 52, function()
    local undo = { setProps(Lighting, { GlobalShadows = false }) }
    for _, o in ipairs(workspace:GetDescendants()) do
      if o:IsA("ParticleEmitter") or o:IsA("Trail") then
        table.insert(undo, setProps(o, { Enabled = false }))
      end
    end
    return function()
      for _, f in ipairs(undo) do pcall(f) end
    end
  end)

  toggle("Mostrar FPS", 94, function()
    local label = button("FPS", 60, 14, 90, gui)
    local frames, last = 0, os.clock()
    local conn = RunService.RenderStepped:Connect(function()
      frames += 1
      if os.clock() - last >= 1 then
        label.Text, frames, last = frames .. " FPS", 0, os.clock()
      end
    end)
    return function()
      conn:Disconnect()
      label:Destroy()
    end
  end)

  button("Reentrar", 10, 136, 180, panel).Activated:Connect(function()
    TeleportService:Teleport(game.PlaceId, player)
  end)

  local function close()
    for _, f in pairs(restore) do pcall(f) end
    gui:Destroy()
    env.SpecTurneClose = nil
  end
  env.SpecTurneClose = close
  button("Fechar", 10, 178, 180, panel).Activated:Connect(close)
end

if savedKey() or prompt_key() then
  open_menu()
end
