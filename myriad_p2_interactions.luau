-- Part 2: Interactions
local g = game:GetService("CoreGui"):FindFirstChild("Cascade")
local w = g:FindFirstChild("Window")
local b = w:FindFirstChild("Body")
local bc = b:FindFirstChild("UICorner")
local sm = b:FindFirstChild("Sidebar")
local sb = sm:FindFirstChild("Margins")
local st = sb:FindFirstChild("Toolbar")
local wf = st:FindFirstChild("WindowControls")
local cb = b:FindFirstChild("ContentBody")
local li2 = b:FindFirstChild("LayoutIgnore")
local ta = li2:FindFirstChild("TopArea")
local tb = cb:FindFirstChild("Toolbar")
local tbc = tb:FindFirstChild("Content")
local ld = tbc:FindFirstChild("Leading")
local sbn = ld:FindFirstChild("SidebarButton")
local simg = sbn:FindFirstChild("Image")
local tr = tbc:FindFirstChild("Trailing")
local cp = cb:FindFirstChild("CornerClip")
local sep = b:FindFirstChild("Separator")
local u = g:FindFirstChild("UIScale")
local p = g:FindFirstChild("WindowPill")
local ccL = tb:FindFirstChild("CornerClipLeft")
local T = game:GetService("TweenService")
local U = game:GetService("UserInputService")
local wb = {}
for _, nm in ipairs({"Exit","Minimize","Zoom"}) do
  local bn = wf:FindFirstChild(nm)
  if bn then
    local ic = bn:FindFirstChild("Icon")
    wb[nm] = {btn=bn, icon=ic}
  end
end
-- drag
local dragging = false; local ds, bp
ta.InputBegan:Connect(function(i)
  if (i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch) then
    dragging = true; ds = i.Position; bp = b.Position
  end
end)
U.InputChanged:Connect(function(i)
  if dragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then
    local d = i.Position - ds
    b.Position = UDim2.new(bp.X.Scale, bp.X.Offset + d.X, bp.Y.Scale, bp.Y.Offset + d.Y)
  end
end)
U.InputEnded:Connect(function(i)
  if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
    dragging = false
  end
end)
-- close
wb.Exit.btn.MouseButton1Click:Connect(function()
  local tY = b.AbsoluteSize.Y * 2
  T:Create(b, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, tY)}):Play()
  task.delay(0.25, function() g:Destroy() end)
end)
-- zoom
local maxed = false; local pSz, pPos
wb.Zoom.btn.MouseButton1Click:Connect(function()
  maxed = not maxed
  if maxed then
    pSz = b.Size; pPos = b.Position
    T:Create(b, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = UDim2.fromScale(1, 1), Position = UDim2.fromScale(0.5, 0.5)}):Play()
    T:Create(bc, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {CornerRadius = UDim.new(0, 0)}):Play()
  else
    T:Create(b, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = pSz or UDim2.fromOffset(850, 530), Position = pPos or UDim2.fromScale(0.5, 0.5)}):Play()
    T:Create(bc, TweenInfo.new(0.5, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {CornerRadius = UDim.new(0, 10)}):Play()
  end
end)
-- minimize
local mined = false
wb.Minimize.btn.MouseButton1Click:Connect(function()
  mined = not mined
  local tY = mined and b.AbsoluteSize.Y * 2 or 0
  T:Create(b, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, tY)}):Play()
  T:Create(u, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale = mined and 0 or 1}):Play()
end)
-- window pill
p.MouseButton1Click:Connect(function()
  mined = not mined
  local tY = mined and b.AbsoluteSize.Y * 2 or 0
  T:Create(b, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Position = UDim2.new(0.5, 0, 0.5, tY)}):Play()
  T:Create(u, TweenInfo.new(0.25, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Scale = mined and 0 or 1}):Play()
