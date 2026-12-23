local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local HttpService = game:GetService("HttpService")

local DefaultURL = "https://raw." .. "githubusercontent" .. ".com/SirFask/Nyeon/refs/heads/main/main.lua"
local TargetParent = (gethui and gethui()) or CoreGui
if TargetParent:FindFirstChild("NyeonLauncherV1") then
    TargetParent.NyeonLauncherV1:Destroy()
end

local SaveFile = "NyeonLauncherV1_Save.json"
local AppData = {
    themeIdx = 1,
    autoExec = false,
    saved = { { name = "Nyeon Main Script", content = DefaultURL } }
}

pcall(function()
    if isfile and readfile and isfile(SaveFile) then
        local data = HttpService:JSONDecode(readfile(SaveFile))
        if data and data.saved then AppData = data end
    end
end)

local function SaveData()
    pcall(function()
        if writefile then writefile(SaveFile, HttpService:JSONEncode(AppData)) end
    end)
end

local Themes = {
    { n = "1. แดง-ม่วง", p = Color3.fromRGB(239,68,68), s = Color3.fromRGB(139,92,246), a = Color3.fromRGB(236,72,153), bg = Color3.fromRGB(26,15,28), top = Color3.fromRGB(38,20,42), box = Color3.fromRGB(45,24,50), bd = Color3.fromRGB(239,68,68) },
    { n = "2. ทอง-ไข่", p = Color3.fromRGB(245,158,11), s = Color3.fromRGB(254,240,138), a = Color3.fromRGB(251,191,36), bg = Color3.fromRGB(28,23,14), top = Color3.fromRGB(42,34,18), box = Color3.fromRGB(50,41,22), bd = Color3.fromRGB(245,158,11) },
    { n = "3. ม่วง-แดง", p = Color3.fromRGB(139,92,246), s = Color3.fromRGB(239,68,68), a = Color3.fromRGB(244,63,94), bg = Color3.fromRGB(24,16,32), top = Color3.fromRGB(35,22,46), box = Color3.fromRGB(42,27,56), bd = Color3.fromRGB(139,92,246) },
    { n = "4. ม่วง-ฟ้า", p = Color3.fromRGB(139,92,246), s = Color3.fromRGB(6,182,212), a = Color3.fromRGB(236,72,153), bg = Color3.fromRGB(17,19,32), top = Color3.fromRGB(24,28,46), box = Color3.fromRGB(30,35,56), bd = Color3.fromRGB(6,182,212) },
    { n = "5. แดง-ดำ", p = Color3.fromRGB(220,38,38), s = Color3.fromRGB(69,10,10), a = Color3.fromRGB(239,68,68), bg = Color3.fromRGB(15,11,12), top = Color3.fromRGB(26,14,16), box = Color3.fromRGB(34,18,20), bd = Color3.fromRGB(220,38,38) },
    { n = "6. น้ำตาล-ม่วง", p = Color3.fromRGB(180,83,9), s = Color3.fromRGB(139,92,246), a = Color3.fromRGB(168,85,247), bg = Color3.fromRGB(26,19,24), top = Color3.fromRGB(38,27,35), box = Color3.fromRGB(46,33,42), bd = Color3.fromRGB(180,83,9) },
    { n = "7. สีเดียวล้วน", p = Color3.fromRGB(59,130,246), s = Color3.fromRGB(59,130,246), a = Color3.fromRGB(59,130,246), bg = Color3.fromRGB(16,22,34), top = Color3.fromRGB(22,31,48), box = Color3.fromRGB(28,39,60), bd = Color3.fromRGB(59,130,246) }
}

local CurTheme = Themes[AppData.themeIdx] or Themes[1]
local ScreenGui = Instance.new("ScreenGui", TargetParent)
ScreenGui.Name = "NyeonLauncherV1"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- ปุ่มวงกลมลอยอิสระเวลากดกากบาท
local ReopenBtn = Instance.new("TextButton", ScreenGui)
ReopenBtn.Size = UDim2.new(0, 54, 0, 54)
ReopenBtn.Position = UDim2.new(1, -74, 0, 20)
ReopenBtn.BackgroundColor3 = Color3.new(1, 1, 1)
ReopenBtn.Text = "✨"
ReopenBtn.TextColor3 = Color3.new(1, 1, 1)
ReopenBtn.Font = Enum.Font.GothamBold
ReopenBtn.TextSize = 22
ReopenBtn.Visible = false
ReopenBtn.ZIndex = 100
Instance.new("UICorner", ReopenBtn).CornerRadius = UDim.new(1, 0)
local BubbleGrad = Instance.new("UIGradient", ReopenBtn)
local BubbleStroke = Instance.new("UIStroke", ReopenBtn)
BubbleStroke.Color = Color3.new(1, 1, 1)
BubbleStroke.Thickness = 2
BubbleStroke.Transparency = 0.25
BubbleStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

-- กรอบหน้าต่างหลัก
local TargetW, TargetH = 490, 295
local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Size = UDim2.new(0, TargetW, 0, TargetH)
MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
MainFrame.BackgroundColor3 = CurTheme.bg
MainFrame.BackgroundTransparency = 0.04
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true
MainFrame.Active = true

local MainCorner = Instance.new("UICorner", MainFrame)
MainCorner.CornerRadius = UDim.new(0, 14)

-- แสงสีขาวหมุนวนรอบกรอบตลอดเวลา
local WhiteStroke = Instance.new("UIStroke", MainFrame)
WhiteStroke.Color = Color3.new(1, 1, 1)
WhiteStroke.Thickness = 2.2
WhiteStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

