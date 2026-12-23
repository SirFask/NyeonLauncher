local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")

-- ลิงก์ไปยังสคริปต์หลัก
local ScriptURL = "https://githubusercontent.com"

-- เลือก Parent ที่ปลอดภัยและเข้ากันได้กับ Executor หลายตัว
local TargetParent = (gethui and gethui()) or CoreGui

-- ลบ UI เก่าออกหากมีการรันซ้ำ
if TargetParent:FindFirstChild("NyeonLauncherUI") then
    TargetParent.NyeonLauncherUI:Destroy()
end

-- สร้าง ScreenGui หลัก
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NyeonLauncherUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = TargetParent

-- กรอบหน้าต่างหลัก
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 310, 0, 180)
MainFrame.Position = UDim2.new(0.5, -155, 0.5, -90)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(55, 55, 65)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- แถบหัวข้อด้านบน (ใช้เป็นพื้นที่สำหรับจับลากหน้าต่าง)
local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 38)
TopBar.BackgroundColor3 = Color3.fromRGB(32, 32, 38)
TopBar.BorderSizePixel = 0
TopBar.Parent = MainFrame

local TopCorner = Instance.new("UICorner")
TopCorner.CornerRadius = UDim.new(0, 10)
TopCorner.Parent = TopBar

-- ชื่อตัวรัน Nyeon Launcher
local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 1, 0)
TitleLabel.Position = UDim2.new(0, 14, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "Nyeon Launcher"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 15
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.Parent = TopBar

-- ปุ่มปิดหน้าต่าง (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 28, 0, 28)
CloseBtn.Position = UDim2.new(1, -33, 0.5, -14)
CloseBtn.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.TextSize = 14
CloseBtn.Parent = TopBar

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseBtn

CloseBtn.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- 1. ระบบลากหน้าต่างแบบ Custom (รองรับทั้ง Mouse บน PC และ Touch บนมือถือ)
local dragging = false
local dragInput, dragStart, startPos

TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

TopBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

-- กล่องแสดงสถานะการเชื่อมต่อ GitHub
local StatusBox = Instance.new("Frame")
StatusBox.Size = UDim2.new(1, -28, 0, 46)
StatusBox.Position = UDim2.new(0, 14, 0, 50)
StatusBox.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
StatusBox.BorderSizePixel = 0
StatusBox.Parent = MainFrame

local StatusCorner = Instance.new("UICorner")
StatusCorner.CornerRadius = UDim.new(0, 8)
StatusCorner.Parent = StatusBox

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -16, 1, 0)
StatusLabel.Position = UDim2.new(0, 8, 0, 0)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "สถานะ: กำลังเริ่มต้น..."
StatusLabel.TextColor3 = Color3.fromRGB(240, 200, 80)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 12
StatusLabel.TextWrapped = true
StatusLabel.Parent = StatusBox

-- 2. ปุ่มรันสคริปต์ (Execute) ปรับขนาดเพื่อแบ่งพื้นที่ให้ปุ่ม Refresh
local RunBtn = Instance.new("TextButton")
RunBtn.Size = UDim2.new(0.68, -18, 0, 44)
RunBtn.Position = UDim2.new(0, 14, 0, 112)
RunBtn.BackgroundColor3 = Color3.fromRGB(45, 160, 95)
RunBtn.Text = "รันสคริปต์ (Execute)"
RunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RunBtn.Font = Enum.Font.GothamBold
RunBtn.TextSize = 14
RunBtn.Parent = MainFrame

local RunCorner = Instance.new("UICorner")
RunCorner.CornerRadius = UDim.new(0, 8)
RunCorner.Parent = RunBtn

-- ปุ่มโหลดโค้ดใหม่ (Refresh)
local RefreshBtn = Instance.new("TextButton")
RefreshBtn.Size = UDim2.new(0.32, -14, 0, 44)
RefreshBtn.Position = UDim2.new(0.68, 0, 0, 112)
RefreshBtn.BackgroundColor3 = Color3.fromRGB(60, 120, 210)
RefreshBtn.Text = "Refresh"
RefreshBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RefreshBtn.Font = Enum.Font.GothamBold
RefreshBtn.TextSize = 14
RefreshBtn.Parent = MainFrame

