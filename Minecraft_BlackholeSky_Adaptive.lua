-- MINECRAFT PACK + EDGE OF OBLIVION BLACKHOLE SKY ONLY
-- Minecraft textures, UI, and sound effects. Oblivion: six Blackhole sky faces ONLY.
-- No Oblivion textures or Oblivion sound effects. Adaptive batch: 8 objects per 0.10s.

local env = (getgenv and getgenv()) or _G
local KEY = "__MINECRAFT_BLACKHOLE_SKY_ADAPTIVE_V1"
if env[KEY] and env[KEY].cleanup then pcall(env[KEY].cleanup) end
local state = { running = true, connections = {}, queue = {}, queued = setmetatable({}, {__mode = "k"}), cache = {} }
env[KEY] = state

local function asset(url)
    if state.cache[url] then return state.cache[url] end

    local result = url
    pcall(function()
        if writefile and isfile and getcustomasset then
            local hash = 2166136261
            for i = 1, #url do
                hash = (hash * 33 + string.byte(url, i)) % 2147483647
            end

            local extension = string.match(url, "%.([%w]+)[%?#]?.*$") or "asset"
            local fileName = "mc_minecraft_" .. tostring(hash) .. "." .. extension

            if not isfile(fileName) then
                local data = game:HttpGet(url)
                if data and #data > 80 then
                    writefile(fileName, data)
                end
            end

            if isfile(fileName) then
                local custom = getcustomasset(fileName)
                if custom and custom ~= "" then
                    result = custom
                end
            end
        end
    end)

    state.cache[url] = result
    return result
end

-- Minecraft rules populate IdMap. Oblivion contributes ONLY the six-face sky.
local IdMap = {}
local function addRule(ids, url)
    for _, id in ipairs(ids) do
        IdMap[tostring(id)] = url
    end
end

local Lighting = game:GetService("Lighting")
local BlackholeSky = {
    SkyboxBk = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Bk_b1e7a8ddf0.png",
    SkyboxDn = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Dn_cc5b8317a9.png",
    SkyboxFt = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Ft_a20a26292d.png",
    SkyboxLf = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Lf_7d7d1faec6.png",
    SkyboxRt = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Rt_b03db23a2a.png",
    SkyboxUp = "https://66mods-assets.pages.dev/repos/66buncer/Determination-v01/assets/skyboxes/single_blackhole_Up_2f20f559fa.png",
}

local function applyBlackholeSky(sky)
    if not state.running or not sky or not sky:IsA("Sky") then return end
    for property, url in pairs(BlackholeSky) do
        local replacement = asset(url)
        pcall(function()
            sky[property] = replacement
        end)
    end
end

local function ensureBlackholeSky()
    if not state.running then return end

    local foundSky = false
    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Sky") then
            foundSky = true
            applyBlackholeSky(child)
        end
    end

    if not foundSky then
        local sky = Instance.new("Sky")
        sky.Name = "Minecraft_EdgeOfOblivion_BlackholeSky"
        sky.Parent = Lighting
        applyBlackholeSky(sky)
    end
end

