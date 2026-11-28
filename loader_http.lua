-- loader_http.lua — estilo GitHub, busca o payload cifrado
local URL = "https://raw.githubusercontent.com/BryanLith-cmd/mm2-hub/main/payload.txt?v=2"
local KEY1 = "olliE-bench-2019"
local KEY2 = "killywilly-mm2-6767"

local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local lookup = {}
for index = 1, string.len(alphabet) do
    lookup[string.sub(alphabet, index, index)] = index - 1
end

local function b64decode(data)
    data = string.gsub(data, "[^%w%+%/=]", "")
    local output = {}
    local buffer, bits = 0, 0
    for index = 1, string.len(data) do
        local char = string.sub(data, index, index)
        if char == "=" then
            break
        end
        local value = lookup[char]
        if value then
            buffer = buffer * 64 + value
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                output[#output + 1] = string.char(math.floor(buffer / (2 ^ bits)) % 256)
                buffer = buffer % (2 ^ bits)
            end
        end
    end
    return table.concat(output)
end

local function xorDecode(data, key)
    local output = {}
    for index = 1, string.len(data) do
        output[index] = string.char(
            string.byte(data, index) ~ string.byte(key, ((index - 1) % string.len(key)) + 1)
        )
    end
    return table.concat(output)
end

local function decode(encrypted)
    local layer1 = xorDecode(b64decode(encrypted), KEY2)
    return xorDecode(b64decode(layer1), KEY1)
end

local genvBoot = (type(getgenv) == "function") and getgenv() or _G
local bootDelay = (type(task) == "table" and type(task.wait) == "function") and task.wait or wait
local bootSpawn = (type(task) == "table" and type(task.spawn) == "function") and task.spawn or function(fn)
    return coroutine.wrap(fn)()
end

local bootParent = nil
pcall(function()
    bootParent = game:GetService("CoreGui")
end)
if not bootParent then
    pcall(function()
        bootParent = game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    end)
end

local bootScreen = Instance.new("ScreenGui")
bootScreen.Name = "MM2_Loading"
bootScreen.ResetOnSpawn = false
bootScreen.IgnoreGuiInset = true
bootScreen.DisplayOrder = 2147483647
if bootParent then
    pcall(function()
        bootScreen.Parent = bootParent
    end)
end

local bootDim = Instance.new("Frame")
bootDim.Size = UDim2.fromScale(1, 1)
bootDim.BackgroundColor3 = Color3.fromRGB(5, 5, 9)
bootDim.BackgroundTransparency = 0.25
bootDim.BorderSizePixel = 0
bootDim.Parent = bootScreen

local bootCard = Instance.new("Frame")
bootCard.AnchorPoint = Vector2.new(0.5, 0.5)
bootCard.Position = UDim2.fromScale(0.5, 0.5)
bootCard.Size = UDim2.fromOffset(380, 216)
bootCard.BackgroundColor3 = Color3.fromRGB(16, 16, 22)
bootCard.BackgroundTransparency = 0.05
bootCard.BorderSizePixel = 1
bootCard.BorderColor3 = Color3.fromRGB(95, 95, 115)
bootCard.Parent = bootDim

local bootCorner = Instance.new("UICorner")
bootCorner.CornerRadius = UDim.new(0, 10)
bootCorner.Parent = bootCard

local bootAccent = Instance.new("Frame")
bootAccent.Size = UDim2.new(1, 0, 0, 3)
bootAccent.BackgroundColor3 = Color3.fromRGB(90, 170, 255)
bootAccent.BorderSizePixel = 0
bootAccent.Parent = bootCard

local bootTitle = Instance.new("TextLabel")
bootTitle.Position = UDim2.fromOffset(18, 18)
bootTitle.Size = UDim2.new(1, -36, 0, 30)
bootTitle.BackgroundTransparency = 1
bootTitle.Text = "MM2 HUB"
bootTitle.TextColor3 = Color3.fromRGB(245, 245, 250)
bootTitle.Font = Enum.Font.SourceSansBold
bootTitle.TextSize = 22
bootTitle.TextXAlignment = Enum.TextXAlignment.Left
bootTitle.Parent = bootCard

local bootSub = Instance.new("TextLabel")
bootSub.Position = UDim2.fromOffset(18, 48)
bootSub.Size = UDim2.new(1, -36, 0, 18)
bootSub.BackgroundTransparency = 1
bootSub.Text = "olliE // bench class 2019"
bootSub.TextColor3 = Color3.fromRGB(140, 145, 165)
bootSub.Font = Enum.Font.SourceSans
bootSub.TextSize = 12
bootSub.TextXAlignment = Enum.TextXAlignment.Left
bootSub.Parent = bootCard

local bootStatus = Instance.new("TextLabel")
bootStatus.Position = UDim2.fromOffset(18, 92)
bootStatus.Size = UDim2.new(1, -36, 0, 42)
bootStatus.BackgroundTransparency = 1
bootStatus.Text = "Iniciando..."
bootStatus.TextColor3 = Color3.fromRGB(215, 220, 235)
bootStatus.Font = Enum.Font.SourceSans
bootStatus.TextSize = 14
bootStatus.TextXAlignment = Enum.TextXAlignment.Left
bootStatus.TextWrapped = true
bootStatus.Parent = bootCard

local bootTrack = Instance.new("Frame")
bootTrack.Position = UDim2.fromOffset(18, 150)
bootTrack.Size = UDim2.new(1, -36, 0, 10)
bootTrack.BackgroundColor3 = Color3.fromRGB(35, 35, 45)
bootTrack.BorderSizePixel = 0
bootTrack.Parent = bootCard

local bootTrackCorner = Instance.new("UICorner")
bootTrackCorner.CornerRadius = UDim.new(1, 0)
bootTrackCorner.Parent = bootTrack

local bootFill = Instance.new("Frame")
bootFill.Size = UDim2.new(0, 0, 1, 0)
bootFill.BackgroundColor3 = Color3.fromRGB(90, 170, 255)
bootFill.BorderSizePixel = 0
bootFill.Parent = bootTrack

local bootFillCorner = Instance.new("UICorner")
bootFillCorner.CornerRadius = UDim.new(1, 0)
bootFillCorner.Parent = bootFill

local bootPercent = Instance.new("TextLabel")
bootPercent.Position = UDim2.fromOffset(18, 168)
bootPercent.Size = UDim2.new(1, -36, 0, 20)
bootPercent.BackgroundTransparency = 1
bootPercent.Text = "0%"
bootPercent.TextColor3 = Color3.fromRGB(150, 155, 175)
bootPercent.Font = Enum.Font.SourceSansBold
bootPercent.TextSize = 12
bootPercent.TextXAlignment = Enum.TextXAlignment.Right
bootPercent.Parent = bootCard

local bootFinished = false

local function setStatus(text, percent)
    pcall(function()
        bootStatus.Text = text
        if percent then
            local value = math.clamp(percent, 0, 1)
            bootFill.Size = UDim2.new(value, 0, 1, 0)
            bootPercent.Text = math.floor(value * 100) .. "%"
        end
    end)
end

local function closeBoot(message)
    if bootFinished then
        return
    end
    bootFinished = true
    setStatus(message or "Pronto", 1)
    bootSpawn(function()
        bootDelay(0.5)
        pcall(function()
            bootScreen:Destroy()
        end)
    end)
end

local function failBoot(message)
    if bootFinished then
        return
    end
    bootFinished = true
    local detail = tostring(message)
    pcall(function()
        bootStatus.Text = "FALHA: " .. detail
        bootStatus.TextColor3 = Color3.fromRGB(255, 90, 90)
        bootFill.BackgroundColor3 = Color3.fromRGB(255, 90, 90)
        bootFill.Size = UDim2.new(1, 0, 1, 0)
        bootPercent.Text = "ERRO"
    end)
    genvBoot.__MM2BootFailed = detail
    bootSpawn(function()
        bootDelay(7)
        pcall(function()
            bootScreen:Destroy()
        end)
    end)
end

genvBoot.__MM2LoadingDone = closeBoot
genvBoot.__MM2LoadingFail = failBoot
genvBoot.__MM2BootStatus = setStatus
genvBoot.__MM2BootStarted = tick()

local function httpGet(url)
    if type(game.HttpGet) == "function" then
        return game:HttpGet(url)
    end
    if type(request) == "function" then
        return request({ Url = url, Method = "GET" }).Body
    end
    if type(syn) == "table" and type(syn.request) == "function" then
        return syn.request({ Url = url, Method = "GET" }).Body
    end
    error("no HTTP client available")
end
setStatus("Conectando ao repositorio...", 0.12)
local httpOk, encrypted = pcall(httpGet, URL)
if not httpOk then
    failBoot(encrypted)
    error(encrypted)
end
setStatus("Baixando payload cifrado...", 0.32)
local decodeOk, source = pcall(function()
    setStatus("Descriptografando camada 2...", 0.52)
    local layer1 = xorDecode(b64decode(encrypted), KEY2)
    setStatus("Descriptografando camada 1...", 0.70)
    return xorDecode(b64decode(layer1), KEY1)
end)
if not decodeOk then
    failBoot(source)
    error(source)
end
setStatus("Compilando...", 0.85)
local chunk = loadstring(source)
if not chunk then
    failBoot("decode falhou")
    error("MM2 Hub: decode falhou")
end
setStatus("Injetando hub...", 0.96)
local bootOk, bootErr = pcall(chunk)
if not bootOk then
    failBoot(bootErr)
    error(bootErr)
end
closeBoot("Hub pronto")