end)
-- pill hover
local ct
p.MouseEnter:Connect(function()
  if ct then ct:Cancel() end
  ct = T:Create(p, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {ImageTransparency = 0.15}); ct:Play()
end)
p.MouseLeave:Connect(function()
  if ct then ct:Cancel() end
  ct = T:Create(p, TweenInfo.new(0.4, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {ImageTransparency = 0.5}); ct:Play()
end)
-- sidebar toggle
local sbVis = true
simg.MouseButton1Click:Connect(function()
  sbVis = not sbVis; sep.Visible = sbVis
  local sSize = sbVis and UDim2.new(0,200,1,0) or UDim2.new(0,0,1,0)
  local cSize = sbVis and UDim2.new(1,-201,1,0) or UDim2.new(1,0,1,0)
  local cSize2 = sbVis and UDim2.new(0,10,0.5,0) or UDim2.new(0,10,0,0)
  T:Create(cb, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = cSize}):Play()
  T:Create(sm:FindFirstChild("UIPadding"), TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {PaddingLeft = sbVis and UDim.new(0,0) or UDim.new(0,-200)}):Play()
  local t1 = T:Create(sm, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = sSize})
  T:Create(ccL, TweenInfo.new(0.6, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out), {Size = cSize2}):Play()
  t1:Play()
  if not sbVis then t1.Completed:Connect(function() cp.Visible = false end) end
end)
-- handles
local hF = Instance.new("Folder"); hF.Name = "Handles"; hF.Parent = g
local hC = {{"E",Vector2.new(1,0.5),UDim2.fromScale(1,0.5),UDim2.new(0,6,1,0),8},{"N",Vector2.new(0.5,0),UDim2.fromScale(0.5,0),UDim2.new(1,0,0,6),8},{"NE",Vector2.new(1,0),UDim2.fromScale(1,0),UDim2.fromOffset(10,10),9},{"NW",Vector2.new(0,0),UDim2.fromScale(0,0),UDim2.fromOffset(10,10),9},{"S",Vector2.new(0.5,1),UDim2.fromScale(0.5,1),UDim2.new(1,0,0,6),8},{"SE",Vector2.new(1,1),UDim2.fromScale(1,1),UDim2.fromOffset(10,10),9},{"SW",Vector2.new(0,1),UDim2.fromScale(0,1),UDim2.fromOffset(10,10),9},{"W",Vector2.new(0,0.5),UDim2.fromScale(0,0.5),UDim2.new(0,6,1,0),8}}
local mW=350;local mH=250;local sA,sO
for _,h in ipairs(hC)do
  local f=Instance.new("Frame");f.Name=h[1];f.AnchorPoint=h[2];f.BackgroundTransparency=1;f.BorderSizePixel=0;f.Position=h[3];f.Size=h[4];f.ZIndex=h[5];f.Parent=hF
  local d=Instance.new("UIDragDetector");d.Name="UIDragDetector";d.ResponseStyle=Enum.UIDragDetectorResponseStyle.CustomOffset;d.SelectionModeDragSpeed=UDim2.new();d.SelectionModeRotateSpeed=0;d.Parent=f
  d.DragStart:Connect(function()sA=b.AbsoluteSize;sO=Vector2.new(b.Position.X.Offset,b.Position.Y.Offset)end)
  d.DragContinue:Connect(function()
    local dV=Vector2.new(d.DragUDim2.X.Offset,d.DragUDim2.Y.Offset);local dn=h[1]
    local dv=Vector2.new(dn:find("E")and 1 or(dn:find("W")and -1 or 0),dn:find("S")and 1 or(dn:find("N")and -1 or 0))
    local n=Vector2.new(dv.X~=0 and dV.X*dv.X or 0,dv.Y~=0 and dV.Y*dv.Y or 0)
    local o=sA+n;o=Vector2.new(math.max(mW,o.X),math.max(mH,o.Y))
    local p=o-sA;local q=Vector2.new(dv.X<0 and -p.X*0.5 or p.X*0.5,dv.Y<0 and -p.Y*0.5 or p.Y*0.5)
    local r=sO+q;b.Size=UDim2.fromOffset(o.X,o.Y);b.Position=UDim2.new(0.5,r.X,0.5,r.Y)
  end)
end
-- layout fix
task.defer(function()for _,d in ipairs(b:GetDescendants())do if pcall(function()return d.Size end)then local s=d.Size;d.Size=UDim2.fromOffset(0,0);d.Size=s end end end)
task.delay(1,function()for _,d in ipairs(b:GetDescendants())do if pcall(function()return d.Size end)then local s=d.Size;d.Size=UDim2.fromOffset(0,0);d.Size=s end end end)
print("MYRIAD v1.6.3 UI LOADED")
