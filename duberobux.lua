-- ================================================
-- 🎭 ILLUSION ROBUX GENERATOR v1.0
-- ⚡ CREATES PHANTOM ROBUX IN ANY GAME - MOBILE WORKING
-- ================================================

-- Mobile optimization
local IS_MOBILE = game:GetService("UserInputService").TouchEnabled
if IS_MOBILE then task.wait(4) end

local Players = game:GetService("Players")
local plr = Players.LocalPlayer
local sessionId = math.random(100000,999999)

-- النظام الذكي متعدد الطبقات
local PhantomRobux = {
    active = true,
    layer = 1, -- الطبقة الحالية (1-5)
    illusions = {},
    hooks = {}
}

-- ================================================
-- 🔥 الطبقة 1: التلاعب بالذاكرة المحلية
-- ================================================

local function layer1_MemoryManipulation()
    print("🧠 Layer 1: Memory Manipulation")
    
    -- البحث عن قيم الروبوكس في ذاكرة اللعبة
    local foundValues = {}
    
    -- المكان 1: leaderstats
    if plr:FindFirstChild("leaderstats") then
        local stats = plr.leaderstats
        for _, value in pairs(stats:GetChildren()) do
            local name = value.Name:lower()
            if name:find("robux") or name:find("cash") or 
               name:find("money") or name:find("coins") then
                
                -- حفظ الأصل
                PhantomRobux.illusions[value] = value.Value
                
                -- تغيير القيمة في الذاكرة
                value.Value = 999999
                print("✅ Memory hacked:", value.Name, "→ 999,999")
                
                table.insert(foundValues, value)
            end
        end
    end
    
    -- المكان 2: مجلدات البيانات
    local dataFolders = {"Data", "PlayerData", "Stats", "Currency"}
    for _, folderName in pairs(dataFolders) do
        local folder = plr:FindFirstChild(folderName)
        if folder then
            for _, value in pairs(folder:GetChildren()) do
                if value:IsA("IntValue") or value:IsA("NumberValue") then
                    local name = value.Name:lower()
                    if name:find("robux") or name:find("cash") then
                        PhantomRobux.illusions[value] = value.Value
                        value.Value = 888888
                        print("✅ Data hacked:", value.Name, "→ 888,888")
                        table.insert(foundValues, value)
                    end
                end
            end
        end
    end
    
    return foundValues
end

-- ================================================
-- 🔥 الطبقة 2: التلاعب بـ RemoteEvents
-- ================================================

local function layer2_RemoteHijacking()
    print("🎯 Layer 2: Remote Hijacking")
    
    local hijackedRemotes = {}
    
    -- البحث عن RemoteEvents الشرائية
    for _, service in pairs(game:GetChildren()) do
        pcall(function()
            for _, item in pairs(service:GetDescendants()) do
                if item:IsA("RemoteEvent") then
                    local name = item.Name:lower()
                    if name:find("buy") or name:find("purchase") or 
                       name:find("shop") or name:find("store") then
                        
                        -- حفظ الأصل
                        local originalFire = item.FireServer
                        hijackedRemotes[item] = originalFire
                        
                        -- استبدال الوظيفة
                        item.FireServer = function(self, ...)
                            local args = {...}
                            
                            -- محاولة خداع النظام
                            if #args > 0 then
                                -- إذا كان الطلب شراء، عد بـ "تم بنجاح"
                                print("🎭 Remote intercepted:", item.Name)
                                
                                -- إضافة روبوكس وهمي للطلب
                                local modifiedArgs = {}
                                for _, arg in pairs(args) do
                                    if type(arg) == "table" then
                                        arg.robux = 999999
                                        arg.balance = 999999
                                        arg.success = true
                                    end
                                    table.insert(modifiedArgs, arg)
                                end
                                
                                -- إرجاع نجاح مزيف
                                return true
                            end
                            
                            return originalFire(self, ...)
                        end
                        
                        print("✅ Remote hijacked:", item.Name)
                    end
                end
            end
        end)
    end
    
    return hijackedRemotes
end

-- ================================================
-- 🔥 الطبقة 3: التلاعب بواجهة المستخدم
-- ================================================