local WhiteGrad = Instance.new("UIGradient", WhiteStroke)
WhiteGrad.Transparency = NumberSequence.new({
    NumberSequenceKeypoint.new(0, 0.88),
    NumberSequenceKeypoint.new(0.75, 0.88),
    NumberSequenceKeypoint.new(0.88, 0),
    NumberSequenceKeypoint.new(0.95, 0.15),
    NumberSequenceKeypoint.new(1, 0.88)
})
-- แถบหัวข้อด้านบน (TopBar)
local TopBar = Instance.new("Frame", MainFrame)
TopBar.Size = UDim2.new(1, 0, 0, 48)
TopBar.BackgroundColor3 = CurTheme.top
TopBar.BorderSizePixel = 0
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 14)

local TopDiv = Instance.new("Frame", TopBar)
TopDiv.Size = UDim2.new(1, 0, 0, 1)
TopDiv.Position = UDim2.new(0, 0, 1, -1)
TopDiv.BackgroundColor3 = CurTheme.bd
TopDiv.BackgroundTransparency = 0.55
TopDiv.BorderSizePixel = 0

local Dot = Instance.new("Frame", TopBar)
Dot.Size = UDim2.new(0, 10, 0, 10)
Dot.Position = UDim2.new(0, 16, 0.5, -5)
Dot.BackgroundColor3 = Color3.new(1, 1, 1)
Dot.BorderSizePixel = 0
Instance.new("UICorner", Dot).CornerRadius = UDim.new(1, 0)
local DotGrad = Instance.new("UIGradient", Dot)

local BrandLabel = Instance.new("TextLabel", TopBar)
BrandLabel.Size = UDim2.new(0, 165, 1, 0)
BrandLabel.Position = UDim2.new(0, 34, 0, 0)
BrandLabel.BackgroundTransparency = 1
BrandLabel.Text = "NYEON LAUNCHER"
BrandLabel.TextColor3 = Color3.new(1, 1, 1)
BrandLabel.Font = Enum.Font.GothamBlack
BrandLabel.TextSize = 15
BrandLabel.TextXAlignment = Enum.TextXAlignment.Left
local BrandGrad = Instance.new("UIGradient", BrandLabel)

local VerBadge = Instance.new("TextLabel", TopBar)
VerBadge.Size = UDim2.new(0, 38, 0, 20)
VerBadge.Position = UDim2.new(0, 196, 0.5, -10)
VerBadge.BackgroundColor3 = Color3.new(1, 1, 1)
VerBadge.BackgroundTransparency = 0.92
VerBadge.Text = "v1.0"
VerBadge.TextColor3 = Color3.fromRGB(226, 232, 240)
VerBadge.Font = Enum.Font.GothamBold
VerBadge.TextSize = 11
Instance.new("UICorner", VerBadge).CornerRadius = UDim.new(0, 5)
local VerStroke = Instance.new("UIStroke", VerBadge)
VerStroke.Color = CurTheme.bd
VerStroke.Transparency = 0.5

local function MakeTopBtn(txt, offX, bg, fg)
    local b = Instance.new("TextButton", TopBar)
    b.Size = UDim2.new(0, 30, 0, 30)
    b.Position = UDim2.new(1, offX, 0.5, -15)
    b.BackgroundColor3 = bg
    b.BackgroundTransparency = 0.85
    b.Text = txt
    b.TextColor3 = fg
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)
    return b
end

local GearBtn = MakeTopBtn("⚙", -108, Color3.new(1, 1, 1), Color3.fromRGB(226, 232, 240))
local MinBtn = MakeTopBtn("−", -72, Color3.new(1, 1, 1), Color3.fromRGB(226, 232, 240))
local CloseBtn = MakeTopBtn("✕", -36, Color3.fromRGB(239, 68, 68), Color3.fromRGB(252, 165, 165))
CloseBtn.BackgroundTransparency = 0.72

-- เมนูย่อยสไลด์ลงมาจากรูปฟันเฟืองมุมขวาบน
local GearDrop = Instance.new("Frame", MainFrame)
GearDrop.Size = UDim2.new(0, 185, 0, 114)
GearDrop.Position = UDim2.new(1, -198, 0, 52)
GearDrop.BackgroundColor3 = CurTheme.top
GearDrop.BorderSizePixel = 0
GearDrop.Visible = false
GearDrop.ZIndex = 80
Instance.new("UICorner", GearDrop).CornerRadius = UDim.new(0, 10)
local DropStroke = Instance.new("UIStroke", GearDrop)
DropStroke.Color = CurTheme.bd
DropStroke.Transparency = 0.4

local DropList = Instance.new("UIListLayout", GearDrop)
DropList.Padding = UDim.new(0, 4)
DropList.HorizontalAlignment = Enum.HorizontalAlignment.Center
Instance.new("UIPadding", GearDrop).PaddingTop = UDim.new(0, 6)

local MenuBtns = {}
local function MakeMenuBtn(id, label)
    local b = Instance.new("TextButton", GearDrop)
    b.Size = UDim2.new(1, -12, 0, 31)
    b.BackgroundColor3 = Color3.new(1, 1, 1)
    b.BackgroundTransparency = (id == "executor") and 0.82 or 1
    b.Text = "  " .. label
    b.TextColor3 = Color3.fromRGB(226, 232, 240)
    b.Font = Enum.Font.GothamSemibold
    b.TextSize = 12.5
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.ZIndex = 82
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    MenuBtns[id] = b
    return b
