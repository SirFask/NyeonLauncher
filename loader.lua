local ScriptURL = "https://githubusercontent.com"

local success, response = pcall(function()
    return game:HttpGet(ScriptURL)
end)

if success and response and response ~= "" then
    loadstring(response)()
else
    warn("ไม่สามารถโหลดสคริปต์ได้ กรุณาตรวจสอบการเชื่อมต่อหรือสถานะไฟล์")
end
