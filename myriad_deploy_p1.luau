--[[ Myriad v1.6.3 — Full Deobfuscation & 1:1 Faithful Replica ]]
-- Part 1: Base UI (ScreenGui, Body, Sidebar, Window Controls)

local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local function c(hex, alphaPct)
  return Color3.fromHex(hex), 1 - (alphaPct / 100)
end

local bodyColor, bodyTrans = c("202023", 84)
local sepColor, sepTrans = c("000000", 50)
local contentColor, contentTrans = c("1C1C1E", 100)
local titlebarColor, titlebarTrans = c("363636", 100)
local font = Font.new("rbxassetid://12187365364")
local fontBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.Bold)
local fontSemiBold = Font.new("rbxassetid://12187365364", Enum.FontWeight.SemiBold)

local gui = Instance.new("ScreenGui")
gui.Name = "Cascade"; gui.IgnoreGuiInset = true; gui.ResetOnSpawn = false; gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling; gui.DisplayOrder = 200; gui.OnTopOfCoreBlur = true; gui.Parent = CoreGui

local uiScale = Instance.new("UIScale"); uiScale.Name = "UIScale"; uiScale.Parent = gui

local windowPill = Instance.new("ImageButton")
windowPill.Name = "WindowPill"; windowPill.AnchorPoint = Vector2.new(0.5, 0); windowPill.AutoButtonColor = false; windowPill.BackgroundTransparency = 1; windowPill.BorderSizePixel = 0; windowPill.Image = "rbxassetid://93520763686656"; windowPill.ImageTransparency = 0.5; windowPill.Position = UDim2.new(0.5, 0, 0, 10); windowPill.Size = UDim2.fromOffset(180, 5); windowPill.Parent = gui
Instance.new("UICorner", windowPill).CornerRadius = UDim.new(1, 0)

local window = Instance.new("Frame")
window.Name = "Window"; window.BackgroundTransparency = 1; window.BorderSizePixel = 0; window.Size = UDim2.fromScale(1, 1); window.AnchorPoint = Vector2.new(0.5, 0.5); window.Position = UDim2.fromScale(0.5, 0.5); window.Parent = gui

local body = Instance.new("Frame")
body.Name = "Body"; body.BackgroundColor3 = bodyColor; body.BackgroundTransparency = bodyTrans; body.BorderSizePixel = 0; body.AnchorPoint = Vector2.new(0.5, 0.5); body.Position = UDim2.fromScale(0.5, 0.5); body.Size = UDim2.fromOffset(850, 530); body.Parent = window
Instance.new("UICorner", body).CornerRadius = UDim.new(0, 10)

local bodyLayout = Instance.new("UIListLayout")
bodyLayout.FillDirection = Enum.FillDirection.Horizontal; bodyLayout.Padding = UDim.new(0, 0); bodyLayout.SortOrder = Enum.SortOrder.LayoutOrder; bodyLayout.Parent = body

local sidebarMargins = Instance.new("Frame")
sidebarMargins.Name = "Sidebar"; sidebarMargins.BackgroundTransparency = 1; sidebarMargins.BorderSizePixel = 0; sidebarMargins.Size = UDim2.new(0, 200, 1, 0); sidebarMargins.ClipsDescendants = true; sidebarMargins.Parent = body
Instance.new("UIPadding", sidebarMargins).Name = "UIPadding"

local sidebar = Instance.new("Frame")
sidebar.Name = "Margins"; sidebar.BackgroundTransparency = 1; sidebar.BorderSizePixel = 0; sidebar.Size = UDim2.new(0, 200, 1, 0); sidebar.Parent = sidebarMargins

local sidebarLI = Instance.new("Folder"); sidebarLI.Name = "LayoutIgnore"; sidebarLI.Parent = sidebar

local shadowFrame = Instance.new("Frame")
shadowFrame.Name = "Shadow"; shadowFrame.AnchorPoint = Vector2.new(1, 0); shadowFrame.BackgroundColor3 = Color3.fromRGB(255,255,255); shadowFrame.BackgroundTransparency = 1; shadowFrame.BorderSizePixel = 0; shadowFrame.Position = UDim2.new(1, 2, 0, 0); shadowFrame.Size = UDim2.new(0, 5, 1, 0); shadowFrame.ZIndex = 0; shadowFrame.Parent = sidebarLI
Instance.new("UIGradient", shadowFrame).Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}