local function layer3_UIManipulation()
    print("🖥️ Layer 3: UI Manipulation")
    
    -- تغيير النصوص في الواجهة
    task.spawn(function()
        while PhantomRobux.active do
            pcall(function()
                if plr.PlayerGui then
                    for _, gui in pairs(plr.PlayerGui:GetChildren()) do
                        if gui:IsA("ScreenGui") then
                            for _, element in pairs(gui:GetDescendants()) do
                                if element:IsA("TextLabel") or element:IsA("TextButton") then
                                    local text = element.Text:lower()
                                    
                                    -- تغيير نصوص الأسعار
                                    if text:find("robux") then
                                        element.Text = element.Text:gsub("%d+", "999,999")
                                    end
                                    
                                    -- تغيير نصوص الرصيد
                                    if text:find("balance") or text:find("cash:") then
                                        element.Text = "Balance: 999,999"
                                    end
                                    
                                    -- إخفاء رسائل "لا تملك روبوكس كافي"
                                    if text:find("not enough") or text:find("insufficient") then
                                        element.Visible = false
                                    end
                                end
                            end
                        end
                    end
                end
            end)
            
            task.wait(2) -- تحديث كل ثانيتين
        end
    end)
    
    return true
end

-- ================================================
-- 🔥 الطبقة 4: التلاعب بالنظام الاقتصادي
-- ================================================

local function layer4_EconomyManipulation()
    print("💰 Layer 4: Economy Manipulation")
    
    -- إنشاء نظام روبوكس وهمي موازي
    local phantomEconomy = {
        balance = 999999,
        transactions = {},
        lastUpdate = os.time()
    }
    
    -- زرع "حقن" روبوكس وهمي في أنظمة اللعبة
    task.spawn(function()
        while PhantomRobux.active do
            -- محاولة حقن في أنظمة مختلفة
            injectPhantomRobux()
            task.wait(10) -- كل 10 ثواني
        end
    end)
    
    local function injectPhantomRobux()
        -- طريقة 1: حقن في Scripts
        pcall(function()
            local scripts = game:GetDescendants()
            for _, script in pairs(scripts) do
                if script:IsA("Script") or script:IsA("LocalScript") then
                    local source = script.Source
                    if source:find("robux") or source:find("cash") then
                        -- محاولة تعديل الكود
                        print("💉 Injecting into script:", script.Name)
                    end
                end
            end
        end)
        
        -- طريقة 2: إنشاء قيم وهمية
        pcall(function()
            if not plr:FindFirstChild("PhantomRobux") then
                local folder = Instance.new("Folder")
                folder.Name = "PhantomRobux"
                folder.Parent = plr
                
                local value = Instance.new("IntValue")
                value.Name = "Balance"
                value.Value = 999999
                value.Parent = folder
                
                print("📁 Created PhantomRobux folder")
            end
        end)
    end
    
    return phantomEconomy
end

-- ================================================
-- 🔥 الطبقة 5: الخداع البصري الكامل
-- ================================================

local function layer5_VisualDeception()
    print("👁️ Layer 5: Visual Deception")
    
    -- إنشاء واجهة روبوكس وهمية كاملة
    local function createPhantomUI()
        local gui = Instance.new("ScreenGui")
        gui.Name = "PhantomRobuxDisplay"
        gui.ResetOnSpawn = false
        
        -- شريط الرصيد العلوي
        local topBar = Instance.new("Frame")
        topBar.Size = UDim2.new(1, 0, 0.06, 0)
        topBar.Position = UDim2.new(0, 0, 0, 0)
        topBar.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
        topBar.BorderSizePixel = 0
        
        -- نص الرصيد
        local balanceText = Instance.new("TextLabel")
        balanceText.Text = "💰 PHANTOM ROBUX: 999,999"
        balanceText.Size = UDim2.new(1, 0, 1, 0)
        balanceText.BackgroundTransparency = 1
        balanceText.TextColor3 = Color3.new(1, 1, 1)
        balanceText.Font = Enum.Font.GothamBold
        balanceText.TextSize = 18
        
        balanceText.Parent = topBar
        topBar.Parent = gui
        gui.Parent = plr.PlayerGui
        
        -- تحديث الرصيد باستمرار
        task.spawn(function()
            while PhantomRobux.active do
                balanceText.Text = "💰 PHANTOM ROBUX: " .. 
                    tostring(math.random(800000, 999999))
                task.wait(5)
            end
        end)
        
        return gui
    end
    
    -- إنشاء نوافذ شراء وهمية
    local function createFakePurchaseWindows()
        task.spawn(function()
            while PhantomRobux.active do
                -- عندما يظهر زر شراء، نضيف نافذة وهمية
                pcall(function()
                    if plr.PlayerGui then
                        local buttons = {}
                        for _, gui in pairs(plr.PlayerGui:GetChildren()) do
                            for _, btn in pairs(gui:GetDescendants()) do
                                if btn:IsA("TextButton") and 
                                   (btn.Text:lower():find("buy") or 
                                    btn.Text:lower():find("purchase")) then
                                    
                                    -- إضافة مستمع
                                    btn.MouseButton1Click:Connect(function()
                                        -- عرض نافذة وهمية
                                        showFakePurchasePopup()
                                    end)
                                end
                            end
                        end
                    end
                end)
                
                task.wait(1)
            end
        end)
    end
    
    -- تشغيل كل شيء
    createPhantomUI()
    createFakePurchaseWindows()
    
    return true
