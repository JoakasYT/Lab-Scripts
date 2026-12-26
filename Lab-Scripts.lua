-- ===================== SISTEMA DE KEY =====================
-- arquivo Lab-Scripts.lua: pede a key e baixa o Hub.lua
do
 local Players=game:GetService("Players")
 local PG=Players.LocalPlayer:WaitForChild("PlayerGui")
 local SECRET="st-9fQ2-lab-7xKp" -- igual ao do site
 local FILE="specturne_key.txt"
 local HUB_URL="https://raw.githubusercontent.com/JoakasYT/Lab-Scripts/refs/heads/main/Hub.lua"

 local function sign(s)
  local text=SECRET..s..SECRET
  local h=7
  for i=1,#text do
   h=(h*131+string.byte(text,i))%1000000007
  end
  return string.format("%d",h)
 end

 local function check(key)
  key=string.gsub(key or "","%s+","")
  local day,rand,sig=string.match(key,"^ST%-(%d+)%-(%d+)%-(%d+)$")
  if not day or sign(day.."-"..rand)~=sig then
   return false,"key inválida"
  end
  local left=tonumber(day)-math.floor(os.time()/86400)
  if left<0 then return false,"key expirada" end
  return true,key
 end

 local function openHub()
  _G.SPECTURNE_UNLOAD=nil
  local ok,err=pcall(function()
   local fn,problem=loadstring(game:HttpGet(HUB_URL))
   assert(fn,problem)
   fn()
  end)
  if not ok then
   warn("[SpecTurne] hub falhou: "..tostring(err))
   local hint=Instance.new("Hint")
   hint.Text="hub falhou: "..tostring(err)
   hint.Parent=workspace
   task.delay(15,function() hint:Destroy() end)
  end
 end

 -- key salva ainda válida: abre direto
 if readfile and isfile then
  local ok,saved=pcall(function()
   return isfile(FILE) and readfile(FILE) or nil
  end)
  if ok and saved and check(saved) then
   openHub()
   return
  end
 end

 local old=PG:FindFirstChild("SpecTurneKey")
 if old then old:Destroy() end

 local gui=Instance.new("ScreenGui")
 gui.Name="SpecTurneKey"
 gui.ResetOnSpawn=false
 gui.IgnoreGuiInset=true
 gui.DisplayOrder=10000
 gui.Parent=PG
 _G.SPECTURNE_UNLOAD=function() gui:Destroy() end

 local function make(class,props,parent)
  local o=Instance.new(class)
  for k,v in pairs(props) do o[k]=v end
  if o:IsA("GuiObject") then
   o.BorderSizePixel=0
   Instance.new("UICorner",o).CornerRadius=UDim.new(0,9)
  end
  o.Parent=parent
  return o
 end

 local box=make("Frame",{
  AnchorPoint=Vector2.new(0.5,0.5),
  Position=UDim2.new(0.5,0,0.5,0),
  Size=UDim2.new(0,320,0,200),
  BackgroundColor3=Color3.fromRGB(45,45,52),
 },gui)

 make("TextLabel",{
  Size=UDim2.new(1,-60,0,42),
  Position=UDim2.new(0,16,0,4),
  BackgroundTransparency=1,
  Text="SpecTurne • Key",
  TextColor3=Color3.fromRGB(255,255,255),
  TextXAlignment=Enum.TextXAlignment.Left,
  Font=Enum.Font.GothamBlack,
  TextSize=18,
 },box)

 local close=make("TextButton",{
  Size=UDim2.new(0,30,0,30),
  Position=UDim2.new(1,-40,0,10),
  BackgroundColor3=Color3.fromRGB(120,60,68),
  Text="x",
  TextColor3=Color3.fromRGB(255,255,255),
  Font=Enum.Font.GothamBold,
  TextSize=14,
 },box)

 local input=make("TextBox",{
  Size=UDim2.new(1,-32,0,40),
  Position=UDim2.new(0,16,0,56),
  BackgroundColor3=Color3.fromRGB(28,28,34),
  PlaceholderText="cole sua key aqui",
  Text="",
  ClearTextOnFocus=false,
  TextColor3=Color3.fromRGB(240,240,245),
  Font=Enum.Font.Code,
  TextSize=13,
 },box)

 local go=make("TextButton",{
  Size=UDim2.new(1,-32,0,40),
  Position=UDim2.new(0,16,0,108),
  BackgroundColor3=Color3.fromRGB(95,180,115),
  Text="Ativar",
  TextColor3=Color3.fromRGB(255,255,255),
  Font=Enum.Font.GothamBold,
  TextSize=14,
 },box)

 local status=make("TextLabel",{
  Size=UDim2.new(1,-32,0,30),
  Position=UDim2.new(0,16,0,158),
  BackgroundTransparency=1,
  Text="",
  TextColor3=Color3.fromRGB(200,200,210),
  Font=Enum.Font.Gotham,
  TextSize=12,
 },box)

 local done=false
 go.Activated:Connect(function()
  if done then return end
  local ok,result=check(input.Text)
  if not ok then
   status.Text=result
   return
  end
  done=true
  if writefile then pcall(writefile,FILE,result) end
  status.Text="key ativada"
  task.wait(0.4)
  gui:Destroy()
  openHub()
 end)

 close.Activated:Connect(function()
  gui:Destroy()
  _G.SPECTURNE_UNLOAD=nil
 end)
end