Instance.new("UIPadding", sidebar).Name = "UIPadding"

local sidebarToolbar = Instance.new("Frame")
sidebarToolbar.Name = "Toolbar"; sidebarToolbar.BackgroundTransparency = 1; sidebarToolbar.BorderSizePixel = 0; sidebarToolbar.Size = UDim2.new(1, 0, 0, 52); sidebarToolbar.Parent = sidebar

local wcFrame = Instance.new("Frame")
wcFrame.Name = "WindowControls"; wcFrame.AnchorPoint = Vector2.new(0, 0.5); wcFrame.BackgroundTransparency = 1; wcFrame.BorderSizePixel = 0; wcFrame.Position = UDim2.fromScale(0, 0.5); wcFrame.Size = UDim2.fromOffset(92, 38); wcFrame.Parent = sidebarToolbar
do
  local l = Instance.new("UIListLayout"); l.FillDirection = Enum.FillDirection.Horizontal; l.Padding = UDim.new(0, 8); l.SortOrder = Enum.SortOrder.LayoutOrder; l.VerticalAlignment = Enum.VerticalAlignment.Center; l.Parent = wcFrame
  local p = Instance.new("UIPadding"); p.PaddingLeft = UDim.new(0, 20); p.PaddingRight = UDim.new(0, 20); p.Parent = wcFrame
end

local wcButtons = {}
local btnData = {
  {Name="Exit",Clr="FF5F57",Icn="rbxassetid://94781753558308",Ord=0},
  {Name="Minimize",Clr="FEBC2E",Icn="rbxassetid://118368309445367",Ord=1},
  {Name="Zoom",Clr="28C840",Icn="rbxassetid://114376524082699",Ord=2},
}
for _, d in ipairs(btnData) do
  local btn = Instance.new("ImageButton")
  btn.Name = d.Name; btn.AutoButtonColor = false; btn.BackgroundTransparency = 1; btn.BorderSizePixel = 0; btn.Image = "rbxassetid://132228700346004"; btn.ImageColor3 = Color3.fromHex(d.Clr); btn.ImageTransparency = 0; btn.LayoutOrder = d.Ord; btn.Size = UDim2.fromOffset(12, 12); btn.Parent = wcFrame
  Instance.new("ImageLabel", btn).Name = "Stroke"
  local ic = Instance.new("ImageLabel")
  ic.Name = "Icon"; ic.AnchorPoint = Vector2.new(0.5, 0.5); ic.BackgroundTransparency = 1; ic.BorderSizePixel = 0; ic.Image = d.Icn; ic.ImageColor3 = Color3.fromRGB(0,0,0); ic.ImageTransparency = 0.50; ic.Position = UDim2.fromScale(0.5, 0.5); ic.Size = UDim2.fromScale(1, 1); ic.Visible = false; ic.Parent = btn
  wcButtons[d.Name] = btn
  btn.MouseEnter:Connect(function() ic.Visible = true end)
  btn.MouseLeave:Connect(function() ic.Visible = false end)
end

-- Version labels
local vLbl = Instance.new("TextLabel")
vLbl.Name = "Version"; vLbl.BackgroundTransparency = 1; vLbl.BorderSizePixel = 0; vLbl.FontFace = fontBold; vLbl.Size = UDim2.fromOffset(0, 20); vLbl.Text = "v1.6.3"; vLbl.TextColor3 = Color3.fromRGB(255,255,255); vLbl.TextTransparency = 0.15; vLbl.TextSize = 16; vLbl.TextXAlignment = Enum.TextXAlignment.Left; vLbl.Parent = sidebarToolbar

local vSub = Instance.new("TextLabel")
vSub.Name = "VersionSub"; vSub.BackgroundTransparency = 1; vSub.BorderSizePixel = 0; vSub.FontFace = font; vSub.Size = UDim2.fromOffset(0, 14); vSub.Text = "Release"; vSub.TextColor3 = Color3.fromRGB(255,255,255); vSub.TextTransparency = 0.45; vSub.TextSize = 12; vSub.TextXAlignment = Enum.TextXAlignment.Left; vSub.Parent = sidebarToolbar