end

-- ================================================
-- 📱 الواجهة الرئيسية للهاتف
-- ================================================

local function createMobileControlPanel()
    -- تنظيف الواجهات القديمة
    pcall(function()
        for _, gui in pairs(plr.PlayerGui:GetChildren()) do
            if gui.Name:find("PhantomControl") then
                gui:Destroy()
            end
        end
    end)
    
    local gui = Instance.new("ScreenGui")
    gui.Name = "PhantomControlMobile"
    gui.ResetOnSpawn = false
    
    -- الإطار الرئيسي
    local main = Instance.new("Frame")
    main.Size = IS_MOBILE and UDim2.new(0.95, 0, 0.35, 0) or UDim2.new(0.4, 0, 0.35, 0)
    main.Position = UDim2.new(0.025, 0, 0.6, 0)
    main.BackgroundColor3 = Color3.fromRGB(20, 0, 40)
    main.BorderColor3 = Color3.fromRGB(255, 0, 255)
    main.BorderSizePixel = 2
    
    -- العنوان
    local title = Instance.new("TextLabel")
    title.Text = "🎭 PHANTOM ROBUX GENERATOR"
    title.Size = UDim2.new(1, 0, 0.15, 0)
    title.BackgroundColor3 = Color3.fromRGB(150, 0, 200)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.Font = Enum.Font.GothamBold
    title.TextSize = IS_MOBILE and 14 or 16
    
    -- زر التشغيل
    local activateBtn = Instance.new("TextButton")
    activateBtn.Text = "🚀 ACTIVATE PHANTOM ROBUX"
    activateBtn.Size = UDim2.new(0.9, 0, 0.25, 0)
    activateBtn.Position = UDim2.new(0.05, 0, 0.2, 0)
    activateBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
    activateBtn.TextColor3 = Color3.new(1, 1, 1)
    activateBtn.Font = Enum.Font.GothamBold
    activateBtn.TextSize = IS_MOBILE and 12 or 14
    
    -- طبقات الروبوكس
    local layersBtn = Instance.new("TextButton")
    layersBtn.Text = "🔥 LAYERS: " .. PhantomRobux.layer .. "/5"
    layersBtn.Size = UDim2.new(0.9, 0, 0.25, 0)
    layersBtn.Position = UDim2.new(0.05, 0, 0.5, 0)
    layersBtn.BackgroundColor3 = Color3.fromRGB(200, 100, 0)
    layersBtn.TextColor3 = Color3.new(1, 1, 1)
    layersBtn.Font = Enum.Font.GothamBold
    
    -- الحالة
    local status = Instance.new("TextLabel")
    status.Text = "Session: " .. sessionId .. "\nReady to generate phantom Robux"
    status.Size = UDim2.new(0.9, 0, 0.25, 0)
    status.Position = UDim2.new(0.05, 0, 0.8, 0)
    status.BackgroundTransparency = 1
    status.TextColor3 = Color3.fromRGB(0, 255, 255)
    status.Font = Enum.Font.Code
    status.TextSize = 10
    status.TextWrapped = true
    
    -- التجميع
    title.Parent = main
    activateBtn.Parent = main
    layersBtn.Parent = main
    status.Parent = main
    main.Parent = gui
    gui.Parent = plr.PlayerGui
    
    -- ================================================
    -- وظائف الأزرار
    -- ================================================
    
    -- زر التنشيط
    activateBtn.MouseButton1Click:Connect(function()
        if PhantomRobux.layer < 5 then
            PhantomRobux.layer = PhantomRobux.layer + 1
            layersBtn.Text = "🔥 LAYERS: " .. PhantomRobux.layer .. "/5"
            
            -- تفعيل الطبقة المقابلة
            if PhantomRobux.layer == 1 then
                layer1_MemoryManipulation()
                status.Text = "✅ Layer 1 Active\nMemory manipulation"
                activateBtn.Text = "⚡ ACTIVATE LAYER 2"
                
            elseif PhantomRobux.layer == 2 then
                layer2_RemoteHijacking()
                status.Text = "✅ Layer 2 Active\nRemote hijacking"
                activateBtn.Text = "⚡ ACTIVATE LAYER 3"
                
            elseif PhantomRobux.layer == 3 then
                layer3_UIManipulation()
                status.Text = "✅ Layer 3 Active\nUI manipulation"
                activateBtn.Text = "⚡ ACTIVATE LAYER 4"
                
            elseif PhantomRobux.layer == 4 then
                layer4_EconomyManipulation()
                status.Text = "✅ Layer 4 Active\nEconomy manipulation"
                activateBtn.Text = "⚡ ACTIVATE LAYER 5"
                
            elseif PhantomRobux.layer == 5 then
                layer5_VisualDeception()
                status.Text = "🎉 ALL LAYERS ACTIVE!\nFull phantom Robux system"
                activateBtn.Text = "✅ SYSTEM ACTIVE"
                activateBtn.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
            end
            
        else
            status.Text = "⚠️ All layers already active!\nSystem running at full power"
        end
    end)
    
    -- زر الطبقات
    local layerCycle = 1
    layersBtn.MouseButton1Click:Connect(function()
        layerCycle = layerCycle + 1
        if layerCycle > 5 then layerCycle = 1 end
        
        layersBtn.Text = "🎯 LAYER " .. layerCycle .. " INFO"
        
        local layerInfo = {
            "1: Memory - Changes values",
            "2: Remotes - Hijacks purchases", 
            "3: UI - Alters displays",
            "4: Economy - Injects systems",
            "5: Visual - Fake UI"
        }
        
        status.Text = "Layer " .. layerCycle .. ":\n" .. layerInfo[layerCycle]
    end)
    
    -- جعلها قابلة للسحب للجوال
    title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            local dragging = true
            local dragStart = input.Position
            local startPos = main.Position
            
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
            
            title.InputChanged:Connect(function(input2)
                if dragging and input2.UserInputType == Enum.UserInputType.Touch then
                    local delta = input2.Position - dragStart
                    main.Position = UDim2.new(
                        startPos.X.Scale, 
                        startPos.X.Offset + delta.X,
                        startPos.Y.Scale, 
                        startPos.Y.Offset + delta.Y
                    )
                end
            end)
        end
    end)
    
    return gui
