--// HİLEYİ ÖNCE YÜKLE
loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Animation-Pack-FE-88221"))()

-- biraz bekle UI gelsin
task.wait(0.5)

--// RX TEXT FIX
local function fixText(v)
    if (v:IsA("TextLabel") or v:IsA("TextButton")) and v.Text == "Animation Packs" then
        v.Text = "RX Animation Packs"
    end
end

--// SİYAH-BEYAZ THEME (SADECE DOĞRU PANEL)
local function applyBlackWhite(v)
    local parent = v.Parent
    if not parent then return end

    local label = parent:FindFirstChildWhichIsA("TextLabel")

    if label and label.Text == "Animation Packs" then
        if v:IsA("Frame") then
            v.BackgroundColor3 = Color3.fromRGB(15,15,15)
        elseif v:IsA("TextButton") then
            v.BackgroundColor3 = Color3.fromRGB(30,30,30)
            v.TextColor3 = Color3.fromRGB(240,240,240)
        elseif v:IsA("TextLabel") then
            v.TextColor3 = Color3.fromRGB(240,240,240)
        end
    end
end

-- mevcutları uygula
for _,v in ipairs(game:GetDescendants()) do
    fixText(v)
    applyBlackWhite(v)
end

-- sonradan gelenleri yakala
game.DescendantAdded:Connect(function(v)
    fixText(v)
    applyBlackWhite(v)
end)