local RefreshCorner = Instance.new("UICorner")
RefreshCorner.CornerRadius = UDim.new(0, 8)
RefreshCorner.Parent = RefreshBtn

-- ตัวแปรเก็บโค้ดและสถานะการโหลด
local CachedScript = nil
local isFetching = false

-- ฟังก์ชันดึงโค้ดจาก GitHub (เติมค่าสุ่มท้ายลิงก์เพื่อป้องกันระบบจำค่าเก่า / Cache)
local function FetchScript()
    if isFetching then return end
    isFetching = true
    CachedScript = nil
    
    StatusLabel.Text = "สถานะ: กำลังเชื่อมต่อ GitHub..."
    StatusLabel.TextColor3 = Color3.fromRGB(240, 200, 80)

    task.spawn(function()
        -- เติม ?t=เวลาปัจจุบัน เพื่อบังคับให้ดึงไฟล์ล่าสุดจาก GitHub เสมอ
        local noCacheURL = ScriptURL .. "?t=" .. tostring(os.time())
        local success, response = pcall(function()
            return game:HttpGet(noCacheURL)
        end)

        if success and type(response) == "string" and #response > 0 then
            -- ตรวจสอบว่า GitHub ส่งหน้า 404 Not Found กลับมาหรือไม่
            if response:sub(1, 14) == "404: Not Found" then
                StatusLabel.Text = "Error: ไม่พบไฟล์บน GitHub (404)"
                StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
            else
                CachedScript = response
                StatusLabel.Text = "สถานะ: โหลดโค้ดสำเร็จ (พร้อมรัน)"
                StatusLabel.TextColor3 = Color3.fromRGB(80, 230, 130)
            end
        else
            StatusLabel.Text = "Error: เชื่อมต่อล้มเหลว (" .. tostring(response):sub(1, 30) .. ")"
            StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
        end
        isFetching = false
    end)
end

-- เรียกใช้งานการโหลดครั้งแรกทันทีที่เปิด UI
FetchScript()

-- การทำงานเมื่อกดปุ่ม Refresh
RefreshBtn.MouseButton1Click:Connect(function()
    FetchScript()
end)

-- 3. การทำงานเมื่อกดปุ่มรันสคริปต์ พร้อมระบบตรวจสอบ Error อย่างละเอียด
RunBtn.MouseButton1Click:Connect(function()
    if isFetching then
        StatusLabel.Text = "สถานะ: กรุณารอสักครู่ กำลังโหลดไฟล์..."
        StatusLabel.TextColor3 = Color3.fromRGB(240, 160, 60)
        return
    end

    if not CachedScript then
        StatusLabel.Text = "สถานะ: ไม่มีโค้ดให้รัน กด Refresh เพื่อลองใหม่"
        StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
        return
    end

    StatusLabel.Text = "สถานะ: กำลังตรวจสอบและรันสคริปต์..."
    StatusLabel.TextColor3 = Color3.fromRGB(100, 190, 255)

    -- ขั้นตอนที่ 1: แปลงโค้ดเป็นฟังก์ชัน (เช็ก Syntax Error ก่อนรัน)
    local compiledFunc, compileErr = loadstring(CachedScript)
    if not compiledFunc then
        StatusLabel.Text = "Syntax Error: โค้ดปลายทางเขียนผิดไวยากรณ์"
        StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
        warn("[Nyeon Launcher - Compile Error]:", compileErr)
        return
    end

    -- ขั้นตอนที่ 2: สั่งรันจริงด้วย task.spawn และ pcall (เช็ก Runtime Error)
    task.spawn(function()
        local runSuccess, runtimeErr = pcall(compiledFunc)
        if runSuccess then
            StatusLabel.Text = "สถานะ: รันสคริปต์สำเร็จ!"
            StatusLabel.TextColor3 = Color3.fromRGB(80, 230, 130)
        else
            StatusLabel.Text = "Runtime Error: " .. tostring(runtimeErr):sub(1, 45)
            StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
            warn("[Nyeon Launcher - Runtime Error]:", runtimeErr)
        end
    end)
end)