-- Sidebar list
local sList = Instance.new("ScrollingFrame")
sList.Name = "SidebarList"; sList.AutomaticCanvasSize = Enum.AutomaticSize.Y; sList.BackgroundTransparency = 1; sList.BorderSizePixel = 0; sList.CanvasSize = UDim2.new(); sList.Position = UDim2.fromOffset(0, 52); sList.ScrollBarImageColor3 = Color3.fromRGB(0,0,0); sList.ScrollBarImageTransparency = 0.7; sList.ScrollBarThickness = 6; sList.Size = UDim2.new(1,0,1,-52); sList.Parent = sidebar
do
  local l = Instance.new("UIListLayout"); l.Padding = UDim.new(0, 9); l.SortOrder = Enum.SortOrder.LayoutOrder; l.HorizontalAlignment = Enum.HorizontalAlignment.Right; l.Parent = sList
  local p = Instance.new("UIPadding"); p.PaddingLeft = UDim.new(0, 10); p.PaddingRight = UDim.new(0, 10); p.PaddingBottom = UDim.new(0, 10); p.Parent = sList
end

local its = {{"Standards","rbxassetid://91422740186540"},{"Info","rbxassetid://119759031878732"},{"Settings","rbxassetid://80354232922163"}}
for _, it in ipairs(its) do
  local btn = Instance.new("TextButton")
  btn.Name = it[1]; btn.AutoButtonColor = false; btn.BackgroundTransparency = 1; btn.BackgroundColor3 = Color3.fromRGB(10,130,255); btn.BorderSizePixel = 0; btn.FontFace = Font.new("rbxasset://fonts/families/SourceSansPro.json"); btn.Size = UDim2.new(0,180,0,28); btn.Text = ""; btn.TextSize = 14; btn.Parent = sList
  Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
  local t = Instance.new("TextLabel"); t.Name = "Title"; t.BackgroundTransparency = 1; t.BorderSizePixel = 0; t.FontFace = font; t.Size = UDim2.new(1,-22,0,20); t.Text = it[1]; t.TextSize = 15; t.TextColor3 = Color3.fromRGB(255,255,255); t.TextTransparency = 0; t.TextXAlignment = Enum.TextXAlignment.Left; t.TextTruncate = Enum.TextTruncate.AtEnd; t.Parent = btn
end

-- Separator
local separator = Instance.new("Frame")
separator.Name = "Separator"; separator.AnchorPoint = Vector2.new(1,0); separator.BackgroundColor3 = sepColor; separator.BackgroundTransparency = sepTrans; separator.BorderSizePixel = 0; separator.LayoutOrder = 1; separator.Position = UDim2.fromScale(1,0); separator.Size = UDim2.new(0,1,1,0); separator.Parent = body

-- Content Body
local contentBody = Instance.new("Frame")
contentBody.Name = "ContentBody"; contentBody.AnchorPoint = Vector2.new(1,0); contentBody.BackgroundColor3 = contentColor; contentBody.BackgroundTransparency = contentTrans; contentBody.BorderSizePixel = 0; contentBody.ClipsDescendants = true; contentBody.LayoutOrder = 2; contentBody.Position = UDim2.fromScale(1,0); contentBody.Size = UDim2.new(1,-201,1,0); contentBody.Parent = body
Instance.new("UICorner", contentBody).CornerRadius = UDim.new(0, 10)

local content = Instance.new("Frame")
content.Name = "Content"; content.BackgroundTransparency = 1; content.BorderSizePixel = 0; content.ClipsDescendants = true; content.Position = UDim2.fromOffset(0, 52); content.Size = UDim2.new(1,0,1,-52); content.Parent = contentBody
Instance.new("UIPadding", content).Name = "Margins"

