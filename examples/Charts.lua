local Library = require(script.Parent.Library)
local Window = Library:CreateWindow({
    Title = "Basalt",
    Subtitle = "Client monitor",
    Footer = "BASALT   /   0.3.0",
    Size = UDim2.fromOffset(824, 548),
    Center = true,
    ShowCustomCursor = false,
    Pattern = "None",
    Animations = { TabSwitch = true, Dropdown = true, Groupbox = true, ToggleWindow = true, ColorPicker = true },
})
local panel = Window:AddTab("Dashboard")
-- A self-contained camera study. No Workspace objects or external meshes.
local function buildCamera()
    local model = Instance.new("Model")
    model.Name = "Rangefinder"
    local function part(name, size, transform, gray, round)
        local p = Instance.new("Part")
        p.Name = name
        p.Anchored = true
        p.CanCollide = false
        p.Material = Enum.Material.SmoothPlastic
        p.Color = Color3.fromRGB(gray, gray, gray)
        p.Shape = if round then Enum.PartType.Cylinder else Enum.PartType.Block
        p.Size = size
        p.CFrame = transform
        p.Parent = model
    end
    local function lens(name, diameter, depth, z, gray)
        part(
            name,
            Vector3.new(depth, diameter, diameter),
            CFrame.new(0.28, 0, z) * CFrame.Angles(0, math.pi / 2, 0),
            gray,
            true
        )
    end
    local function dial(x, y, width, height, gray)
        part(
            "Dial",
            Vector3.new(height, width, width),
            CFrame.new(x, y, 0) * CFrame.Angles(0, 0, math.pi / 2),
            gray,
            true
        )
    end
    part("Body", Vector3.new(4.8, 2.45, 1.35), CFrame.new(), 49)
    part("Top", Vector3.new(4.84, 0.58, 1.39), CFrame.new(0, 1.04, 0), 204)
    part("Base", Vector3.new(4.84, 0.22, 1.39), CFrame.new(0, -1.2, 0), 166)
    part("Finder", Vector3.new(0.92, 0.41, 1.48), CFrame.new(1.63, 1.04, 0), 24)
    part("Glass", Vector3.new(0.68, 0.28, 1.5), CFrame.new(1.63, 1.04, 0), 72)
    part("Grip", Vector3.new(0.78, 1.84, 0.35), CFrame.new(-1.91, -0.17, 0.73), 28)
    for i = 1, 6 do
        part("Rib", Vector3.new(0.045, 1.72, 0.05), CFrame.new(-2.31 + i * 0.114, -0.16, 0.92), 61)
    end
    dial(-1.72, 1.43, 0.86, 0.2, 42)
    dial(-1.72, 1.57, 0.48, 0.12, 205)
    dial(-0.66, 1.43, 0.67, 0.2, 114)
    dial(1.73, 1.42, 0.85, 0.18, 170)
    lens("Mount", 2.17, 0.16, 0.75, 188)
    lens("Barrel", 1.99, 0.75, 1.19, 32)
    lens("Index", 2.01, 0.055, 1.21, 195)
    lens("Rim", 2.04, 0.12, 1.58, 118)
    lens("Bezel", 1.91, 0.09, 1.68, 29)
    lens("Ring", 1.49, 0.055, 1.75, 78)
    lens("Optic", 1.32, 0.055, 1.8, 19)
    lens("Iris", 0.83, 0.04, 1.84, 52)
    lens("Aperture", 0.56, 0.035, 1.87, 14)
    part(
        "Reflection",
        Vector3.new(0.025, 0.18, 0.18),
        CFrame.new(0.56, 0.28, 1.89) * CFrame.Angles(0, math.pi / 2, 0),
        182,
        true
    )
    return model
end

local studioTab = Window:AddTab("3D viewer")
local stage = studioTab:AddLeftGroupbox("Rangefinder")
local viewer = stage:AddViewport("CameraStudy", {
    Object = buildCamera(),
    Clone = false,
    Interactive = true,
    AutoRotate = true,
    RotationSpeed = 12,
    Grid = true,
    Height = 244,
    Ambient = Color3.fromRGB(150, 150, 150),
    LightColor = Color3.fromRGB(240, 240, 240),
    LightDirection = Vector3.new(-1, -1, -0.7),
})
stage:AddLabel({ Text = "Drag to orbit. Scroll or pinch to zoom.", DoesWrap = true })
local controls = studioTab:AddRightGroupbox("Camera controls")
controls:AddToggle("Spin", {
    Text = "Auto rotate",
    Default = true,
    Callback = function(on)
        viewer:SetAutoRotate(on)
    end,
})
controls:AddSlider("SpinSpeed", {
    Text = "Rotation speed",
    Min = 1,
    Max = 60,
    Default = 12,
    Rounding = 0,
    Suffix = " deg/s",
    Callback = function(speed)
        viewer:SetAutoRotate(viewer.AutoRotate, speed)
    end,
})
controls:AddSlider("AmbientLevel", {
    Text = "Ambient light",
    Min = 0,
    Max = 255,
    Default = 150,
    Rounding = 0,
    Callback = function(level)
        viewer:SetLighting(Color3.fromRGB(level, level, level))
    end,
})
controls:AddButton({
    Text = "Fit model",
    Func = function()
        viewer:Focus()
    end,
})
controls:AddToggle("ShowCamera", {
    Text = "Show model",
    Default = true,
    Callback = function(show)
        viewer:SetObject(if show then buildCamera() else nil, false)
    end,
})
controls:AddToggle("MotionEnabled", {
    Text = "Interface animations",
    Default = true,
    Callback = function(enabled)
        local options = table.clone(Library.Animations)
        options.Enabled = enabled
        Window:SetAnimations(options)
    end,
})

