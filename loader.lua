local ScriptURL = "https://raw." .. "https://githubusercontent.com" .. "SirFask/Nyeon/refs/heads/main/main.lua"

local success, response = pcall(function()
    return game:HttpGet(ScriptURL)
end)

if success and response and response ~= "" then
    loadstring(response)()
else
    warn("ไม่สามารถโหลดสคริปต์ได้ กรุณาตรวจสอบสถานะไฟล์")
end