local cornerClip = Instance.new("Frame")
cornerClip.Name = "CornerClip"; cornerClip.AnchorPoint = Vector2.new(0,1); cornerClip.BackgroundColor3 = contentColor; cornerClip.BackgroundTransparency = contentTrans; cornerClip.BorderSizePixel = 0; cornerClip.Position = UDim2.fromScale(0,1); cornerClip.Size = UDim2.fromOffset(10,10); cornerClip.ZIndex = -1; cornerClip.Parent = contentBody

-- LayoutIgnore
local bodyLI = Instance.new("Folder"); bodyLI.Name = "LayoutIgnore"; bodyLI.Parent = body

local topArea = Instance.new("TextButton")
topArea.Name = "TopArea"; topArea.AutoButtonColor = false; topArea.Active = false; topArea.BackgroundTransparency = 1; topArea.BorderSizePixel = 0; topArea.Size = UDim2.new(1,0,0,52); topArea.ZIndex = 0; topArea.Text = ""; topArea.Modal = false; topArea.Parent = bodyLI

local dropShadow = Instance.new("ImageLabel")
dropShadow.Name = "Dropshadow"; dropShadow.AnchorPoint = Vector2.new(0.5,0.5); dropShadow.BackgroundTransparency = 1; dropShadow.BorderSizePixel = 0; dropShadow.Image = "rbxassetid://138260268144845"; dropShadow.ImageTransparency = 0.65; dropShadow.Interactable = false; dropShadow.Position = UDim2.new(0.5,0,0.5,3); dropShadow.ScaleType = Enum.ScaleType.Slice; dropShadow.Size = UDim2.new(1,24,1,24); dropShadow.SliceCenter = Rect.new(28,26,96,94); dropShadow.ZIndex = 0; dropShadow.Parent = bodyLI

-- Toolbar
local titlebar = Instance.new("Frame")
titlebar.Name = "Toolbar"; titlebar.BackgroundColor3 = titlebarColor; titlebar.BackgroundTransparency = titlebarTrans; titlebar.BorderSizePixel = 0; titlebar.Size = UDim2.new(1,0,0,52); titlebar.Parent = contentBody
Instance.new("UICorner", titlebar).CornerRadius = UDim.new(0, 10)

local tShadow = Instance.new("Frame")
tShadow.Name = "Shadow"; tShadow.AnchorPoint = Vector2.new(1,0); tShadow.BackgroundTransparency = 1; tShadow.BorderSizePixel = 0; tShadow.Position = UDim2.fromScale(1,1); tShadow.Size = UDim2.new(1,0,0,2); tShadow.ZIndex = 0; tShadow.Parent = titlebar
local tsg = Instance.new("UIGradient"); tsg.Color = ColorSequence.new{ColorSequenceKeypoint.new(0,Color3.fromRGB(0,0,0)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,255,255))}; tsg.Rotation = -90; tsg.Transparency = NumberSequence.new{NumberSequenceKeypoint.new(0,0.5),NumberSequenceKeypoint.new(1,1)}; tsg.Parent = tShadow

local tbContent = Instance.new("Frame")
tbContent.Name = "Content"; tbContent.BackgroundTransparency = 1; tbContent.BorderSizePixel = 0; tbContent.Size = UDim2.fromScale(1,1); tbContent.Parent = titlebar

local leading = Instance.new("Frame")
leading.Name = "Leading"; leading.BackgroundTransparency = 1; leading.BorderSizePixel = 0; leading.Size = UDim2.fromScale(0,1); leading.Parent = tbContent
do
  local l = Instance.new("UIListLayout"); l.FillDirection = Enum.FillDirection.Horizontal; l.Padding = UDim.new(0,8); l.SortOrder = Enum.SortOrder.LayoutOrder; l.VerticalAlignment = Enum.VerticalAlignment.Center; l.Parent = leading
  Instance.new("UIPadding", leading).PaddingLeft = UDim.new(0, 12); Instance.new("UIPadding", leading).PaddingRight = UDim.new(0, 12)
end

local ts = Instance.new("Frame")
ts.Name = "TitleSubtitle"; ts.AutomaticSize = Enum.AutomaticSize.XY; ts.BackgroundTransparency = 1; ts.BorderSizePixel = 0; ts.LayoutOrder = 2; ts.Parent = leading
do
  local l = Instance.new("UIListLayout"); l.Padding = UDim.new(0,2); l.SortOrder = Enum.SortOrder.LayoutOrder; l.VerticalAlignment = Enum.VerticalAlignment.Center; l.Parent = ts
  Instance.new("UIPadding", ts)