end

local MenuExec = MakeMenuBtn("executor", "⚡ หน้าหลัก (Executor)")
local MenuSaved = MakeMenuBtn("saved", "★ เซฟไฟล์ (" .. #AppData.saved .. ")")
local MenuSet = MakeMenuBtn("settings", "🎨 การตั้งค่า (โทนสี)")

-- พื้นที่เนื้อหาหลัก
local ContentArea = Instance.new("Frame", MainFrame)
ContentArea.Size = UDim2.new(1, 0, 1, -48)
ContentArea.Position = UDim2.new(0, 0, 0, 48)
ContentArea.BackgroundTransparency = 1

local Pages = {}
local function MakePage(name)
    local p = Instance.new("Frame", ContentArea)
    p.Size = UDim2.new(1, 0, 1, 0)
    p.BackgroundTransparency = 1
    p.Visible = (name == "executor")
    Pages[name] = p
    return p
end

local PageExec = MakePage("executor")
local PageSaved = MakePage("saved")
local PageSettings = MakePage("settings")

-- หน้า 1: Executor (ช่องสคริปต์ใหญ่ + ปุ่มรันล่างขวา)
local EditorWrap = Instance.new("Frame", PageExec)
EditorWrap.Size = UDim2.new(1, -32, 0, 162)
EditorWrap.Position = UDim2.new(0, 16, 0, 14)
EditorWrap.BackgroundColor3 = Color3.fromRGB(10, 10, 16)
EditorWrap.BackgroundTransparency = 0.12
Instance.new("UICorner", EditorWrap).CornerRadius = UDim.new(0, 10)
local EdStroke = Instance.new("UIStroke", EditorWrap)
EdStroke.Color = CurTheme.bd
EdStroke.Transparency = 0.45

local UrlBox = Instance.new("TextBox", EditorWrap)
UrlBox.Size = UDim2.new(1, -48, 1, -16)
UrlBox.Position = UDim2.new(0, 12, 0, 8)
UrlBox.BackgroundTransparency = 1
UrlBox.Text = AppData.saved[1] and AppData.saved[1].content or DefaultURL
UrlBox.PlaceholderText = "วางลิงก์ Raw GitHub หรือโค้ดสคริปต์ที่นี่..."
UrlBox.TextColor3 = Color3.fromRGB(248, 250, 252)
UrlBox.PlaceholderColor3 = Color3.fromRGB(120, 125, 140)
UrlBox.Font = Enum.Font.Code
UrlBox.TextSize = 12.5
UrlBox.TextXAlignment = Enum.TextXAlignment.Left
UrlBox.TextYAlignment = Enum.TextYAlignment.Top
UrlBox.TextWrapped = true
UrlBox.MultiLine = true
UrlBox.ClearTextOnFocus = false
UrlBox.ClipsDescendants = true

local SaveQuickBtn = Instance.new("TextButton", EditorWrap)
SaveQuickBtn.Size = UDim2.new(0, 32, 0, 32)
SaveQuickBtn.Position = UDim2.new(1, -40, 0, 8)
SaveQuickBtn.BackgroundColor3 = CurTheme.box
SaveQuickBtn.Text = "★"
SaveQuickBtn.TextColor3 = Color3.fromRGB(253, 224, 71)
SaveQuickBtn.Font = Enum.Font.GothamBold
SaveQuickBtn.TextSize = 16
Instance.new("UICorner", SaveQuickBtn).CornerRadius = UDim.new(0, 8)
local StarStroke = Instance.new("UIStroke", SaveQuickBtn)
StarStroke.Color = CurTheme.bd
StarStroke.Transparency = 0.5

local BottomBar = Instance.new("Frame", PageExec)
BottomBar.Size = UDim2.new(1, -32, 0, 42)
BottomBar.Position = UDim2.new(0, 16, 1, -54)
BottomBar.BackgroundTransparency = 1

local RefreshBtn = Instance.new("TextButton", BottomBar)
RefreshBtn.Size = UDim2.new(0, 88, 1, 0)
RefreshBtn.BackgroundColor3 = CurTheme.box
RefreshBtn.Text = "↻ Refresh"
RefreshBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
RefreshBtn.Font = Enum.Font.GothamSemibold
RefreshBtn.TextSize = 12.5
Instance.new("UICorner", RefreshBtn).CornerRadius = UDim.new(0, 10)
local RefStroke = Instance.new("UIStroke", RefreshBtn)
RefStroke.Color = CurTheme.bd
RefStroke.Transparency = 0.5

local CopyBtn = Instance.new("TextButton", BottomBar)
CopyBtn.Size = UDim2.new(0, 88, 1, 0)
CopyBtn.Position = UDim2.new(0, 96, 0, 0)
CopyBtn.BackgroundColor3 = CurTheme.box
CopyBtn.Text = "❐ คัดลอก"
CopyBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
CopyBtn.Font = Enum.Font.GothamSemibold
CopyBtn.TextSize = 12.5
Instance.new("UICorner", CopyBtn).CornerRadius = UDim.new(0, 10)
local CopyStroke = Instance.new("UIStroke", CopyBtn)
CopyStroke.Color = CurTheme.bd
CopyStroke.Transparency = 0.5

local RunBtn = Instance.new("TextButton", BottomBar)
RunBtn.Size = UDim2.new(1, -196, 1, 0)
RunBtn.Position = UDim2.new(0, 196, 0, 0)
RunBtn.BackgroundColor3 = Color3.new(1, 1, 1)
RunBtn.Text = "⏳ กำลังเชื่อมต่อ..."
RunBtn.TextColor3 = Color3.new(1, 1, 1)
RunBtn.Font = Enum.Font.GothamBold
RunBtn.TextSize = 13.5
Instance.new("UICorner", RunBtn).CornerRadius = UDim.new(0, 10)
local RunGrad = Instance.new("UIGradient", RunBtn)
-- หน้า 2: Saved Scripts
local SavedHeader = Instance.new("TextLabel", PageSaved)
SavedHeader.Size = UDim2.new(1, -120, 0, 26)
SavedHeader.Position = UDim2.new(0, 16, 0, 10)
SavedHeader.BackgroundTransparency = 1
SavedHeader.Text = "★ รายการไฟล์ที่บันทึกไว้"
SavedHeader.TextColor3 = Color3.fromRGB(226, 232, 240)
SavedHeader.Font = Enum.Font.GothamBold
SavedHeader.TextSize = 13
SavedHeader.TextXAlignment = Enum.TextXAlignment.Left

local BackSavedBtn = Instance.new("TextButton", PageSaved)
BackSavedBtn.Size = UDim2.new(0, 92, 0, 26)
BackSavedBtn.Position = UDim2.new(1, -108, 0, 10)
BackSavedBtn.BackgroundColor3 = CurTheme.box
BackSavedBtn.Text = "← กลับหน้าหลัก"
BackSavedBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
BackSavedBtn.Font = Enum.Font.GothamSemibold
BackSavedBtn.TextSize = 11.5
Instance.new("UICorner", BackSavedBtn).CornerRadius = UDim.new(0, 7)

local SavedScroll = Instance.new("ScrollingFrame", PageSaved)
SavedScroll.Size = UDim2.new(1, -32, 1, -48)
SavedScroll.Position = UDim2.new(0, 16, 0, 42)
SavedScroll.BackgroundTransparency = 1
SavedScroll.BorderSizePixel = 0
SavedScroll.ScrollBarThickness = 4
SavedScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
SavedScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
Instance.new("UIListLayout", SavedScroll).Padding = UDim.new(0, 6)

-- หน้า 3: Settings (โทนสี 7 สไตล์)
local SetHeader = Instance.new("TextLabel", PageSettings)
SetHeader.Size = UDim2.new(1, -120, 0, 26)
SetHeader.Position = UDim2.new(0, 16, 0, 10)
SetHeader.BackgroundTransparency = 1
SetHeader.Text = "🎨 เลือกโทนสีทั้งหน้าต่าง (7 สไตล์)"
SetHeader.TextColor3 = Color3.fromRGB(226, 232, 240)
SetHeader.Font = Enum.Font.GothamBold
SetHeader.TextSize = 13
SetHeader.TextXAlignment = Enum.TextXAlignment.Left

local BackSetBtn = Instance.new("TextButton", PageSettings)
BackSetBtn.Size = UDim2.new(0, 92, 0, 26)
BackSetBtn.Position = UDim2.new(1, -108, 0, 10)
BackSetBtn.BackgroundColor3 = CurTheme.box
BackSetBtn.Text = "← กลับหน้าหลัก"
BackSetBtn.TextColor3 = Color3.fromRGB(226, 232, 240)
BackSetBtn.Font = Enum.Font.GothamSemibold
BackSetBtn.TextSize = 11.5
Instance.new("UICorner", BackSetBtn).CornerRadius = UDim.new(0, 7)

local ThemeGrid = Instance.new("ScrollingFrame", PageSettings)
ThemeGrid.Size = UDim2.new(1, -32, 0, 152)
ThemeGrid.Position = UDim2.new(0, 16, 0, 42)
ThemeGrid.BackgroundTransparency = 1
ThemeGrid.BorderSizePixel = 0
ThemeGrid.ScrollBarThickness = 4
ThemeGrid.CanvasSize = UDim2.new(0, 0, 0, 0)
ThemeGrid.AutomaticCanvasSize = Enum.AutomaticSize.Y

local GridLayout = Instance.new("UIGridLayout", ThemeGrid)
GridLayout.CellSize = UDim2.new(0.5, -5, 0, 34)
GridLayout.CellPadding = UDim2.new(0, 8, 0, 6)

local AutoRow = Instance.new("Frame", PageSettings)
AutoRow.Size = UDim2.new(1, -32, 0, 36)
AutoRow.Position = UDim2.new(0, 16, 1, -44)
AutoRow.BackgroundColor3 = CurTheme.box
AutoRow.BorderSizePixel = 0
Instance.new("UICorner", AutoRow).CornerRadius = UDim.new(0, 8)

local AutoLabel = Instance.new("TextLabel", AutoRow)
AutoLabel.Size = UDim2.new(1, -60, 1, 0)
AutoLabel.Position = UDim2.new(0, 12, 0, 0)
AutoLabel.BackgroundTransparency = 1
AutoLabel.Text = "Auto-Execute ทันทีที่โหลดเสร็จ"
AutoLabel.TextColor3 = Color3.fromRGB(226, 232, 240)
AutoLabel.Font = Enum.Font.GothamSemibold
AutoLabel.TextSize = 12.5
AutoLabel.TextXAlignment = Enum.TextXAlignment.Left

local AutoToggle = Instance.new("TextButton", AutoRow)
AutoToggle.Size = UDim2.new(0, 42, 0, 22)
AutoToggle.Position = UDim2.new(1, -50, 0.5, -11)
AutoToggle.BackgroundColor3 = AppData.autoExec and CurTheme.p or Color3.fromRGB(60, 60, 75)
AutoToggle.Text = AppData.autoExec and "ON" or "OFF"
AutoToggle.TextColor3 = Color3.new(1, 1, 1)
AutoToggle.Font = Enum.Font.GothamBold
AutoToggle.TextSize = 11
Instance.new("UICorner", AutoToggle).CornerRadius = UDim.new(1, 0)

-- หน้าต่างตั้งชื่อเซฟไฟล์ในตัวแอพ (In-App Modal)
local SaveModal = Instance.new("Frame", MainFrame)
SaveModal.Size = UDim2.new(1, 0, 1, 0)
SaveModal.BackgroundColor3 = Color3.fromRGB(8, 8, 14)
SaveModal.BackgroundTransparency = 0.25
SaveModal.Visible = false
SaveModal.ZIndex = 90

local ModalCard = Instance.new("Frame", SaveModal)
ModalCard.Size = UDim2.new(0, 310, 0, 145)
ModalCard.AnchorPoint = Vector2.new(0.5, 0.5)
ModalCard.Position = UDim2.new(0.5, 0, 0.5, 0)
ModalCard.BackgroundColor3 = CurTheme.top
ModalCard.ZIndex = 91
Instance.new("UICorner", ModalCard).CornerRadius = UDim.new(0, 12)
local ModalStroke = Instance.new("UIStroke", ModalCard)
ModalStroke.Color = CurTheme.bd
ModalStroke.Thickness = 1.5

local ModalTitle = Instance.new("TextLabel", ModalCard)
ModalTitle.Size = UDim2.new(1, -24, 0, 24)
ModalTitle.Position = UDim2.new(0, 14, 0, 12)
ModalTitle.BackgroundTransparency = 1
ModalTitle.Text = "⭐ ตั้งชื่อไฟล์สคริปต์ที่ต้องการบันทึก"
ModalTitle.TextColor3 = Color3.new(1, 1, 1)
ModalTitle.Font = Enum.Font.GothamBold
ModalTitle.TextSize = 13
ModalTitle.TextXAlignment = Enum.TextXAlignment.Left
ModalTitle.ZIndex = 92

local SaveNameBox = Instance.new("TextBox", ModalCard)
SaveNameBox.Size = UDim2.new(1, -28, 0, 36)
SaveNameBox.Position = UDim2.new(0, 14, 0, 44)
SaveNameBox.BackgroundColor3 = Color3.fromRGB(10, 10, 16)
SaveNameBox.Text = ""
SaveNameBox.PlaceholderText = "พิมพ์ชื่อไฟล์ที่นี่..."
SaveNameBox.TextColor3 = Color3.new(1, 1, 1)
SaveNameBox.Font = Enum.Font.Gotham
SaveNameBox.TextSize = 13
SaveNameBox.ZIndex = 92
Instance.new("UICorner", SaveNameBox).CornerRadius = UDim.new(0, 8)
local NameStroke = Instance.new("UIStroke", SaveNameBox)
NameStroke.Color = CurTheme.bd

local CancelSaveBtn = Instance.new("TextButton", ModalCard)
CancelSaveBtn.Size = UDim2.new(0, 76, 0, 32)
CancelSaveBtn.Position = UDim2.new(1, -176, 1, -44)
CancelSaveBtn.BackgroundColor3 = Color3.new(1, 1, 1)
CancelSaveBtn.BackgroundTransparency = 0.88
CancelSaveBtn.Text = "ยกเลิก"
CancelSaveBtn.TextColor3 = Color3.fromRGB(203, 213, 225)
CancelSaveBtn.Font = Enum.Font.GothamBold
CancelSaveBtn.TextSize = 12.5
CancelSaveBtn.ZIndex = 92
Instance.new("UICorner", CancelSaveBtn).CornerRadius = UDim.new(0, 8)

local ConfirmSaveBtn = Instance.new("TextButton", ModalCard)
ConfirmSaveBtn.Size = UDim2.new(0, 84, 0, 32)
ConfirmSaveBtn.Position = UDim2.new(1, -92, 1, -44)
ConfirmSaveBtn.BackgroundColor3 = Color3.new(1, 1, 1)
ConfirmSaveBtn.Text = "บันทึกไฟล์"
ConfirmSaveBtn.TextColor3 = Color3.new(1, 1, 1)
ConfirmSaveBtn.Font = Enum.Font.GothamBold
ConfirmSaveBtn.TextSize = 12.5
ConfirmSaveBtn.ZIndex = 92
Instance.new("UICorner", ConfirmSaveBtn).CornerRadius = UDim.new(0, 8)
local ConfirmGrad = Instance.new("UIGradient", ConfirmSaveBtn)

-- ระบบเปลี่ยนโทนสีทั้งหน้าต่าง (7 สไตล์)
local ThemeCards = {}
local function ApplyTheme(idx)
    local t = Themes[idx] or Themes[1]
    CurTheme = t
    AppData.themeIdx = idx
    SaveData()

    MainFrame.BackgroundColor3 = t.bg
    TopBar.BackgroundColor3 = t.top
    TopDiv.BackgroundColor3 = t.bd
    VerStroke.Color = t.bd
    GearDrop.BackgroundColor3 = t.top
    DropStroke.Color = t.bd
    EdStroke.Color = t.bd
    SaveQuickBtn.BackgroundColor3 = t.box
    StarStroke.Color = t.bd
    RefreshBtn.BackgroundColor3 = t.box
    RefStroke.Color = t.bd
    CopyBtn.BackgroundColor3 = t.box
    CopyStroke.Color = t.bd
    BackSavedBtn.BackgroundColor3 = t.box
    BackSetBtn.BackgroundColor3 = t.box
    AutoRow.BackgroundColor3 = t.box
    ModalCard.BackgroundColor3 = t.top
    ModalStroke.Color = t.bd
    NameStroke.Color = t.bd
    if AppData.autoExec then AutoToggle.BackgroundColor3 = t.p end

    local seq = ColorSequence.new({
        ColorSequenceKeypoint.new(0, t.p),
        ColorSequenceKeypoint.new(0.5, t.s),
        ColorSequenceKeypoint.new(1, t.a)
    })
    BrandGrad.Color = seq
    DotGrad.Color = seq
    RunGrad.Color = seq
    BubbleGrad.Color = seq
    ConfirmGrad.Color = seq

    for i, c in ipairs(ThemeCards) do
        c.btn.BackgroundColor3 = t.box
        c.stroke.Color = (i == idx) and t.p or Color3.new(1, 1, 1)
        c.stroke.Transparency = (i == idx) and 0.1 or 0.88
    end
end

for i, th in ipairs(Themes) do
    local card = Instance.new("TextButton", ThemeGrid)
    card.BackgroundColor3 = CurTheme.box
    card.Text = "      " .. th.n
    card.TextColor3 = Color3.fromRGB(240, 240, 245)
    card.Font = Enum.Font.GothamSemibold
    card.TextSize = 11.5
    card.TextXAlignment = Enum.TextXAlignment.Left
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
    local st = Instance.new("UIStroke", card)
    st.Thickness = 1.4

    local sw = Instance.new("Frame", card)
    sw.Size = UDim2.new(0, 16, 0, 16)
    sw.Position = UDim2.new(0, 8, 0.5, -8)
    sw.BackgroundColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", sw).CornerRadius = UDim.new(0, 5)
    Instance.new("UIGradient", sw).Color = ColorSequence.new(th.p, th.s)

    ThemeCards[i] = { btn = card, stroke = st }
    card.MouseButton1Click:Connect(function() ApplyTheme(i) end)
end

ApplyTheme(AppData.themeIdx)
-- แอนิเมชันแสงขาวรอบกรอบ + สีวิ่งวนไม่หยุด
local animConn
animConn = RunService.RenderStepped:Connect(function(dt)
    if not ScreenGui or not ScreenGui.Parent then
        animConn:Disconnect()
        return
    end
    WhiteGrad.Rotation = (WhiteGrad.Rotation + dt * 115) % 360
    local off = Vector2.new(math.sin(os.clock() * 2.2) * 0.45, 0)
    BrandGrad.Offset = off
    RunGrad.Offset = off
    BubbleGrad.Offset = off
end)

-- เอฟเฟควงกลมโปร่งใสขยายเป็นสี่เหลี่ยมตอนเปิด
local function PlayIntro()
    MainFrame.Visible = true
    ContentArea.Visible = false
    TopBar.Visible = false
    MainFrame.Position = UDim2.new(0.5, 0, 0.5, 85)
    MainFrame.Size = UDim2.new(0, 56, 0, 56)
    MainFrame.BackgroundTransparency = 0.85
    MainCorner.CornerRadius = UDim.new(1, 0)

    local t1 = TweenService:Create(MainFrame, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Position = UDim2.new(0.5, 0, 0.5, 0)
    })
    t1:Play()
    t1.Completed:Wait()

    TweenService:Create(MainCorner, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        CornerRadius = UDim.new(0, 14)
    }):Play()
    local t2 = TweenService:Create(MainFrame, TweenInfo.new(0.36, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, TargetW, 0, TargetH),
        BackgroundTransparency = 0.04
    })
    t2:Play()
    t2.Completed:Wait()

    TopBar.Visible = true
    ContentArea.Visible = true