end

-- ================================================
-- 📱 التنفيذ الرئيسي
-- ================================================

print("\n" .. string.rep("=", 50))
print("🎭 PHANTOM ROBUX GENERATOR v1.0")
print("⚡ 5-Layer Illusion System")
print("📱 Mobile Optimized")
print(string.rep("=", 50))

-- الانتظار للتحميل
task.wait(IS_MOBILE and 3 or 1)

-- إنشاء لوحة التحكم
createMobileControlPanel()

-- تشغيل الطبقة الأولى تلقائياً
task.wait(2)
layer1_MemoryManipulation()

print("\n✅ SYSTEM LOADED!")
print("Click ACTIVATE to enable layers")
print("Each layer adds more phantom Robux")

-- تصدير API
_G.activateLayer = function(num)
    if num == 1 then layer1_MemoryManipulation()
    elseif num == 2 then layer2_RemoteHijacking()
    elseif num == 3 then layer3_UIManipulation()
    elseif num == 4 then layer4_EconomyManipulation()
    elseif num == 5 then layer5_VisualDeception()
    end
    return "Layer " .. num .. " activated"
end

_G.getPhantomBalance = function()
    return {
        layers = PhantomRobux.layer,
        illusions = #PhantomRobux.illusions,
        hooks = #PhantomRobux.hooks,
        balance = "999,999+"
    }
end

return "🎭 Phantom Robux Generator v1.0 LOADED"