end

local ttl = Instance.new("TextLabel")
ttl.Name = "Title"; ttl.AutomaticSize = Enum.AutomaticSize.X; ttl.BackgroundTransparency = 1; ttl.BorderSizePixel = 0; ttl.FontFace = fontSemiBold; ttl.LineHeight = 0; ttl.RichText = true; ttl.Size = UDim2.fromOffset(0,20); ttl.Text = "Myriad"; ttl.TextColor3 = Color3.fromRGB(255,255,255); ttl.TextTransparency = 0.15; ttl.TextSize = 16; ttl.Parent = ts

local sttl = Instance.new("TextLabel")
sttl.Name = "Subtitle"; sttl.AutomaticSize = Enum.AutomaticSize.X; sttl.BackgroundTransparency = 1; sttl.BorderSizePixel = 0; sttl.FontFace = font; sttl.LayoutOrder = 1; sttl.RichText = true; sttl.Size = UDim2.fromOffset(0,14); sttl.Text = "The General Validity Test | Release v1.6.3"; sttl.TextColor3 = Color3.fromRGB(255,255,255); sttl.TextTransparency = 0.45; sttl.TextSize = 12; sttl.Visible = true; sttl.Parent = ts

local sBtn = Instance.new("Frame")
sBtn.Name = "SidebarButton"; sBtn.AutomaticSize = Enum.AutomaticSize.XY; sBtn.BackgroundTransparency = 1; sBtn.BorderSizePixel = 0; sBtn.Size = UDim2.fromOffset(38,34); sBtn.Parent = leading

local sImg = Instance.new("ImageButton")
sImg.Name = "Image"; sImg.AnchorPoint = Vector2.new(0.5,0.5); sImg.AutoButtonColor = false; sImg.BackgroundTransparency = 1; sImg.BorderSizePixel = 0; sImg.Image = "rbxassetid://74380920233260"; sImg.ImageColor3 = Color3.fromRGB(255,255,255); sImg.ImageTransparency = 0.45; sImg.Position = UDim2.fromScale(0.5,0.5); sImg.Size = UDim2.fromOffset(20,16); sImg.Parent = sBtn

local trailing = Instance.new("Frame")
trailing.Name = "Trailing"; trailing.BackgroundTransparency = 1; trailing.BorderSizePixel = 0; trailing.Size = UDim2.fromScale(0,1); trailing.Parent = tbContent
do
  Instance.new("UIPadding", trailing).PaddingLeft = UDim.new(0, 12); Instance.new("UIPadding", trailing).PaddingRight = UDim.new(0, 12)
  local l = Instance.new("UIListLayout"); l.HorizontalAlignment = Enum.HorizontalAlignment.Right; l.SortOrder = Enum.SortOrder.LayoutOrder; l.VerticalAlignment = Enum.VerticalAlignment.Center; l.Parent = trailing
end

-- Corner clips for toolbar
local ccR = Instance.new("Frame"); ccR.Name = "CornerClipRight"; ccR.AnchorPoint = Vector2.new(1,1); ccR.BackgroundColor3 = titlebarColor; ccR.BackgroundTransparency = titlebarTrans; ccR.BorderSizePixel = 0; ccR.Position = UDim2.fromScale(1,1); ccR.Size = UDim2.new(0,10,0.5,0); ccR.ZIndex = -1; ccR.Parent = titlebar
local ccL = Instance.new("Frame"); ccL.Name = "CornerClipLeft"; ccL.AnchorPoint = Vector2.new(0,1); ccL.BackgroundColor3 = titlebarColor; ccL.BackgroundTransparency = titlebarTrans; ccL.BorderSizePixel = 0; ccL.Position = UDim2.fromScale(0,1); ccL.Size = UDim2.new(0,10,1,0); ccL.ZIndex = -1; ccL.Parent = titlebar

print("PART 1 DEPLOYED")