end

task.spawn(PlayIntro)

-- เมนูฟันเฟือง & สลับหน้า
local dropOpen = false
local function ToggleDrop(st)
    dropOpen = (st ~= nil) and st or (not dropOpen)
    GearDrop.Visible = dropOpen
end

local function SwitchPage(name)
    for k, f in pairs(Pages) do f.Visible = (k == name) end
    for k, b in pairs(MenuBtns) do b.BackgroundTransparency = (k == name) and 0.82 or 1 end
    ToggleDrop(false)
end

GearBtn.MouseButton1Click:Connect(function() ToggleDrop() end)
MenuExec.MouseButton1Click:Connect(function() SwitchPage("executor") end)
MenuSaved.MouseButton1Click:Connect(function() SwitchPage("saved") end)
MenuSet.MouseButton1Click:Connect(function() SwitchPage("settings") end)
BackSavedBtn.MouseButton1Click:Connect(function() SwitchPage("executor") end)
BackSetBtn.MouseButton1Click:Connect(function() SwitchPage("executor") end)

AutoToggle.MouseButton1Click:Connect(function()
    AppData.autoExec = not AppData.autoExec
    SaveData()
    AutoToggle.Text = AppData.autoExec and "ON" or "OFF"
    AutoToggle.BackgroundColor3 = AppData.autoExec and CurTheme.p or Color3.fromRGB(60, 60, 75)
end)

