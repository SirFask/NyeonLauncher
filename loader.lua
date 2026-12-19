local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

-- ลิงก์ไปยังสคริปต์หลัก (แยกโปรเจกต์ชัดเจน)
local ScriptURL = "https://raw." .. "githubusercontent" .. ".com/SirFask/Nyeon/refs/heads/main/main.lua"

-- ลบ UI เก่าออกหากมีการรันซ้ำ
if CoreGui:FindFirstChild("NyeonLauncherUI") then
    CoreGui.NyeonLauncherUI:Destroy()
end

-- สร้าง ScreenGui หลัก
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "NyeonLauncherUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = CoreGui

-- กรอบหน้าต่างหลัก (รองรับทั้ง PC และมือถือ)
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 300, 0, 175)
MainFrame.Position = UDim2.new(0.5, -150, 0.5, -87)
MainFrame.BackgroundColor3 = Color3.fromRGB(24, 24, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(55, 55, 65)
MainStroke.Thickness = 1.5
MainStroke.Parent = MainFrame

-- แถบหัวข้อด้านบน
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

-- กล่องแสดงสถานะการเชื่อมต่อ GitHub
local StatusBox = Instance.new("Frame")
StatusBox.Size = UDim2.new(1, -28, 0, 42)
StatusBox.Position = UDim2.new(0, 14, 0, 52)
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
StatusLabel.Text = "สถานะ: กำลังตรวจสอบการเชื่อมต่อ GitHub..."
StatusLabel.TextColor3 = Color3.fromRGB(240, 200, 80)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 12
StatusLabel.TextWrapped = true
StatusLabel.Parent = StatusBox

-- ปุ่มรันสคริปต์ (Execute)
local RunBtn = Instance.new("TextButton")
RunBtn.Size = UDim2.new(1, -28, 0, 44)
RunBtn.Position = UDim2.new(0, 14, 0, 110)
RunBtn.BackgroundColor3 = Color3.fromRGB(45, 160, 95)
RunBtn.Text = "รันสคริปต์ (Execute)"
RunBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
RunBtn.Font = Enum.Font.GothamBold
RunBtn.TextSize = 15
RunBtn.Parent = MainFrame

local RunCorner = Instance.new("UICorner")
RunCorner.CornerRadius = UDim.new(0, 8)
RunCorner.Parent = RunBtn

-- ตัวแปรเก็บโค้ดที่ดึงมาจาก GitHub
local CachedScript = nil

-- ฟังก์ชันตรวจสอบการเชื่อมต่อ GitHub อัตโนมัติ
task.spawn(function()
    local success, response = pcall(function()
        return game:HttpGet(ScriptURL)
    end)

    if success and response and response ~= "" then
        CachedScript = response
        StatusLabel.Text = "สถานะ: เชื่อมต่อ GitHub สำเร็จ (พร้อมใช้งาน)"
        StatusLabel.TextColor3 = Color3.fromRGB(80, 230, 130)
    else
        StatusLabel.Text = "สถานะ: เชื่อมต่อ GitHub ล้มเหลว (ไม่พบไฟล์)"
        StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
    end
end)

-- การทำงานเมื่อกดปุ่มรันสคริปต์
RunBtn.MouseButton1Click:Connect(function()
    if CachedScript then
        StatusLabel.Text = "สถานะ: กำลังเปิดใช้งานสคริปต์..."
        StatusLabel.TextColor3 = Color3.fromRGB(100, 190, 255)
        
        local runSuccess, err = pcall(function()
            loadstring(CachedScript)()
        end)

        if runSuccess then
            StatusLabel.Text = "สถานะ: รันสคริปต์สำเร็จ!"
            StatusLabel.TextColor3 = Color3.fromRGB(80, 230, 130)
        else
            StatusLabel.Text = "สถานะ: โค้ดสคริปต์มีข้อผิดพลาด"
            StatusLabel.TextColor3 = Color3.fromRGB(240, 85, 85)
            warn("Nyeon Launcher Error:", err)
        end
    else
        StatusLabel.Text = "สถานะ: กรุณารอการเชื่อมต่อหรือเช็กไฟล์"
        StatusLabel.TextColor3 = Color3.fromRGB(240, 160, 60)
    end
end)