-- MINECRAFT PACK: the full Rules list supplied in chat (map texture, sounds, and UI).
-- MINECRAFT PACK: the full Rules list supplied in chat (map, sounds, and UI).
addRule({7658055825}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_3_blue_hollow.png")
addRule({17138490999}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/levelup.ogg")
addRule({103035811146294}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/click.ogg")
addRule({16810041280}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/villager/yes1.ogg")
addRule({16810321565}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/villager/no1.ogg")
addRule({16770456156, 16492958314}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/enderdragon/wings1.ogg")
addRule({16537337310, 16537449730}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/orb.ogg")
addRule({17826470563}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/note/pling.ogg")
addRule({15109829804}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/headshot_silverfish_kill.ogg")
addRule({18221725850, 18239670056, 18221726246}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/records/chirp.ogg")
addRule({18239670367}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/zombie/say1.ogg")
addRule({17026600996}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/anvil_land.ogg")
addRule({16530229616}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/kill1_zombie_hurt.ogg")
addRule({16530229541}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/kill2_ghast_death.ogg")
addRule({16530229695}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/kill3_wither_death.ogg")
addRule({99115398611290}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/note/pling.ogg")
addRule({8483887957}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/chicken/say1.ogg")
addRule({6384899588}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/music/menu/menu1.ogg")
addRule({70643163489676}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/anvil_land.ogg")
addRule({91547731028928}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/demote_anvil_break.ogg")
addRule({138975587469438}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/levelup.ogg")
addRule({17697682466, 17733314783}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/music/menu/menu2.ogg")
addRule({177266782}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/wood_click.ogg")
addRule({18525513345}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/note/bd.ogg")
addRule({13110130082}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/successful_hit.ogg")
addRule({17467242617}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/enderdragon/growl1.ogg")
addRule({14812965418}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/molotov_idle_fire.ogg")
addRule({14812827622}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/molotov_ignite.ogg")
addRule({13455969017}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/rpg_explosion.ogg")
addRule({16812389263}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/molotov_extinguish_fizz.ogg")
addRule({114274252176516}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/portal_ambience.ogg")
addRule({17259538274}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/note/pling.ogg")
addRule({17769583566}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/pop.ogg")
addRule({18221897857}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/wither/spawn.ogg")
addRule({106551800007995}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/random/bow.ogg")
addRule({114467311328776}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/mob/endermen/idle1.ogg")
addRule({13160401062}, "https://66mods-assets.pages.dev/repos/InventivetalentDev/minecraft-assets/assets/minecraft/sounds/entity/player/attack/strong1.ogg")
addRule({85163949920258}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/jumppad_place_slime.ogg")
addRule({17835965985}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/jumppad_bounce_slime.ogg")
addRule({82715240396507}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/crossbow_shoot1.ogg")
addRule({112269321366473}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/crossbow_loading_start.ogg")
addRule({76155503538875}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/crossbow_loading_end.ogg")
addRule({13270206222, 13270206087}, "https://66mods-assets.pages.dev/repos/66buncer/Rivals-Pack-Assets/sniper_candidate_enderdragon_hit.ogg")
addRule({13220167337}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_1_grey.png")
addRule({13188242420}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_2_red.png")
addRule({13220167472}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_3_blue.png")
addRule({13188153054}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_4_green.png")
addRule({13188242287}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/item_slot_5_gold.png")
addRule({17803962335}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/welcome.png")
addRule({81461991645938}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/lvl_eye_new.png")
addRule({99135525400251}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/ender_eye.png")
addRule({133793956251748}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/arch.png")
addRule({116941545385923}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/nem.png")
addRule({8276600102}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/heart_hp.png")
addRule({126928245743331}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/killfeed_headshot_skull.png")
addRule({17838290166, 17619444538, 108220438104376}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_x.png")
addRule({17838317115}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_plus.png")
addRule({17562685319}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_back_arrow.png")
addRule({113844621753627}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_next_arrow.png")
addRule({17229230506}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_lock.png")
addRule({18175187129, 17495953455}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_key.png")
addRule({14641612286, 17619445191}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_gear_settings.png")
addRule({17175095665}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/icon_trophy.png")
addRule({16802957270}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/bone.png")
addRule({133917828562858, 121503061771505}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/egg.png")
addRule({108088064658436}, "https://raw.githubusercontent.com/66buncer/Rivals-Pack-Assets/main/arenamine.png")

local function extractId(value)
    if type(value) ~= "string" then return nil end
    return string.match(value, "%d+")
end

local function replaceProperty(obj, property, map)
    local ok, value = pcall(function() return obj[property] end)
    if not ok or type(value) ~= "string" then return end
    local id = extractId(value)
    local url = id and map[id]
    if url then
        local replacement = asset(url)
        pcall(function() obj[property] = replacement end)
    end
end

local function apply(obj)
    if not state.running or not obj or not obj.Parent then return end

    if obj:IsA("Sky") then
        applyBlackholeSky(obj)
    elseif obj:IsA("Sound") then
        replaceProperty(obj, "SoundId", IdMap)
    elseif obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
        replaceProperty(obj, "Image", IdMap)
    elseif obj:IsA("Decal") or obj:IsA("Texture") then
        replaceProperty(obj, "Texture", IdMap)
    elseif obj:IsA("MeshPart") then
        replaceProperty(obj, "TextureID", IdMap)
    elseif obj:IsA("SurfaceAppearance") then
        replaceProperty(obj, "ColorMap", IdMap)
        replaceProperty(obj, "NormalMap", IdMap)
        replaceProperty(obj, "RoughnessMap", IdMap)
        replaceProperty(obj, "MetalnessMap", IdMap)
    end
end

local function enqueue(obj)
    if not state.running or not obj or state.queued[obj] then return end
    state.queued[obj] = true
    table.insert(state.queue, obj)
end

function state.cleanup()
    if not state.running then return end
    state.running = false
    for _, connection in ipairs(state.connections) do pcall(function() connection:Disconnect() end) end
    table.clear(state.connections)
    table.clear(state.queue)
end

-- Keep the sky fixed when the game adds/replaces Lighting sky objects.
table.insert(state.connections, Lighting.DescendantAdded:Connect(function(obj)
    if obj:IsA("Sky") then
        task.defer(function()
            if state.running and obj.Parent then
                applyBlackholeSky(obj)
            end
        end)
    end
end))

-- Connect before scanning so objects added during the scan are not missed.
table.insert(state.connections, game.DescendantAdded:Connect(function(obj)
    if obj:IsA("Sky") and obj:IsDescendantOf(Lighting) then
        applyBlackholeSky(obj)
    else
        enqueue(obj)
    end
end))

-- Force all six faces immediately; create a Sky if Lighting has none.
ensureBlackholeSky()

-- Queue current descendants once; replacements are processed in small batches.
task.wait(1.5)
for _, obj in ipairs(game:GetDescendants()) do
    enqueue(obj)
end

task.spawn(function()
    local index = 1
    while state.running do
        local processed = 0
        while processed < 8 and index <= #state.queue do
            local obj = state.queue[index]
            state.queue[index] = false
            index += 1
            state.queued[obj] = nil
            if obj then
                pcall(apply, obj)
            end
            processed += 1
        end

        if index > #state.queue then
            table.clear(state.queue)
            index = 1
        end
        task.wait(0.10)
    end
end)

-- Lightweight sky-only refresh; no repeated full-game scans.
task.spawn(function()
    while state.running do
        task.wait(5)
        if state.running then
            ensureBlackholeSky()
        end
    end
end)