-- ย่อ / ขยาย หน้าต่าง
local isMin = false
MinBtn.MouseButton1Click:Connect(function()
    ToggleDrop(false)
    isMin = not isMin
    MinBtn.Text = isMin and "+" or "−"
    ContentArea.Visible = not isMin
    TweenService:Create(MainFrame, TweenInfo.new(0.24, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = isMin and UDim2.new(0, TargetW, 0, 48) or UDim2.new(0, TargetW, 0, TargetH)
    }):Play()
end)

-- กดกากบาท -> เปลี่ยนเป็นปุ่มวงกลมลอยอิสระ
CloseBtn.MouseButton1Click:Connect(function()
    ToggleDrop(false)
    MainFrame.Visible = false
    ReopenBtn.Visible = true
end)

-- ระบบลากปุ่มวงกลมลอยอิสระ & กดเพื่อเปิดหน้าต่าง
local bDrag, bMoved, bStart, bPos
ReopenBtn.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        bDrag, bMoved, bStart, bPos = true, false, inp.Position, ReopenBtn.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then
                bDrag = false
                if not bMoved then
                    ReopenBtn.Visible = false
                    task.spawn(PlayIntro)
                end
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(inp)
    if bDrag and (inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch) then
        local d = inp.Position - bStart
        if d.Magnitude > 5 then bMoved = true end
        ReopenBtn.Position = UDim2.new(bPos.X.Scale, bPos.X.Offset + d.X, bPos.Y.Scale, bPos.Y.Offset + d.Y)
    end