local inputs = Window:AddTab("Controls")
local alerts = Window:AddTab("Alerts")
local view = Window:AddTab("Appearance")
local rate = panel:AddLeftGroupbox("Frame rate")
local frame = panel:AddRightGroupbox("Frame time")
local fps = rate:AddChart("Rate", { Unit = "FPS", StartLabel = "−8 s", EndLabel = "now", Capacity = 33 })
local ms = frame:AddChart(
    "Frame",
    { Mode = "Bars", Unit = "ms", Decimals = 1, StartLabel = "−8 s", EndLabel = "peak", Capacity = 32 }
)
local elapsed, frames, peak = 0, 0, 0
Library:GiveSignal(game:GetService("RunService").RenderStepped:Connect(function(dt)
    if not Library.Toggled or Library.ActiveTab ~= panel then
        elapsed, frames, peak = 0, 0, 0
        return
    end
    elapsed += dt
    frames += 1
    peak = math.max(peak, dt)
    if elapsed >= 0.25 then
        fps:Push(frames / elapsed)
        ms:Push(peak * 1000)
        elapsed, frames, peak = 0, 0, 0
    end
end))
local left = panel:AddLeftGroupbox("Monitor")
local right = panel:AddRightGroupbox("Readout")
left:AddToggle("Live", {
    Text = "Show metrics",
    Default = false,
    Callback = function(value)
        Library:SetWatermarkVisibility(value)
    end,
})
left:AddCheckbox("Trace", { Text = "Mark samples", Default = true })
left:AddSlider("Level", { Text = "Intensity", Min = 0, Max = 100, Default = 64, Rounding = 0, Suffix = "%" })
right:AddDropdown("Channel", { Text = "Channel", Values = { "Main", "Auxiliary", "Return" }, Default = 1 })
right:AddInput("Name", { Text = "Identifier", Default = "Station 01", Finished = true })
right:AddButton({
    Text = "Apply",
    Func = function()
        Library:Notify({ Kind = "Success", Title = "Applied", Description = Library.Options.Name.Value, Time = 3 })
    end,
})
local keys = inputs:AddLeftGroupbox("Shortcuts")
keys:AddLabel("Toggle window"):AddKeyPicker("Shortcut", { Default = "RightShift", NoUI = true })
Library.ToggleKeybind = Library.Options.Shortcut
keys:AddDivider("Sample")
keys:AddLabel("Color"):AddColorPicker("Sample", { Default = Library.Scheme.AccentColor })
local selection = inputs:AddRightGroupbox("Selection")
selection:AddDropdown(
    "Layers",
    { Text = "Layers", Values = { "Grid", "Dots", "Lines" }, Multi = true, Default = { "Grid" } }
)
selection:AddToggle("Locked", { Text = "Locked", Disabled = true })
local notes = alerts:AddLeftGroupbox("Notifications")
for _, kind in { "Info", "Success", "Warning", "Error" } do
    notes:AddButton({
        Text = kind,
        Func = function()
            Library:Notify({ Kind = kind, Title = kind, Description = "Panel test", Time = 4, Closable = true })
        end,
    })
end
alerts:AddRightGroupbox("Confirmation"):AddButton({
    Text = "Open dialog",
    Func = function()
        Window:AddDialog("Demo", {
            Title = "Review",
            Description = "Check the panel readout.",
            FooterButtons = { Close = { Title = "Close", Variant = "Primary" } },
        })
    end,
})
local layout = view:AddLeftGroupbox("Scale")
layout:AddSlider("Scale", {
    Text = "DPI",
    Min = 75,
    Max = 125,
    Default = 100,
    Rounding = 0,
    Suffix = "%",
    Callback = function(value)
        Library:SetDPIScale(value)
    end,
})
layout:AddSlider("Corners", {
    Text = "Corners",
    Min = 0,
    Max = 8,
    Default = 3,
    Rounding = 0,
    Callback = function(value)
        Window:SetCornerRadius(value)
    end,
})
view:AddRightGroupbox("Session"):AddButton({
    Text = "Unload",
    Func = function()
        Library:Unload()
    end,
})
print("BasaltLab: ready")