end)

-- ระบบลากหน้าต่างหลัก
local drag, dInp, dStart, sPos
TopBar.InputBegan:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseButton1 or inp.UserInputType == Enum.UserInputType.Touch then
        drag, dStart, sPos = true, inp.Position, MainFrame.Position
        inp.Changed:Connect(function()
            if inp.UserInputState == Enum.UserInputState.End then drag = false end
        end)
    end
end)

TopBar.InputChanged:Connect(function(inp)
    if inp.UserInputType == Enum.UserInputType.MouseMovement or inp.UserInputType == Enum.UserInputType.Touch then
        dInp = inp
    end
end)

UserInputService.InputChanged:Connect(function(inp)
    if inp == dInp and drag then
        local d = inp.Position - dStart
        MainFrame.Position = UDim2.new(sPos.X.Scale, sPos.X.Offset + d.X, sPos.Y.Scale, sPos.Y.Offset + d.Y)
    end
end)
-- ระบบดึงโค้ด & รันสคริปต์จริง
local CachedScript, isFetching = nil, false

local function SetStatus(txt, reset)
    RunBtn.Text = txt
    if reset and CachedScript then
        local _, c = string.gsub(CachedScript, "\n", "\n")
        task.delay(2.2, function()
            if RunBtn and RunBtn.Parent then
                RunBtn.Text = string.format("▶ รันสคริปต์ (%d บรรทัด)", c + 1)
            end
        end)
    end
end

local function ExecScript()
    if not CachedScript or CachedScript == "" then
        SetStatus("⚠️ ไม่มีโค้ดให้รัน กด Refresh", false)
        return
    end
    local fn, err = loadstring(CachedScript)
    if not fn then
        SetStatus("❌ Syntax Error (ดูใน F9)", false)
        warn("[Nyeon Compile Error]:", err)
        return
    end
    task.spawn(function()
        local ok, rErr = pcall(fn)
        if ok then
            local _, c = string.gsub(CachedScript, "\n", "\n")
            SetStatus(string.format("✅ รันสคริปต์สำเร็จ! (%d บรรทัด)", c + 1), true)
        else
            SetStatus("❌ Runtime Error (ดูใน F9)", false)
            warn("[Nyeon Runtime Error]:", rErr)
        end
    end)
end

local function ProcessInput()
    if isFetching then return end
    local val = UrlBox.Text:match("^%s*(.-)%s*$")
    if val == "" then
        CachedScript = nil
        SetStatus("⚠️ ช่องใส่สคริปต์ว่างเปล่า", false)
        return
    end
    if val:sub(1, 7) == "http://" or val:sub(1, 8) == "https://" then
        isFetching, CachedScript = true, nil
        SetStatus("⏳ กำลังโหลดจากลิงก์...", false)
        task.spawn(function()
            local sep = string.find(val, "?") and "&" or "?"
            local ok, res = pcall(function()
                return game:HttpGet(val .. sep .. "t=" .. tostring(os.time()))
            end)
            if ok and type(res) == "string" and #res > 0 and res:sub(1, 14) ~= "404: Not Found" then
                CachedScript = res
                local _, c = string.gsub(res, "\n", "\n")
                SetStatus(string.format("▶ รันสคริปต์ (%d บรรทัด)", c + 1), false)
                if AppData.autoExec then ExecScript() end
            else
                SetStatus("❌ โหลดไม่สำเร็จ (เช็กลิงก์)", false)
            end
            isFetching = false
        end)
    else
        CachedScript = val
        local _, c = string.gsub(val, "\n", "\n")
        SetStatus(string.format("▶ รันสคริปต์ (%d บรรทัด)", c + 1), false)
    end
end

ProcessInput()

UrlBox:GetPropertyChangedSignal("Text"):Connect(function()
    local val = UrlBox.Text:match("^%s*(.-)%s*$")
    if val == "" then
        CachedScript = nil
        SetStatus("⚠️ ช่องใส่สคริปต์ว่างเปล่า", false)
    elseif val:sub(1, 7) ~= "http://" and val:sub(1, 8) ~= "https://" then
        CachedScript = val
        local _, c = string.gsub(val, "\n", "\n")
        SetStatus(string.format("▶ รันสคริปต์ (%d บรรทัด)", c + 1), false)
    else
        SetStatus("🔄 กด Refresh เพื่อโหลดจากลิงก์", false)
    end
end)

RefreshBtn.MouseButton1Click:Connect(ProcessInput)
RunBtn.MouseButton1Click:Connect(ExecScript)

CopyBtn.MouseButton1Click:Connect(function()
    local txt = CachedScript or UrlBox.Text:match("^%s*(.-)%s*$")
    if not txt or txt == "" then
        SetStatus("⚠️ ไม่มีข้อมูลให้คัดลอก", false)
        return
    end
    if setclipboard then
        setclipboard(txt)
        SetStatus("📋 คัดลอกเรียบร้อย!", true)
    else
        SetStatus("❌ ตัวรันไม่รองรับการคัดลอก", false)
    end
end)

-- ระบบเซฟไฟล์ & หน้าต่างตั้งชื่อในตัวแอพ
local function RenderSaved()
    MenuSaved.Text = "  ★ เซฟไฟล์ (" .. #AppData.saved .. ")"
    for _, ch in ipairs(SavedScroll:GetChildren()) do
        if ch:IsA("Frame") then ch:Destroy() end
    end
    for i, item in ipairs(AppData.saved) do
        local row = Instance.new("Frame", SavedScroll)
        row.Size = UDim2.new(1, -6, 0, 44)
        row.BackgroundColor3 = CurTheme.box
        Instance.new("UICorner", row).CornerRadius = UDim.new(0, 8)

        local t1 = Instance.new("TextLabel", row)
        t1.Size = UDim2.new(1, -110, 0, 20)
        t1.Position = UDim2.new(0, 10, 0, 4)
        t1.BackgroundTransparency = 1
        t1.Text = item.name
        t1.TextColor3 = Color3.new(1, 1, 1)
        t1.Font = Enum.Font.GothamBold
        t1.TextSize = 12.5
        t1.TextXAlignment = Enum.TextXAlignment.Left
        t1.TextTruncate = Enum.TextTruncate.AtEnd

        local t2 = Instance.new("TextLabel", row)
        t2.Size = UDim2.new(1, -110, 0, 16)
        t2.Position = UDim2.new(0, 10, 0, 23)
        t2.BackgroundTransparency = 1
        t2.Text = item.content
        t2.TextColor3 = Color3.fromRGB(180, 190, 210)
        t2.Font = Enum.Font.Code
        t2.TextSize = 10.5
        t2.TextXAlignment = Enum.TextXAlignment.Left
        t2.TextTruncate = Enum.TextTruncate.AtEnd

        local uBtn = Instance.new("TextButton", row)
        uBtn.Size = UDim2.new(0, 44, 0, 28)
        uBtn.Position = UDim2.new(1, -94, 0.5, -14)
        uBtn.BackgroundColor3 = CurTheme.p
        uBtn.Text = "ใช้"
        uBtn.TextColor3 = Color3.new(1, 1, 1)
        uBtn.Font = Enum.Font.GothamBold
        uBtn.TextSize = 11.5
        Instance.new("UICorner", uBtn).CornerRadius = UDim.new(0, 6)

        local dBtn = Instance.new("TextButton", row)
        dBtn.Size = UDim2.new(0, 40, 0, 28)
        dBtn.Position = UDim2.new(1, -46, 0.5, -14)
        dBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
        dBtn.Text = "ลบ"
        dBtn.TextColor3 = Color3.new(1, 1, 1)
        dBtn.Font = Enum.Font.GothamBold
        dBtn.TextSize = 11.5
        Instance.new("UICorner", dBtn).CornerRadius = UDim.new(0, 6)

        uBtn.MouseButton1Click:Connect(function()
            UrlBox.Text = item.content
            SwitchPage("executor")
            ProcessInput()
        end)
        dBtn.MouseButton1Click:Connect(function()
            table.remove(AppData.saved, i)
            SaveData()
            RenderSaved()
        end)
    end
end

SaveQuickBtn.MouseButton1Click:Connect(function()
    local cur = UrlBox.Text:match("^%s*(.-)%s*$")
    if cur == "" then
        SetStatus("⚠️ ช่องใส่สคริปต์ว่างเปล่า", true)
        return
    end
    SaveNameBox.Text = "Script " .. (#AppData.saved + 1)
    SaveModal.Visible = true
    SaveNameBox:CaptureFocus()
end)

CancelSaveBtn.MouseButton1Click:Connect(function()
    SaveModal.Visible = false
end)

ConfirmSaveBtn.MouseButton1Click:Connect(function()
    local cur = UrlBox.Text:match("^%s*(.-)%s*$")
    local name = SaveNameBox.Text:match("^%s*(.-)%s*$")
    if name == "" then name = "Script " .. (#AppData.saved + 1) end
    if cur ~= "" then
        table.insert(AppData.saved, { name = name, content = cur })
        SaveData()
        RenderSaved()
        SaveModal.Visible = false
        SetStatus('⭐ เซฟไฟล์ "' .. name .. '" แล้ว!', true)
    end
end)

RenderSaved()
