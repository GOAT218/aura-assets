-- Cracked by Goat hub

getgenv().DISABLE_THREAT_IDENTITY = true
if type(LPH_CRASH) ~= "function" then
	LPH_CRASH = function() end
end

local AURA_RAW = "https://raw.githubusercontent.com/GOAT218/aura-assets/main"

local function auraFetch(path)
	return game:HttpGet(("%s%s?cb=%s"):format(AURA_RAW, path, os.time()))
end

local t1 = {
	Players = game:GetService("Players"),
	CoreGui = game:GetService("CoreGui"),
	HttpService = game:GetService("HttpService")
}

local function v2(p1)
	warn("[Aura]", p1)
end

local key = getgenv().key or "local"
local t2 = {}
local t3 = {}

t2[535] = tostring(function()
end)
t3[536] = tostring(coroutine.create(function()
end))

local function v17(p2)
	local t6 = {}
	local obj = setmetatable({}, t6)

	t6.__index = function(p3, p4)
		local v20 = p2(p4)

		obj[p4] = v20

		return v20
	end

	return obj
end
local function v21(p5, p6)
	return function(p7, p8)
		local n1 = 0
		local n2 = 1

		while p7 ~= 0 do
			if p8 == 0 then
				break
			end

			local v24 = p7 % p6
			local v25 = p8 % p6

			n1 += p5[v24][v25] * n2
			p7 = (p7 - v24) / p6
			p8 = (p8 - v25) / p6
			n2 *= p6
		end

		return n1 + (p7 + p8) * n2
	end
end
local function v26(p9)
	local v27 = v21(p9, 2)

	return v21(v17(function(p10)
		return v17(function(p11)
			return v27(p10, p11)
		end)
	end), 2 ^ (p9.n or 1))
end

local v28 = v26({
	[0] = {
		1,
		[0] = 0
	},
	{
		0,
		[0] = 1
	},
	n = 4
})

local function v29(p12, p13, p14, ...)
	if p13 then
		local v30 = v28(p12 % 4294967296, p13 % 4294967296)

		if p14 then
			v30 = v29(v30, p14, ...)
		end

		return v30
	end

	if p12 then
		return p12 % 4294967296
	end

	return 0
end
local function v31(p15, p16, p17, ...)
	if not p16 then
		if p15 then
			return p15 % 4294967296
		end

		return 4294967295
	end

	local v32 = p15 % 4294967296
	local v33 = p16 % 4294967296
	local v34 = (v32 + v33 - v28(v32, v33)) / 2

	if p17 then
		v34 = bit32_band(v34, p17, ...)
	end

	return v34
end
local function v35(p18)
	return (-1 - p18) % 4294967296
end
local function v36(p19, p20)
	if p20 < 0 then
		return lshift(p19, -p20)
	end

	return math.floor(p19 % 4294967296 / 2 ^ p20)
end
local function v37(p21, p22)
	if not (p22 > 31) then
		if not (p22 < -31) then
			return v36(p21 % 4294967296, p22)
		end
	end

	return 0
end
local function v38(p23, p24)
	if p24 < 0 then
		return v37(p23, -p24)
	end

	return p23 * 2 ^ p24 % 4294967296
end
local function v39(p25, p26)
	local v40 = p25 % 4294967296
	local v41 = p26 % 32
	local v42 = v31(v40, 2 ^ v41 - 1)

	return v37(v40, v41) + v38(v42, 32 - v41)
end

local t7 = {
	1116352408,
	1899447441,
	3049323471,
	3921009573,
	961987163,
	1508970993,
	2453635748,
	2870763221,
	3624381080,
	310598401,
	607225278,
	1426881987,
	1925078388,
	2162078206,
	2614888103,
	3248222580,
	3835390401,
	4022224774,
	264347078,
	604807628,
	770255983,
	1249150122,
	1555081692,
	1996064986,
	2554220882,
	2821834349,
	2952996808,
	3210313671,
	3336571891,
	3584528711,
	113926993,
	338241895,
	666307205,
	773529912,
	1294757372,
	1396182291,
	1695183700,
	1986661051,
	2177026350,
	2456956037,
	2730485921,
	2820302411,
	3259730800,
	3345764771,
	3516065817,
	3600352804,
	4094571909,
	275423344,
	430227734,
	506948616,
	659060556,
	883997877,
	958139571,
	1322822218,
	1537002063,
	1747873779,
	1955562222,
	2024104815,
	2227730452,
	2361852424,
	2428436474,
	2756734187,
	3204031479,
	3329325298
}

local function v44(p27)
	return (string.gsub(p27, ".", function(p28)
		return string.format("%02x", string.byte(p28))
	end))
end
local function v45(p29, p30)
	local s1 = ""

	for i = 1, p30 do
		local v48 = p29 % 256

		s1 = string.char(v48) .. s1
		p29 = (p29 - v48) / 256
	end

	return s1
end
local function v49(p31, p32)
	local n3 = 0

	for i = p32, p32 + 3 do
		n3 = n3 * 256 + string.byte(p31, i)
	end

	return n3
end
local function v52(p33, p34)
	local v53 = 64 - (p34 + 9) % 64
	local v54 = v45(8 * p34, 8)
	local v55 = p33 .. "\128" .. string.rep("\0", v53) .. v54

	assert(#v55 % 64 == 0)

	return v55
end
local function v56(p35)
	p35[1] = 1779033703
	p35[2] = 3144134277
	p35[3] = 1013904242
	p35[4] = 2773480762
	p35[5] = 1359893119
	p35[6] = 2600822924
	p35[7] = 528734635
	p35[8] = 1541459225

	return p35
end
local function v57(p36, p37, p38)
	local t8 = {}

	for i = 1, 16 do
		t8[i] = v49(p36, p37 + (i - 1) * 4)
	end

	for i = 17, 64 do
		local v61 = t8[i - 15]
		local v62 = v29(v39(v61, 7), v39(v61, 18), v37(v61, 3))
		local v63 = t8[i - 2]

		t8[i] = t8[i - 16] + v62 + t8[i - 7] + v29(v39(v63, 17), v39(v63, 19), v37(v63, 10))
	end

	local v64 = p38[1]
	local v65 = p38[2]
	local v66 = p38[3]
	local v67 = p38[4]
	local v68 = p38[5]
	local v69 = p38[6]
	local v70 = p38[7]
	local v71 = p38[8]

	for i = 1, 64 do
		local v73 = v29
		local v74 = v29(v39(v64, 2), v39(v64, 13), v39(v64, 22)) + v73(v31(v64, v65), v31(v64, v66), v31(v65, v66))
		local v75 = v29
		local v76 = v31
		local v77 = v71 + v29(v39(v68, 6), v39(v68, 11), v39(v68, 25)) + v75(v31(v68, v69), v76(v35(v68), v70)) + t7[i] + t8[i]

		v71 = v70
		v70 = v69
		v69 = v68
		v68 = v67 + v77
		v67 = v66
		v66 = v65
		v65 = v64
		v64 = v77 + v74
	end

	p38[1] = v31(p38[1] + v64)
	p38[2] = v31(p38[2] + v65)
	p38[3] = v31(p38[3] + v66)
	p38[4] = v31(p38[4] + v67)
	p38[5] = v31(p38[5] + v68)
	p38[6] = v31(p38[6] + v69)
	p38[7] = v31(p38[7] + v70)
	p38[8] = v31(p38[8] + v71)
end
local function v78(p39)
	local v79 = v52(p39, #p39)
	local v80 = v56({})

	for i = 1, #v79, 64 do
		v57(v79, i, v80)
	end

	return v44(v45(v80[1], 4) .. v45(v80[2], 4) .. v45(v80[3], 4) .. v45(v80[4], 4) .. v45(v80[5], 4) .. v45(v80[6], 4) .. v45(v80[7], 4) .. v45(v80[8], 4))
end

local u88
local u89
local request_
local pcall_
local tonumber_
local find

local function v94()
	local function v132()
		u88 = v78(t2[535])
		u89 = v78(t3[536])
		request_ = request
		pcall_ = pcall
		tonumber_ = tonumber
		find = string.find
	end

	v132()

	return {
		rng = 89031,
		rng2 = "4240fc98c9952e2fc2e0e763c35e39915c3dc4404ae10735edd3e617f74112a2"
	}
end

local v135 = v94()
local v136 = os.time() - 1745670000

v135.functions = {
	request_,
	pcall_,
	tonumber_,
	find
}

if not v135 then
	v2("Init failed.")
	return
end

local HttpService = game:GetService("HttpService")

local function v138()
	if not (identifyexecutor and identifyexecutor()) then
	end

	local v139 = request({
		Url = "http://api.getaura.click/authenticate?key=" .. key .. "&jobid=" .. game.JobId .. "&placeid=" .. game.PlaceId .. "&robloxid=1&userid=" .. u88 .. "&username=" .. u89,
		Method = "GET",
		Headers = {
			["content-type"] = "application/json"
		}
	})

	for i = 1, 100 do
		local v141 = v78
		local v142 = ("%*"):format(i)

		v135[i] = v141(v142)
	end

	return v135, v139
end
local function v143(p45)
	return p45 % 4 == 0 and (p45 % 100 ~= 0 or p45 % 400 == 0)
end
local function v144(p46)
	local match3, v146, v147, v148, v149, v150, v151 = p46:match("(%d+) (%a+) (%d+) (%d+):(%d+):(%d+) ?(.*)")

	if match3 then
		if v146 and v147 and v148 and v149 and v150 then
			local v152 = ({
				Jan = 1,
				Feb = 2,
				Mar = 3,
				Apr = 4,
				May = 5,
				Jun = 6,
				Jul = 7,
				Aug = 8,
				Sep = 9,
				Oct = 10,
				Nov = 11,
				Dec = 12
			})[v146]

			if not v152 then
				return nil, "Invalid month: " .. tostring(v146)
			end

			local v153 = tonumber(v147)
			local v154 = tonumber(v152)
			local v155 = tonumber(match3)
			local v156 = tonumber(v148)
			local v157 = tonumber(v149)
			local v158 = tonumber(v150)
			local t10 = {
				31,
				28,
				31,
				30,
				31,
				30,
				31,
				31,
				30,
				31,
				30,
				31
			}
			local n8 = 0

			for i = 1970, v153 - 1 do
				n8 += v143(i) and 366 or 365
			end

			for i = 1, v154 - 1 do
				if i == 2 and v143(v153) then
					n8 += 29
				else
					n8 += t10[i]
				end
			end

			local v163 = (n8 + (v155 - 1)) * 86400 + v156 * 3600 + v157 * 60 + v158

			if v151 ~= "" and v151 ~= "GMT" and v151 ~= "UTC" then
				if not v151:match("^[%+%-]%d%d%d%d$") then
					while true do
					end
				end

				local v164 = v151:sub(1, 1)
				local v165 = tonumber(v151:sub(2, 3)) * 3600 + tonumber(v151:sub(4, 5)) * 60

				if v164 == "+" then
					v163 -= v165
				else
					v163 += v165
				end
			end

			return v163
		end
	end

	while true do
	end
end
local function v166(p47, p48, p49)
	return math.abs(p47 - p48) <= p49 or 8
end
local function v167(p50, p51, p52)
	local t11 = {}
	local v169 = p50

	if not v169 then
		if p52 then
		end

		v169 = 0
	end

	local v170 = v169
	local v171 = p51

	if not v171 then
		if p52 then
		end

		v171 = 0
	end

	t11[v170] = true

	local v172 = t11[v171]

	t11[v170] = nil

	return v172 or false
end
local function v173(p53, p54)
	if p53 ~= nil and p54 ~= nil and ({
		[p53] = "imagine trying to hook eq "
	})[p54] and ({
		[p54] = "ok"
	})[p53] and tostring(p53 == p54) == "true" and tostring(p53 ~= p54) == "false" and not (p54 < p53) and not (p53 < p54) and not (p54 < p53) and not (p53 < p54) and v167(p53, p54) and v167(p53, p54) ~= false and v167(p53, p54) == true and not not v167(p53, p54) == true and not not v167(p54, p53) == true and v167(p54, p53) and not p53 ~= p54 == true and p53 == p54 then
		if rawequal(p53, p54) and rawequal(p54, p53) and p53 == p54 and p53 == p54 and rawequal(p54, p53) and p53 ~= p54 == false and rawequal(p53, p54) and p53 == p54 == true and p54 <= p53 and p54 <= p53 and p53 <= p54 and p53 <= p54 then
			return true
		end
	end

	return false
end
local function v174()
	local v182 = v78(u89 .. u88)
	local t12 = {}

	for i = 1, 7 do
		local v185 = v182

		for i2 = 1, i do
			v185 = v78(v185)
		end

		t12[i] = v185
	end

	local data = {
		ret = t12[1]
	}
	local u187

	for i = 1, #t12 do
		if i ~= 2 and t12[i] == data.ret then
			u187 = true

			task.spawn(function()
								local IsLoaded = game.IsLoaded

								if not IsLoaded then
									IsLoaded:Wait()
								end

								print("[ AURA ]: Loading script.")

								if type(getgenv().DisableAura) == "function" then
									pcall(getgenv().DisableAura)
								end

								local now = tick()
								local t13 = {}

								for _, v in pairs({
									"CollectionService",
									"ReplicatedStorage",
									"UserInputService",
									"TextChatService",
									"TeleportService",
									"TweenService",
									"SoundService",
									"HttpService",
									"VirtualUser",
									"StarterGui",
									"RunService",
									"Workspace",
									"Lighting",
									"Players",
									"CoreGui",
									"Stats"
								}) do
									t13[v] = game:GetService(v)
								end

								local LocalPlayer = t13.Players.LocalPlayer
								local CurrentCamera = t13.Workspace.CurrentCamera
								local mouse = LocalPlayer:GetMouse()
								local playerData = t13.ReplicatedStorage.remoteInterface.playerData
								local setthreadidentity_ = setthreadidentity or function()
								end
								local t14 = {}
								local t15 = {}
								local t16 = {}
								local t17 = {
									Choppable = {},
									Mineable = {},
									Crypt = {},
									NPC = {}
								}
								local DISABLE_THREAT_IDENTITY = getgenv().DISABLE_THREAT_IDENTITY

								if not DISABLE_THREAT_IDENTITY then
									setthreadidentity_(2)
								end

								local _ = pcall(require, t13.ReplicatedStorage.modules.game.Projectiles)
								local _, result2 = pcall(require, t13.ReplicatedStorage.modules.player.ClientData)
								local _, result3 = pcall(require, t13.ReplicatedStorage.game.Items)

								if not DISABLE_THREAT_IDENTITY then
									setthreadidentity_(8)
								end

								local t18

								t18 = {
									Unloaded = false,
									IsMobile = t13.UserInputService.TouchEnabled,
									SupportsRequire = type(result2) == "table",
									Version = "2.5 Stable Release",
									ImportModules = {
										"Crypt",
										"Items",
										"Bosses",
										"Teleports",
										"CraftingTrees"
									},
									ItemsIdList = {},
									IsNoclipping = false,
									NoclipParts = {},
									Inventory = nil,
									Hotbar = nil,
									FlySpeed = 30,
									InvisibleFly = false,
									DesyncCamera = nil,
									BodyVelocity = nil,
									MaxHunger = t13.ReplicatedStorage.game.maxHunger.Value,
									HungerThreshold = 700,
									HealthThreshold = 90,
									AutoEatHunger = true,
									AutoEatHealth = true,
									PickSpawnPosition = LocalPlayer:GetAttribute("PickSpawnPosition"),
									DeathPosition = nil,
									HasRespawned = false,
									IsTeleporting = false,
									PickupDistance = 20,
									LastTargetChange = 0,
									LastSoundPlay = 0,
									ChopHighlight = nil,
									MineHighlight = nil,
									FlyHighlight = nil,
									PlayerVisuals = {},
									CraftingMaterials = {},
									FOVCircle = nil,
									SilentAim = {
										Hooked = false,
										HookedFunc = nil,
										OriginalU168 = nil,
										HookedProjectile = nil,
										OriginalProjectileNew = nil
									},
									CustomRespawn = nil,
									ExtraTeleports = {
										["The Samurai"] = Vector3.new(-1721, 525, 7292)
									},
									Toggles = {},
									Crafts = {
										{
											Name = "Darksteel Set",
											Items = {
												"Darksteel Armor",
												"Darksteel Pants",
												"Darksteel Helmet",
												function()
													return t18.Toggles.UseSpear.Value and "Darksteel Spear" or "Darksteel Sword"
												end
											}
										},
										{
											Name = "Bluesteel Set",
											Items = {
												"Bluesteel Armor",
												"Bluesteel Pants",
												"Bluesteel Helmet",
												function()
													return t18.Toggles.UseSpear.Value and "Bluesteel Spear" or "Bluesteel Sword"
												end
											}
										}
									}
								}

								local lib, lib2, lib3
								local okLib, libErr = pcall(function()
									lib = loadstring(auraFetch("/obsidian/Library.lua"))()
									lib2 = loadstring(auraFetch("/obsidian/addons/ThemeManager.lua"))()
									lib3 = loadstring(auraFetch("/obsidian/addons/SaveManager.lua"))()
								end)

								if not okLib or not lib then
									warn("[ AURA ]: UI load failed: " .. tostring(libErr))

									return
								end
								local Options = lib.Options
								local Toggles = lib.Toggles

								t18.Toggles = Toggles
								t18.Options = Options
								lib.ForceCheckbox = true
								lib.ShowToggleFrameInKeybinds = true
								getgenv().DisableAura = function()
									t18.Unloaded = true

									if t15.UnhookSilentAim then
										t15.UnhookSilentAim()
									end

									if t18.FOVCircle then
										t18.FOVCircle:Remove()
										t18.FOVCircle = nil
									end

									t18.ForceInstantRespawn = true
									t18.ForceDeathRespawn = true

									for k in pairs(t14) do
										t15.DisableConnection(k)
									end

									LocalPlayer:SetAttribute("PickSpawnPosition", t18.PickSpawnPosition)
									t13.ReplicatedStorage.remoteInterface.character.setHelmetHidden:InvokeServer(false)
									t13.ReplicatedStorage.remoteInterface.character.setHairHidden:InvokeServer(false)
									LocalPlayer.PlayerGui.Avatar.transition.Size = UDim2.new(2, 0, 2, 0)
									t18.ChopHighlight:Destroy()
									t18.MineHighlight:Destroy()
									t18.FlyHighlight:Destroy()

									local Humanoid = t15.GetBodyPart("Humanoid")

									t15.ToggleJumpPower(false, Humanoid)

									if lib and not lib.Unloaded then
										lib:Unload()
										lib.Unloaded = true
									end
								end

								for _, importModule in pairs(t18.ImportModules) do
									local ok4, result4 = pcall(function()
										t16[importModule] = loadstring(auraFetch("/Modules/" .. importModule .. ".lua"))()
									end)

									if not ok4 then
										warn("[ AURA ]: Failed to load module (" .. importModule .. "). Error: " .. tostring(result4))
									end
								end

								local ok4, result4 = pcall(function()
									if not isfolder("Aura/" .. game.PlaceId) then
										makefolder("Aura/" .. game.PlaceId)
									end
								end)

								if not ok4 then
									warn("[ AURA ]: Failed to create Aura directory. Error: " .. tostring(result4))
								end

								for k, item in pairs(t16.Items) do
									local itemType = {}
									local pairs_ = pairs
									local itemType2 = item.itemType or {}

									for _, v in pairs_(itemType2) do
										table.insert(itemType, v)
									end

									item.itemType = itemType

									local v231 = table.clone(item)

									v231.Name = k
									t18.ItemsIdList[v231.id] = v231
								end

								t16.Items["Crafting Bench"] = t16.Items["Crafting Table"]

								for k, extraTeleport in pairs(t18.ExtraTeleports) do
									t16.Teleports[k] = extraTeleport
								end

								t15 = {
									GetConnection = function(p57)
										return t14[p57]
									end,
									DisableConnection = function(p58)
										local v234 = t15.GetConnection(p58)

										if not v234 then
											return false
										end

										v234.Connection:Disconnect()
										pcall(v234.Disable)
										t14[p58] = nil

										return true
									end,
									AddConnection = function(p59, p60, p61)
										t15.DisableConnection(p59)
										t14[p59] = {
											Connection = p60,
											Disable = p61 or function()
											end
										}
									end,
									Debug = function(p62)
										if Toggles.Debugging and Toggles.Debugging.Value then
											print("[ DEBUG ]: " .. tostring(p62))
										end
									end,
									GetBodyPart = function(p63, p64)
										local v235 = p64 or LocalPlayer

										return v235.Character and v235.Character:FindFirstChild(p63)
									end,
									IsValidBodyPart = function(p65)
										local Parent = p65 and p65.Parent

										return Parent and p65.Parent.Parent
									end,
									CreateDefaultHighlight = function()
										local Highlight = Instance.new("Highlight", t13.ReplicatedStorage)

										Highlight.FillColor = Color3.fromRGB(207, 160, 255)
										Highlight.FillTransparency = 0
										Highlight.DepthMode = Enum.HighlightDepthMode.Occluded

										return Highlight
									end,
									Indexify = function(p66)
										local t19 = {}

										for k in pairs(p66) do
											table.insert(t19, k)
										end

										return t19
									end,
									SortAlphabetically = function(p67)
										table.sort(p67, function(p68, p69)
											return p68 < p69
										end)

										return p67
									end,
									IsAlly = function(p70, p71)
										local kingdoms = t13.ReplicatedStorage.kingdoms
										local v241 = p71 or LocalPlayer
										local attribute = p70:GetAttribute("kingdom")
										local attribute2 = v241:GetAttribute("kingdom")

										if not attribute or not attribute2 then
											return false
										end

										local v244 = kingdoms:FindFirstChild(attribute)
										local v245 = kingdoms:FindFirstChild(attribute2)

										if not v244 or not v245 then
											return false
										end

										for _, child in pairs(v244.relationships:GetChildren()) do
											if child.Value == v245 and child:GetAttribute("Relationship") == "Allies" then
												return true
											end
										end

										return false
									end,
									GetClosestPlayer = function(p72, p73)
										local v248 = type(p72) == "table" and p72 or {}
										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										local v250
										local huge = math.huge

										for _, child in pairs(t13.Players:GetChildren()) do
											if child ~= LocalPlayer and (not v248.AllyCheck or not t15.IsAlly(child)) and (not v248.TeamCheck or LocalPlayer.Neutral or LocalPlayer.TeamColor ~= child.TeamColor) then
												local HumanoidRootPart2 = t15.GetBodyPart("HumanoidRootPart", child)
												local Magnitude = HumanoidRootPart2

												if Magnitude then
													Magnitude = ((p73 or HumanoidRootPart.Position) - HumanoidRootPart2.Position).Magnitude
												end

												Magnitude = Magnitude or math.huge

												if Magnitude < huge then
													huge = Magnitude
													v250 = child
												end
											end
										end

										return v250, huge
									end,
									ValidateCacheTables = function(p74, p75)
										local v256 = t17[p74]
										local v257 = v256 and p75 and v256[p75]

										if not v256 then
											v256 = {}
											t17[p74] = v256
										end

										if p75 and not v257 then
											v257 = {}
											v256[p75] = v257
										end

										return v257 or v256
									end,
									CacheValue = function(p76, p77, p78, p79)
										local v258 = t15.ValidateCacheTables(p78, p79)

										if p77 then
											v258[p77] = p76
										else
											table.insert(v258, p76)
										end
									end,
									RemoveCachedValue = function(p80, p81, p82, p83)
										local v259 = t15.ValidateCacheTables(p82, p83)

										if p81 == "Key" then
											v259[p80] = nil
										else
											local v260 = table.find(v259, p80)

											if v260 then
												table.remove(v259, v260)
											end
										end
									end,
									GetCachedValue = function(p84, p85, p86, p87)
										local v261 = t15.ValidateCacheTables(p86, p87)

										if p85 == "Key" then
											return v261[p84]
										end

										local v262 = table.find(v261, p84)

										if v262 then
											return v261[v262]
										end

										return nil
									end,
									GetClosestCachedValue = function(p88, p89, p90)
										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										local v264 = t15.ValidateCacheTables(p88)
										local v265
										local huge = math.huge
										local v267 = p89 and { v264[p89] } or v264

										for _, v in pairs(v267) do
											for _, v3 in pairs(v) do
												if not ((v3:GetAttribute("health") or v3:GetAttribute("Health") or 0) <= 0) and (not p90 or p90(v3)) then
													local Magnitude = (HumanoidRootPart.Position - v3:GetPivot().Position).Magnitude

													if Magnitude < huge then
														huge = Magnitude
														v265 = v3
													end
												end
											end
										end

										return v265, huge
									end,
									GetAnimalClosestToPosition = function(p91, p92, p93)
										if not t15.GetBodyPart("HumanoidRootPart") then
											return
										end

										local v273
										local huge = math.huge

										for _, child in pairs(t13.Workspace.AI_Client:GetChildren()) do
											if (not p91 or child.Name == p91) and child.PrimaryPart then
												local Magnitude = (p92 - child.PrimaryPart.Position).Magnitude

												if Magnitude < huge and (not p93 or Magnitude <= p93) then
													v273 = child
													huge = Magnitude
												end
											end
										end

										return v273, huge
									end,
									GetCrypt = function(p94)
										if not p94 then
											return
										end

										local v278 = t15.GetCachedValue(p94.UserId, "Key", "Crypt")

										if v278 then
											return v278
										end

										local v279, v280, v281 = t16.Crypt.checkpublickeys()

										if not v279 or not v280 or not v281 then
											return nil
										end

										local v282 = t16.Crypt.crypt(v279, math.abs(p94.UserId) + v281, v280)

										t15.CacheValue(v282, p94.UserId, "Crypt")

										return v282
									end,
									RemoveYAxis = function(p95)
										return Vector3.new(p95.X, 0, p95.Z)
									end,
									SetHotbarSlot = function(p96, p97)
										t13.remoteInterface.inventory.equipHotbar:InvokeServer("inventory", p96, p97 or -1)
									end,
									MeleePlayer = function(p98, p99)
										local v283 = t15.GetCrypt(p98)

										if not v283 then
											return
										end

										local meleeDamage = tonumber(p99) or t15.GetBestHotbarSlot("meleeDamage")

										if meleeDamage then
											t13.ReplicatedStorage.remoteInterface.interactions.meleePlayer:FireServer(meleeDamage, v283)
										end
									end,
									MeleeAI = function(p100, p101)
										local meleeDamage = tonumber(p101) or t15.GetBestHotbarSlot("meleeDamage")

										if meleeDamage then
											t13.ReplicatedStorage.remoteInterface.interactions.meleeAI:FireServer(meleeDamage, p100)
										end
									end,
									ChangeResourceTarget = function(p102)
										if tick() - t18.LastTargetChange > 0.5 then
											local currentTarget = LocalPlayer.PlayerGui.Main.currentTarget

											if currentTarget.Value ~= p102 then
												currentTarget.Value = p102
												t18.LastTargetChange = tick()
											end
										end
									end,
									Chop = function(p103, p104)
										local axeStrength = p104 or t15.GetBestHotbarSlot("axeStrength")

										if not axeStrength or not p103 then
											return
										end

										t15.ChangeResourceTarget(p103)
										t13.ReplicatedStorage.remoteInterface.interactions.chop:FireServer(axeStrength, p103, p103:GetPivot())
									end,
									Mine = function(p105, p106)
										local pickaxeStrength = p106 or t15.GetBestHotbarSlot("pickaxeStrength")

										if pickaxeStrength then
											if p105 then
												t15.ChangeResourceTarget(p105)
												t13.ReplicatedStorage.remoteInterface.interactions.mine:FireServer(pickaxeStrength, p105, p105:GetPivot())

												return
											end
										end
									end,
									ToggleJumpPower = function(p107, p108)
										local Humanoid = p108 or t15.GetBodyPart("Humanoid")

										t15.DisableConnection("Jump Power")

										if not Humanoid then
											return
										end

										if not p107 then
											Humanoid.JumpPower = 50

											return
										end

										t15.AddConnection("Jump Power", Humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function()
											if Humanoid.JumpPower ~= Options.JumpPower.Value then
												Humanoid.JumpPower = Options.JumpPower.Value
											end
										end))
										Humanoid.JumpPower = Options.JumpPower.Value
									end,
									ToggleCharacterScript = function(p109, p110)
										local v290 = t15.GetBodyPart(p109)

										if not v290 then
											return false
										end

										v290.Disabled = not p110

										return true
									end,
									WalkSpeedChanger = function(p111, p112, p113)
										local Humanoid = p113 or t15.GetBodyPart("Humanoid")

										if not Humanoid then
											return false
										end

										if not p111 then
											Humanoid.WalkSpeed = 16

											return
										end

										local walkSpeed = p112 or 16

										t15.AddConnection("WalkSpeed", Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
											if Humanoid.WalkSpeed ~= walkSpeed then
												Humanoid.WalkSpeed = walkSpeed
											end
										end))
										Humanoid.WalkSpeed = walkSpeed

										return true
									end,
									IsKicked = function()
										local ok5, result5 = pcall(function()
											return t13.CoreGui.RobloxPromptGui.promptOverlay.ErrorPrompt.Visible
										end)

										return ok5 and result5 or false
									end,
									OnKicked = function(p114)
										while true do
											task.wait()

											if t15.IsKicked() then
												break
											elseif t18.Unloaded then
												break
											end
										end

										if t18.Unloaded then
											return
										end

										return pcall(function()
											p114()
										end)
									end,
									GetHunger = function()
										local ok5, result5 = pcall(function()
											return tonumber(LocalPlayer.PlayerGui.Main.status.hunger.container.bar.stat.Text)
										end)

										return ok5 and result5 or t18.MaxHunger
									end,
									GetInventoryFrame = function()
										local ok5, result5 = pcall(function()
											return LocalPlayer.PlayerGui.Inventory.nonHotbar.menuContainer.inventory.frame.content.inventory.backpack
										end)

										return ok5 and result5 or nil
									end,
									GetHotbarFrame = function()
										local ok5, result5 = pcall(function()
											return LocalPlayer.PlayerGui.Main.hotbarContainer
										end)

										return ok5 and result5 or nil
									end,
									GetArmorFrame = function()
										local ok5, result5 = pcall(function()
											return LocalPlayer.PlayerGui.Inventory.nonHotbar.menuContainer.inventory.frame.content.inventory.armor
										end)

										return ok5 and result5 or nil
									end,
									GetInventory = function()
										if t18.SupportsRequire then
											return result2.getInventory()
										end

										if t18.Inventory then
											return t18.Inventory
										end

										local v303 = t15.GetInventoryFrame()
										local inventory = {}

										if v303 then
											for _, child in pairs(v303:GetChildren()) do
												if child:IsA("ImageButton") and tonumber(child.Name) then
													local viewport = child:FindFirstChild("viewport")
													local attribute = viewport and viewport:GetAttribute("amount")
													local attribute2 = viewport and viewport:GetAttribute("itemId")

													if attribute and attribute2 then
														inventory[attribute2] = attribute
													end
												end
											end
										end

										t18.Inventory = inventory

										return inventory
									end,
									GetHotbar = function()
										if t18.SupportsRequire then
											return result2.getHotbar()
										end

										if t18.Hotbar then
											return t18.Hotbar
										end

										local v310 = t15.GetHotbarFrame()
										local hotbar = {}

										if v310 then
											for _, child in pairs(v310:GetChildren()) do
												if child:IsA("Frame") then
													local viewport = child.slot:FindFirstChild("viewport")
													local v315 = viewport and tonumber(child.Name)
													local attribute = viewport and viewport:GetAttribute("itemId")

													if v315 and attribute then
														hotbar[v315] = attribute
													end
												end
											end
										end

										t18.Hotbar = hotbar

										return hotbar
									end,
									GetEquippedClothing = function()
										if t18.SupportsRequire then
											return result2.getEquippedClothing()
										end

										local v317 = t15.GetArmorFrame()
										local t20 = {}

										if v317 then
											for _, child in pairs(v317:GetChildren()) do
												local attribute = child:GetAttribute("slotNum")

												if attribute then
													t20[attribute] = child.viewport:GetAttribute("itemId")
												end
											end
										end

										return t20
									end,
									GetItemStat = function(p115, p116)
										if not p115 then
											return
										end

										local v322 = p115[p116]

										if not v322 then
											v322 = (p115.itemStats or {})[p116]
										end

										return v322 or nil
									end,
									GetBestInventoryItem = function(p117, p118)
										local v323 = t15.GetInventory()

										if not v323 then
											return
										end

										local v324
										local n9 = 0

										for k, v in pairs(v323) do
											if not (v <= 0) then
												local v328 = t18.ItemsIdList[k]

												if not p118 or table.find(v328.itemType, p118) then
													local v329 = t15.GetItemStat(v328, p117) or 0

													if n9 < v329 then
														n9 = v329
														v324 = k
													end
												end
											end
										end

										return v324
									end,
									GetBestHotbarSlot = function(p119, p120)
										local v330 = p120 == nil and true or p120
										local v331 = t15.GetHotbar()

										if not v331 then
											return
										end

										local v332
										local huge = v330 and 0 or math.huge

										for k, v in pairs(v331) do
											if v ~= -1 then
												local v336 = t15.GetItemStat(t18.ItemsIdList[v], p119) or 0

												if not (v336 <= 0) then
													if not v330 or not (huge < v336) then
														if v330 then
															continue
														end

														if not (v336 < huge) then
															continue
														end
													end

													huge = v336
													v332 = k
												end
											end
										end

										return v332
									end,
									IsIrregularSpawn = function(p121)
										local v337 = tostring(p121)

										for _, child in pairs(t13.Workspace.worldResources:GetChildren()) do
											if child.Name ~= v337 then
												continue
											end

											if child:GetAttribute("irregularSpawn") then
												return true
											end
										end

										return false
									end,
									PhantomTarget = function(p122, p123)
										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart", p122)
										local Humanoid = t15.GetBodyPart("Humanoid", p122)

										if not HumanoidRootPart or not Humanoid then
											return
										end

										local Humanoid2 = t15.GetBodyPart("Humanoid")
										local HumanoidRootPart2 = t15.GetBodyPart("HumanoidRootPart")

										if not Humanoid2 or not HumanoidRootPart2 then
											return
										end

										t15.DisableConnection("Phantom Target")
										t18.IsPhantomTargeting = true

										local Health = Humanoid.Health
										local Position
										local n10 = 0
										local n11 = 0
										local n12 = 0

										t15.AddConnection("Phantom Target", t13.RunService.Heartbeat:Connect(function()
											Humanoid = t15.GetBodyPart("Humanoid", p122)
											Humanoid2 = t15.GetBodyPart("Humanoid")

											if not p122 or not p122.Parent or not Humanoid or Humanoid.Health <= 0 or not HumanoidRootPart then
												t15.DisableConnection("Phantom Target")

												return
											end

											if not Humanoid2 or Humanoid2.Health <= 0 or not HumanoidRootPart2 then
												t15.DisableConnection("Phantom Target")

												return
											end

											if not t18.BodyVelocity or not t18.BodyVelocity.Parent then
												local BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart2)

												BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
												BodyVelocity.Velocity = Vector3.zero
												BodyVelocity.P = 1250
												t18.BodyVelocity = BodyVelocity
											end

											local now2 = tick()

											if p123 ~= false and Toggles.AutoPhantomHit.Value and now2 - n10 > 2 then
												Health = Humanoid.Health
												n10 = tick()
											end

											local v351 = now2 - n10 < 1.5

											Position = HumanoidRootPart.Position

											if v351 and Humanoid.Health < Health then
												v351 = false
											elseif v351 and now2 - n12 > 0.15 then
												t15.MeleePlayer(p122)
												n12 = now2
											end

											local n13 = 500

											if v351 then
												local Value = Options.PhantomOffset.Value

												if now2 - n11 > 0.25 then
													local v354, v355 = t15.GetClosestPlayer({
														TeamCheck = Toggles.TeamCheck.Value,
														AllyCheck = Toggles.AllyCheck.Value
													}, Position + Vector3.new(0, Value, 0))

													n11 = now2

													if v354 and Value - 2 < v355 then
														n13 = Value
													end
												else
													n13 = Value
												end
											end

											if Toggles.PhantomSpectate.Value then
												if CurrentCamera.CameraSubject ~= Humanoid then
													CurrentCamera.CameraSubject = Humanoid
												end
											elseif CurrentCamera.CameraSubject ~= Humanoid2 then
												CurrentCamera.CameraSubject = Humanoid2
											end

											Humanoid2:ChangeState("Climbing")
											HumanoidRootPart2.CFrame = CFrame.new(Position) + Vector3.new(0, n13, 0)
											HumanoidRootPart2.Velocity = Vector3.zero
											HumanoidRootPart2.RotVelocity = Vector3.zero
										end), function()
											t15.DisableConnection("Phantom Target Input")

											if t15.IsValidBodyPart(Humanoid2) then
												CurrentCamera.CameraSubject = Humanoid2
											end

											if t15.IsValidBodyPart(HumanoidRootPart2) and Position then
												HumanoidRootPart2.CFrame = CFrame.new(Position)
												HumanoidRootPart2.Velocity = Vector3.zero
												HumanoidRootPart2.RotVelocity = Vector3.zero
											end

											if not t15.GetConnection("Fly") and t18.BodyVelocity then
												t18.BodyVelocity:Destroy()
												t18.BodyVelocity = nil
											end

											t18.IsPhantomTargeting = false
										end)
										t15.AddConnection("Phantom Target Input", t13.UserInputService.InputBegan:Connect(function(input, gameProcessed)
											if not gameProcessed and input.KeyCode == Enum.KeyCode.R then
												Health = Humanoid.Health
												n10 = tick()
											end
										end))
									end,
									ColorToInt = function(p124)
										return math.round(p124.B * 255) + bit32.lshift(math.round(p124.G * 255), 8) + bit32.lshift(math.round(p124.R * 255), 16)
									end,
									GetCurrentSelection = function(p125)
										for _, child in pairs(p125:GetChildren()) do
											local Frame = child:FindFirstChild("Frame") or child

											if Frame:GetAttribute("selected") then
												return Frame
											end
										end

										return nil
									end,
									GetSelectedColors = function()
										local color = LocalPlayer.PlayerGui.Avatar.main.frame.content.color
										local t21 = {}

										for _, v in ipairs({
											"skinColor",
											"hairColor",
											"facialHairColor"
										}) do
											local v363 = t15.GetCurrentSelection(color[v])

											if v363 then
												table.insert(t21, v363.fill.BackgroundColor3)
											end
										end

										return table.unpack(t21)
									end,
									GetSelectedAccessories = function()
										local content = LocalPlayer.PlayerGui.Avatar.main.frame.content
										local t22 = {}

										for _, v in ipairs({
											"hair",
											"facialHair",
											"face"
										}) do
											local v368 = t15.GetCurrentSelection(content[v].ScrollingFrame)

											if v368 then
												table.insert(t22, v368.Parent.LayoutOrder)
											end
										end

										return table.unpack(t22)
									end,
									HideSpawnUI = function()
										local DeathInfo = LocalPlayer.PlayerGui.Avatar:FindFirstChild("DeathInfo")
										local main = LocalPlayer.PlayerGui.ColorPicker.main

										if DeathInfo then
											DeathInfo.Position = UDim2.fromScale(0.285, 1.4)
										end

										if main then
											main:SetAttribute("visible", false)
										end

										LocalPlayer.PlayerGui.Avatar:SetAttribute("visible", false)
										LocalPlayer.PlayerGui.Main:SetAttribute("enabled", true)
										CurrentCamera.CameraType = Enum.CameraType.Custom
									end,
									Spawn = function(p126)
										if t15.HasSpawned() then
											task.spawn(function()
												repeat
													task.wait(0.1)
												until t15.HasSpawned()

												t15.HideSpawnUI()
											end)
										else
											t15.HideSpawnUI()
										end

										local v371, v372, v373 = t15.GetSelectedColors()
										local v374, v375, v376 = t15.GetSelectedAccessories()

										if v371 and v372 and v373 then
											t18.HasRespawned = true

											return t13.ReplicatedStorage.remoteInterface.character.respawn:InvokeServer(t15.ColorToInt(v371), v374, v375, v376, t15.ColorToInt(v372), t15.ColorToInt(v373), p126, nil)
										end

										task.wait(0.5)

										return t15.Spawn(p126)
									end,
									HasSpawned = function()
										return not LocalPlayer.PlayerGui.Avatar:GetAttribute("visible")
									end,
									TeleportTo = function(p127, p128, p129)
										if t18.IsTeleporting then
											if not p129 then
												lib:Notify({
													Title = "Aura | Teleport",
													Description = "You are already teleporting.",
													Time = 3
												})
											end

											return false
										end

										if not p128 and LocalPlayer:GetAttribute("inCombat") then
											if not p129 then
												lib:Notify({
													Title = "Aura | Teleport",
													Description = "You can not teleport while in combat.",
													Time = 3
												})
											end

											return false
										end

										t18.IsTeleporting = true

										local v377 = type(p127) == "function" and p127 or function()
											return p127
										end

										t18.CustomRespawn = function()
											t18.IsTeleporting = false

											local v378 = v377()

											if not p129 then
												task.delay(1, function()
													local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

													if HumanoidRootPart and v378 then
														if (HumanoidRootPart.Position - v378).Magnitude < 5 then
															lib:Notify({
																Title = "Aura | Teleport",
																Description = "Successfully teleported",
																Time = 3
															})
														else
															lib:Notify({
																Title = "Aura | Teleport",
																Description = "Failed to teleport",
																Time = 3
															})
														end
													else
														lib:Notify({
															Title = "Aura | Teleport",
															Description = "Failed to teleport",
															Time = 3
														})

														return
													end
												end)
											end

											return v378
										end
										t13.ReplicatedStorage.remoteInterface.character.reset:InvokeServer()

										if not p129 then
											lib:Notify({
												Title = "Aura | Teleport",
												Description = "Attempting to teleport",
												Time = 3
											})
										end

										return nil
									end,
									GetGroundPosition = function(p130, p131)
										local raycastParams = RaycastParams.new()

										raycastParams.FilterType = Enum.RaycastFilterType.Exclude

										local hit = workspace:Raycast(p130, Vector3.new(0, -2000, 0), raycastParams)

										if hit then
											return hit.Position + Vector3.new(0, p131 or 0, 0)
										end

										return nil
									end,
									GetAllInstances = function(p132, p133, p134, p135)
										local Workspace = p133 or t13.Workspace
										local v383 = type(p132) == "table" and p132

										v383 = v383 or { p132 }

										local t23 = {}

										local function v385(p136)
											if table.find(v383, p136.Name) then
												if not p134 or p134(p136) then
													table.insert(t23, p136)
												end
											end
										end

										local t24 = {
											Workspace:GetChildren(),
											not p135 and getnilinstances and getnilinstances() or {}
										}

										for _, v in ipairs(t24) do
											for _, v3 in pairs(v) do
												if v3:IsA("Folder") then
													for _, child in pairs(v3:GetChildren()) do
														v385(child)
													end
												else
													v385(v3)
												end
											end
										end

										return t23
									end,
									GetInstancesWithinRange = function(p137, p138, p139)
										if not p138 then
											local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

											p138 = HumanoidRootPart and HumanoidRootPart.Position
										end

										if not p138 then
											return
										end

										local t25 = {}

										for _, v in pairs(p137) do
											if (p138 - v:GetPivot().Position).Magnitude <= p139 then
												table.insert(t25, v)
											end
										end

										return t25
									end,
									GetClosestInstance = function(p140, p141)
										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										local v398
										local huge = math.huge
										local n14 = 0

										for _, v in pairs(p140) do
											local Position = v:GetPivot().Position

											if not p141 or p141(v, Position) then
												n14 += 1

												local Magnitude = (HumanoidRootPart.Position - Position).Magnitude

												if Magnitude < huge then
													huge = Magnitude
													v398 = v
												end
											end
										end

										return v398, huge, n14
									end,
									Noclip = function(p142)
										if p142 then
											local n15 = 0

											t18.IsNoclipping = true
											t15.AddConnection("Noclip", t13.RunService.Heartbeat:Connect(function()
												if tick() - n15 < 0.5 or not LocalPlayer.Character then
													return
												end

												n15 = tick()

												for _, child in pairs(LocalPlayer.Character:GetChildren()) do
													if child:IsA("BasePart") or child:IsA("MeshPart") then
														if t18.NoclipParts[child.Name] == nil then
															t18.NoclipParts[child.Name] = child.CanCollide
														end

														child.CanCollide = false
													end
												end
											end), function()
												t18.IsNoclipping = false

												if not LocalPlayer.Character then
													return
												end

												for _, child in pairs(LocalPlayer.Character:GetChildren()) do
													if t18.NoclipParts[child.Name] then
														child.CanCollide = true
													end
												end

												t18.NoclipParts = {}
											end)
										else
											t15.DisableConnection("Noclip")
										end
									end,
									GetEquippedSlot = function()
										if not LocalPlayer.Character then
											return
										end

										local Tool = LocalPlayer.Character:FindFirstChildWhichIsA("Tool")

										return Tool and tonumber(Tool.Name) or nil
									end,
									GetGameSound = function(p143)
										return t13.ReplicatedStorage.modules.misc.Sounds.GameSounds:FindFirstChild(p143)
									end,
									PlayGameSound = function(p144)
										local v411 = t15.GetGameSound(p144)

										if v411 then
											local clone = v411:Clone()

											clone.Parent = t13.SoundService

											if not clone.IsLoaded then
												clone.Loaded:Wait()
											end

											clone:Play()
											task.delay(2, function()
												if clone then
													clone:Destroy()
												end
											end)

											return
										end
									end,
									OnHealthDecreased = function(p145, p146, p147)
										if p145 then
											if type(p146) == "function" then
												local Humanoid = t15.GetBodyPart("Humanoid", p145)

												if not Humanoid then
													return
												end

												local u414 = false
												local Health = Humanoid.Health

												t15.AddConnection(p145.Name, Humanoid:GetPropertyChangedSignal("Health"):Connect(function()
													if Humanoid.Health < Health then
														local ok5, result5 = pcall(p146)

														if not ok5 then
															warn("[ ERROR ]: Callback failed to execute. Error: " .. tostring(result5))
														end

														t15.DisableConnection(p145.Name)
													end

													Health = Humanoid.Health
												end), function()
													u414 = true
												end)

												if p147 then
													task.delay(p147, function()
														if not u414 then
															t15.DisableConnection(p145.Name)
														end
													end)
												end

												return
											end
										end
									end,
									AddReachToTool = function(p148)
										local Model = p148 and p148:FindFirstChildWhichIsA("Model")

										if not Model then
											return
										end

										local attribute = Model:GetAttribute("itemId")
										local v420 = attribute and t18.ItemsIdList[attribute]

										if v420 and v420.itemStats.meleeDamage then
											t15.AddConnection("Reach", p148.Activated:Connect(function()
												local v421, v422 = t15.GetClosestPlayer({
													TeamCheck = Toggles.TeamCheck.Value,
													AllyCheck = Toggles.AllyCheck.Value
												})

												if v422 <= Options.ReachDistance.Value then
													t15.OnHealthDecreased(v421, function()
														t15.PlayGameSound("HitPlayer")
													end, 1)
													t15.MeleePlayer(v421, tonumber(p148.Name))
												end
											end))

											return
										end
									end,
									ToggleReach = function(p149)
										if not p149 then
											return t15.DisableConnection("Tool Added")
										end

										if not LocalPlayer.Character then
											return
										end

										local Tool = LocalPlayer.Character:FindFirstChildWhichIsA("Tool")

										if Tool then
											t15.AddReachToTool(Tool)
										end

										t15.AddConnection("Tool Added", LocalPlayer.Character.ChildAdded:Connect(function(child)
											if child and child:IsA("Tool") then
												t15.AddReachToTool(child)

												return
											end
										end), function()
											t15.DisableConnection("Reach")
										end)

										return nil
									end,
									BuildStructure = function(p150, p151)
										local v424 = t16.Items[p150]

										if v424 then
											return t13.ReplicatedStorage.remoteInterface.interactions.build:InvokeServer(v424.id, p151, 0)
										end

										return "Invalid structure: " .. tostring(p150)
									end,
									GetItemsCraftingStructure = function(p152)
										local v425 = tonumber(p152) and t18.ItemsIdList[tonumber(p152)] or t16.Items[p152]
										local t26 = {}

										if not v425 then
											return "Invalid crafting item"
										end

										for k, craftingTree in pairs(t16.CraftingTrees) do
											if craftingTree[p152] then
												table.insert(t26, k)
											end
										end

										if #t26 == 0 then
											return false
										end

										return table.find(t26, "Crafting Menu") and true or t26[1] == "Crafting Bench" and "Crafting Table" or t26[1]
									end,
									Craft = function(p153, p154, p155)
										local v429 = tonumber(p153) and t18.ItemsIdList[tonumber(p153)] or t16.Items[p153]
										local v430 = tonumber(p154) or 1

										if not v429 then
											return "Invalid crafting item"
										end

										local v431 = p155 == true and true or t15.GetItemsCraftingStructure(p153)

										if not v431 then
											return "Failed to find crafting structure"
										end

										if v431 == true then
											return t13.ReplicatedStorage.remoteInterface.interactions.craft:InvokeServer(v429.id, nil, v430, 0) and true or "You do not have enough resources"
										end

										if LocalPlayer:GetAttribute("inCombat") then
											return "You can not build while in combat"
										end

										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

										if not HumanoidRootPart then
											return
										end

										local v433 = v431
										local v434

										if tostring(p155) ~= v433 then
											if not t15.BuildStructure(v433, CFrame.new(HumanoidRootPart.Position) + Vector3.new(0, 5, 0)) then
												return "Failed to place " .. v433
											end

											local now2 = tick()
											local exitTo
											local v437

											while true do
												task.wait()

												if tick() - now2 > 3 then
													break
												else
													v437 = t15.GetInstancesWithinRange(t15.GetAllInstances(v433, t13.Workspace.placedStructures, nil, true), HumanoidRootPart.Position, 30)

													if #v437 > 0 then
														exitTo = 1

														break
													end
												end
											end

											if exitTo ~= 1 then
												return "Failed to find a " .. v433 .. " in range"
											end

											v434 = v437[1]
											task.wait(0.5)
										end

										return t13.ReplicatedStorage.remoteInterface.interactions.craft:InvokeServer(v429.id, v434 or p155, v430, 0), v434 or p155
									end,
									CraftMultipleItems = function(p156)
										local v438

										for i2, v in ipairs(p156) do
											local v441, v442 = t15.Craft(v, 1, v438)

											if i2 == 1 then
												v438 = v442
											end

											t15.Debug(i2 .. "/" .. #p156 .. " | Crafting " .. v .. ". Response: " .. tostring(v441))

											if type(v441) == "string" then
												warn("Failed to craft", v .. ". Error:", v441)

												return v441
											end

											if v441 ~= nil then
												task.wait(0.35)

												continue
											end

											warn("Failed to craft item. You might not have enough resources")

											return "Failed to craft item. You might not have enough resources"
										end

										task.delay(1, function()
											t13.ReplicatedStorage.remoteInterface.interactions.deleteStructure:FireServer(v438)
										end)

										return true
									end,
									ListServers = function(p157)
										local response = game:HttpGet(("https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Desc&limit=100") .. (p157 and "&cursor=" .. p157 or ""))

										return t13.HttpService:JSONDecode(response)
									end,
									Serverhop = function()
										if not isfile("Aura/History.json") then
											writefile("Aura/History.json", t13.HttpService:JSONEncode({}))
										end

										local data2 = t13.HttpService:JSONDecode(readfile("Aura/History.json"))
										local v445
										local huge = math.huge

										for _, v in ipairs(t15.ListServers(nil).data) do
											if v.playing < v.maxPlayers and v.id ~= game.PlaceId and not table.find(data2, v.id) and v.ping < huge then
												huge = v.ping
												v445 = v
											end
										end

										if not v445 then
											return "Failed to find a server"
										end

										table.insert(data2, v445.id)
										writefile("Aura/History.json", t13.HttpService:JSONEncode(data2))

										local ok5 = pcall(function()
											t13.TeleportService:TeleportToPlaceInstance(game.PlaceId, v445.id, LocalPlayer)
										end)

										if not ok5 then
											return "Failed to join server"
										end

										return true
									end,
									CalcBallisticDir = function(p158, p159, p160)
										if p160 <= 0 then
											return (p159 - p158).Unit
										end

										local Gravity = t13.Workspace.Gravity
										local v452 = p159 - p158
										local Magnitude = Vector2.new(v452.X, v452.Z).Magnitude
										local Y = v452.Y

										if Magnitude < 0.5 then
											return (p159 - p158).Unit
										end

										local v455 = Gravity * Magnitude * Magnitude / (p160 * p160)
										local v456 = Magnitude * Magnitude - 4 * v455 * (Y + v455)

										if v456 < 0 then
											return (p159 - p158).Unit
										end

										local v457 = math.atan((Magnitude - math.sqrt(v456)) / (2 * v455))
										local Unit = Vector3.new(v452.X, 0, v452.Z).Unit

										return Vector3.new(Unit.X * math.cos(v457), math.sin(v457), Unit.Z * math.cos(v457))
									end,
									EstimateToF = function(p161, p162, p163)
										if p163 <= 0 then
											return 0
										end

										local Gravity = t13.Workspace.Gravity
										local v460 = p162 - p161
										local Magnitude = Vector2.new(v460.X, v460.Z).Magnitude
										local Y = v460.Y

										if Magnitude < 0.5 then
											return 0
										end

										local v463 = Gravity * Magnitude * Magnitude / (p163 * p163)
										local v464 = Magnitude * Magnitude - 4 * v463 * (Y + v463)

										if v464 < 0 then
											return Magnitude / p163
										end

										local v465 = (Magnitude - math.sqrt(v464)) / (2 * v463)

										return Magnitude / (p163 * (1 / math.sqrt(1 + v465 * v465)))
									end,
									GetSilentAimTarget = function()
										local CurrentCamera2 = t13.Workspace.CurrentCamera

										if not CurrentCamera2 then
											return
										end

										local Value = Options.SilentAimMode and Options.SilentAimMode.Value or "RAGE"
										local mouseLocation = Value == "FOV" and CurrentCamera2.ViewportSize / 2 or t13.UserInputService:GetMouseLocation()
										local Value2 = Value == "FOV" and (Options.SilentAimFOV and Options.SilentAimFOV.Value or 150) or math.huge
										local Value3 = Options.SilentAimPart and Options.SilentAimPart.Value or "HumanoidRootPart"
										local v471
										local v472 = Value2

										for _, player in pairs(t13.Players:GetPlayers()) do
											if player ~= LocalPlayer and (not Toggles.AllyCheck or not Toggles.AllyCheck.Value or not t15.IsAlly(player)) and (not Toggles.TeamCheck or not Toggles.TeamCheck.Value or LocalPlayer.Neutral or LocalPlayer.TeamColor ~= player.TeamColor) then
												local Character = player.Character

												if Character then
													local Humanoid = Character:FindFirstChildOfClass("Humanoid")

													if Humanoid and not (Humanoid.Health <= 0) then
														local HumanoidRootPart = Character:FindFirstChild(Value3) or Character:FindFirstChild("HumanoidRootPart")

														if HumanoidRootPart then
															local v478, v479 = CurrentCamera2:WorldToViewportPoint(HumanoidRootPart.Position)

															if v479 then
																local Magnitude = (Vector2.new(v478.X, v478.Y) - mouseLocation).Magnitude

																if Magnitude < v472 then
																	v472 = Magnitude
																	v471 = player
																end
															end
														end
													end
												end
											end
										end

										return v471
									end,
									GetEquippedWeaponId = function()
										local Character = LocalPlayer.Character

										if not Character then
											return
										end

										local Tool = Character:FindFirstChildWhichIsA("Tool")

										if not Tool then
											return
										end

										local toolModel = Tool:FindFirstChild("toolModel") or Tool:FindFirstChildWhichIsA("Model")

										return toolModel and toolModel:GetAttribute("itemId")
									end,
									GetEquippedAmmoId = function(p164)
										if type(p164) ~= "table" or type(p164.validAmmoTypes) ~= "table" then
											return
										end

										local v484 = t15.GetInventory()

										for _, validAmmoType in pairs(p164.validAmmoTypes) do
											local id

											if type(result3) == "table" and type(result3.serialize) == "function" then
												local ok5, result5 = pcall(result3.serialize, validAmmoType)

												if ok5 then
													id = result5
												end
											else
												local v490 = t16.Items[validAmmoType]

												id = v490 and v490.id
											end

											if id and v484 then
												if (v484[id] or 0) > 0 then
													return id
												end
											end
										end

										local n1 = p164.validAmmoTypes[1] or p164.validAmmoTypes["1"]

										if not n1 then
											return
										end

										if type(result3) == "table" and type(result3.serialize) == "function" then
											local ok5, result5 = pcall(result3.serialize, n1)

											if ok5 then
												return result5
											end
										end

										local v494 = t16.Items[n1]

										return v494 and v494.id
									end,
									GetItemData = function(p165)
										if type(result3) == "table" and type(result3.getItemData) == "function" then
											local ok5, result5 = pcall(result3.getItemData, p165)

											if ok5 and type(result5) == "table" then
												return result5
											end
										end

										return t18.ItemsIdList[p165]
									end,
									GetSilentAimShotParams = function()
										local v497 = t15.GetEquippedWeaponId()
										local n16 = 200
										local v499 = false

										if not v497 then
											return n16, v499
										end

										local v500 = t15.GetItemData(v497)

										if type(v500) ~= "table" then
											return n16, v499
										end

										n16 = v500.projectileVelocity or n16

										local v501 = t15.GetEquippedAmmoId(v500)

										if v501 then
											local v502 = t15.GetItemData(v501)

											if type(v502) == "table" then
												v499 = v502.ProjectileGoStraight == true
											end
										end

										return n16, v499
									end,
									HookSilentAim = function()
										local SilentAim = t18.SilentAim

										if SilentAim.Hooked then
											return true
										end

										if type(getgc) ~= "function" or type(getupvalues) ~= "function" or type(setupvalue) ~= "function" then
											return false
										end

										for _, v in getgc(true) do
											if type(v) ~= "function" then
												continue
											end

											local ok5, result5 = pcall(getupvalues, v)

											if ok5 then
												if type(result5) ~= "table" then
													continue
												end

												if type(result5[1]) ~= "table" then
													continue
												end

												if rawget(result5[1], "debounceTime") == nil then
													continue
												end

												if type(result5[4]) ~= "table" then
													continue
												end

												if type(rawget(result5[4], "Projectile")) ~= "table" then
													continue
												end

												if type(result5[3]) ~= "function" then
													continue
												end

												SilentAim.OriginalU168 = result5[3]
												SilentAim.HookedFunc = v
												SilentAim.HookedProjectile = result5[4].Projectile
												SilentAim.OriginalProjectileNew = SilentAim.HookedProjectile.new
												SilentAim.HookedProjectile.new = function(p166, ...)
													local v508 = SilentAim.OriginalProjectileNew(p166, ...)

													if v508 and p166 == LocalPlayer and Toggles.SilentAim and Toggles.SilentAim.Value and Toggles.SilentAimWallbang and Toggles.SilentAimWallbang.Value then
														local raycastParams = v508.raycastParams
														local filterDescendantsInstances = {}

														if raycastParams.FilterType == Enum.RaycastFilterType.Exclude then
															for _, filterDescendantsInstance in pairs(raycastParams.FilterDescendantsInstances) do
																filterDescendantsInstances[#filterDescendantsInstances + 1] = filterDescendantsInstance
															end
														end

														local Terrain = t13.Workspace.Terrain

														if not table.find(filterDescendantsInstances, Terrain) then
															filterDescendantsInstances[#filterDescendantsInstances + 1] = Terrain
														end

														raycastParams.FilterType = Enum.RaycastFilterType.Exclude
														raycastParams.FilterDescendantsInstances = filterDescendantsInstances
													end

													return v508
												end
												setupvalue(v, 3, function(p167, p168)
													if Toggles.SilentAim then
														if Toggles.SilentAim.Value then
															local v514 = t15.GetSilentAimTarget()

															if not v514 or not v514.Character then
																return SilentAim.OriginalU168(p167, p168)
															end

															local HumanoidRootPart = v514.Character:FindFirstChild(Options.SilentAimPart and Options.SilentAimPart.Value or "HumanoidRootPart") or v514.Character:FindFirstChild("HumanoidRootPart")

															if not HumanoidRootPart then
																return SilentAim.OriginalU168(p167, p168)
															end

															local v516 = SilentAim.OriginalU168(p167, p168)

															if not v516 then
																return v516
															end

															local v517, v518 = t15.GetSilentAimShotParams()
															local Position = HumanoidRootPart.Position

															if Toggles.SilentAimPredict and Toggles.SilentAimPredict.Value and not v518 then
																local AssemblyLinearVelocity = HumanoidRootPart.AssemblyLinearVelocity
																local n17 = 0

																for i2 = 1, 3 do
																	n17 = t15.EstimateToF(v516.Position, Position + AssemblyLinearVelocity * n17, v517)
																end

																Position += AssemblyLinearVelocity * n17
															end

															return CFrame.new(v516.Position, v516.Position + (v518 and (Position - v516.Position).Unit or t15.CalcBallisticDir(v516.Position, Position, v517)))
														end
													end

													return SilentAim.OriginalU168(p167, p168)
												end)
												SilentAim.Hooked = true

												return true
											end
										end

										return false
									end,
									UnhookSilentAim = function()
										local SilentAim = t18.SilentAim

										if not SilentAim then
											return
										end

										if SilentAim.HookedFunc and SilentAim.OriginalU168 then
											pcall(setupvalue, SilentAim.HookedFunc, 3, SilentAim.OriginalU168)
										end

										if SilentAim.HookedProjectile and SilentAim.OriginalProjectileNew then
											SilentAim.HookedProjectile.new = SilentAim.OriginalProjectileNew
										end

										SilentAim.Hooked = false
										SilentAim.HookedFunc = nil
										SilentAim.OriginalU168 = nil
										SilentAim.HookedProjectile = nil
										SilentAim.OriginalProjectileNew = nil
									end
								}
								t18.ChopHighlight = t15.CreateDefaultHighlight()
								t18.MineHighlight = t15.CreateDefaultHighlight()
								t18.FlyHighlight = t15.CreateDefaultHighlight()
								task.spawn(t15.OnKicked, function()
									if t18.Unloaded then
										return
									end

									local v524

									for i2 = 1, 4 do
										if v524 then
											v524:ChangeDescription(string.format("You were kicked from this experience!\nAura will automatically rejoin you in %d seconds.", 4 - i2))
										else
											v524 = lib:Notify({
												Title = "Aura | You got kicked",
												Description = string.format("You were kicked from this experience!\nAura will automatically rejoin you in %d seconds.", 4 - i2),
												Time = 3
											})
										end

										task.wait(1)
									end

									t13.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId)
								end)

								if not t18.SupportsRequire then
									t15.AddConnection("SetHotbar", playerData.setHotbar.OnClientEvent:Connect(function(p169)
										t15.Debug("Hotbar updated " .. (t18.Hotbar and "successfully" or "for the first time"))
										t18.Hotbar = p169
									end))
									t15.AddConnection("SetInventory", playerData.setinventory.OnClientEvent:Connect(function(p170)
										local Debug = t15.Debug
										local v527 = t18.Inventory and "successfully"

										Debug("Inventory updated " .. (v527 or "for the first time"))
										t18.Inventory = p170
									end))
								end

								t15.AddConnection("Player Added", t13.Players.PlayerAdded:Connect(function(player)
									table.insert(Options.TeleportToPlayer.Values, player.DisplayName .. " (@" .. player.Name .. ")")
									Options.TeleportToPlayer:BuildDropdownList()
								end))
								t15.AddConnection("Player Removing", t13.Players.PlayerRemoving:Connect(function(player)
									table.remove(Options.TeleportToPlayer.Values, table.find(Options.TeleportToPlayer.Values, player.DisplayName .. " (@" .. player.Name .. ")"))
									Options.TeleportToPlayer:BuildDropdownList()
								end))
								t15.AddConnection("Custom Hit Sound", t13.SoundService.ChildAdded:Connect(function(child)
									if not Toggles.HitSound.Value then
										return
									end

									if child.Name == "HitPlayer" and child:IsA("Sound") then
										child.Volume = 0

										local now2 = tick()

										if now2 - t18.LastSoundPlay >= 0.2 then
											t18.LastSoundPlay = now2
											t15.PlayGameSound(Options.SelectedHitSound.Value)
										end
									end
								end))
								t15.AddConnection("Late Spawn Screen", LocalPlayer.PlayerGui.Avatar:GetAttributeChangedSignal("visible"):Connect(function()
									if LocalPlayer.Character then
										if LocalPlayer.PlayerGui.Avatar:GetAttribute("visible") then
											t15.HideSpawnUI()
										end
									end
								end))
								t15.AddConnection("Late Main Disable", LocalPlayer.PlayerGui.Main:GetAttributeChangedSignal("enabled"):Connect(function()
									if LocalPlayer.Character then
										if not LocalPlayer.PlayerGui.Main:GetAttribute("enabled") then
											LocalPlayer.PlayerGui.Main:SetAttribute("enabled", true)
										end
									end
								end))
								t15.AddConnection("Fake Character Added", t13.Workspace.Characters.ChildAdded:Connect(function(child)
									if child.Name == LocalPlayer.Name and child:GetAttribute("dontdropitems") then
										child:Destroy()
									end
								end))
								t15.AddConnection("CharacterAdded", LocalPlayer.CharacterAdded:Connect(function(character)
									local Humanoid = character:WaitForChild("Humanoid")
									local HumanoidRootPart = character:WaitForChild("HumanoidRootPart")

									if not Humanoid then
										return
									end

									if t15.IsValidBodyPart(HumanoidRootPart) then
										local v531 = false
										local v532

										if t18.ForceDeathRespawn then
											v532 = t18.DeathPosition + Vector3.new(0, Options.AutoRespawnHeight.Value, 0)
											t18.ForceDeathRespawn = false
										end

										if not v532 then
											if t18.CustomRespawn then
												v532 = t18.CustomRespawn()
												t18.CustomRespawn = nil
											elseif Toggles.DeathRespawn.Value and t18.DeathPosition then
												v532 = t18.DeathPosition + Vector3.new(0, Options.AutoRespawnHeight.Value, 0)
											elseif Toggles.RespawnAtPosition.Value then
												v531 = true
												v532 = t16.Teleports[Options.RespawnPosition.Value]
											elseif Toggles.ChooseSpawnGamepass.Value then
												local Value = LocalPlayer.PlayerGui.Avatar.PickedPosition.Value

												if Value.Magnitude < 100000 then
													v532 = t15.GetGroundPosition(Value + Vector3.new(0, 400, 0), 9)
												end
											end
										end

										if v532 then
											LocalPlayer.PlayerGui.Avatar.transition.Size = UDim2.new(0, 0, 0, 0)

											local now2 = tick()

											task.spawn(function()
												now2 = tick()

												repeat
													task.wait()
													HumanoidRootPart.CFrame = CFrame.new(v532)
													HumanoidRootPart.Velocity = Vector3.zero
												until (v531 and 2.5 or 1) < tick() - now2
											end)
										end

										if t18.IsTeleporting then
											t18.IsTeleporting = false
										end
									end

									if Toggles.Reach.Value then
										t15.ToggleReach(true)
									end

									if Toggles.JumpPower.Value then
										t15.ToggleJumpPower(true, Humanoid)
									end

									if Toggles.NoFallDamage.Value then
										t15.ToggleCharacterScript("fallDamage", false)
									end

									if Toggles.NoSlowdown.Value then
										t15.WalkSpeedChanger(true, 16, Humanoid)
									end

									if Toggles.InfiniteStamina.Value then
										t15.ToggleCharacterScript("stamina", false)
									end

									LocalPlayer.PlayerGui.Avatar.DeathInfo.Visible = false
								end))
								t15.AddConnection("CharacterRemoving", LocalPlayer.CharacterRemoving:Connect(function(character)
									t18.DeathPosition = character:GetPivot().Position
									t18.CameraCFrame = CurrentCamera.CFrame
									t18.HasRespawned = false
									LocalPlayer.PlayerGui.Avatar.transition.Size = UDim2.new(2, 0, 2, 0)
									task.spawn(function()
										if not Toggles.AutoRespawn.Value and not t18.CustomRespawn and not t18.ForceInstantRespawn then
											return
										end

										if t18.ForceInstantRespawn then
											t18.ForceInstantRespawn = false
										else
											task.wait(t18.CustomRespawn and 0 or Options.AutoRespawnDelay.Value)
										end

										t15.Spawn()

										if t18.CameraCFrame then
											CurrentCamera.CFrame = t18.CameraCFrame
											t18.CameraCFrame = nil
										end
									end)
									LocalPlayer.PlayerGui.Avatar.DeathInfo.Visible = true
								end))
								t15.AddConnection("CraftingHelperAdded", LocalPlayer.PlayerGui.Crafting.craftingInfo.container.frame.materials.ChildAdded:Connect(function(child)
									if not child:IsA("ImageLabel") then
										return
									end

									local Name = child.Name
									local v536 = t18.CraftingMaterials[Name]

									if v536 then
										for _, connection in pairs(v536.Connections) do
											connection:Disconnect()
										end

										if v536.Button then
											v536.Button:Destroy()
										end
									end

									local TextButton = Instance.new("TextButton", child)

									TextButton.Size = UDim2.new(1, 0, 1, 0)
									TextButton.BackgroundTransparency = 1
									TextButton.BorderSizePixel = 0
									TextButton.Text = ""

									local t27 = {}

									table.insert(t27, TextButton.MouseButton2Click:Connect(function()
										local v541 = t15.GetItemsCraftingStructure(t18.ItemsIdList[tonumber(Name)].Name)

										if not v541 then
											lib:Notify({
												Title = "Aura | Craft Helper",
												Description = "Failed to find item's recommended building structure",
												Time = 4
											})

											return
										end

										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
										local v543 = v541 ~= true and t15.GetAllInstances(v541, t13.Workspace.placedStructures, function(p171)
											if p171 then
												return (HumanoidRootPart.Position - p171:GetPivot().Position).Magnitude < 15
											end
										end, true)

										if type(v543) == "table" and #v543 <= 0 then
											lib:Notify({
												Title = "Aura | Craft Helper",
												Description = "Failed to find a " .. v541 .. " nearby",
												Time = 4
											})

											return
										end

										t15.Craft(Name, tonumber(LocalPlayer.PlayerGui.Crafting.craftingInfo.container.frame.amount.ContentText) or 1, type(v543) == "table" and v543[1] or true)
									end))
									t18.CraftingMaterials[Name] = {
										Button = TextButton,
										Connections = t27
									}
								end))
								t15.AddConnection("CraftingHelperRemoved", LocalPlayer.PlayerGui.Crafting.craftingInfo.ChildRemoved:Connect(function(child)
									local v544 = t18.CraftingMaterials[child.Name]

									if v544 then
										for _, connection in pairs(v544.Connections) do
											connection:Disconnect()
										end

										if v544.Button then
											v544.Button:Destroy()
										end
									end
								end))
								t15.AddConnection("CurrentCameraChanged", t13.Workspace:GetPropertyChangedSignal("CurrentCamera"):Connect(function()
									t15.Debug("CurrentCamera changed.")
								end))

								local ok5 = pcall(function()
									for _, v in pairs(getconnections(LocalPlayer.Idled)) do
										v:Disable()
									end
								end)

								if not ok5 then
									t15.AddConnection("Anti AFK", LocalPlayer.Idled:Connect(function()
										t13.VirtualUser:CaptureController()
										t13.VirtualUser:ClickButton2(Vector2.new())
									end))
								end

								for _, v in ipairs({
									"Choppable",
									"Mineable"
								}) do
									for _, child in pairs(t13.Workspace.worldResources[v:lower()]:GetChildren()) do
										for _, child2 in pairs(child:GetChildren()) do
											t15.CacheValue(child2, nil, v, child2.Name)
										end
									end
								end

								for _, child in pairs(t13.Workspace.AI_Server:GetChildren()) do
									t15.CacheValue(child, nil, "NPC", child.Name)
								end

								t15.AddConnection("NPC Caching", t13.Workspace.AI_Server.ChildAdded:Connect(function(child)
									t15.CacheValue(child, nil, "NPC", child.Name)
								end))
								t15.AddConnection("NPC Eviction", t13.Workspace.AI_Server.ChildRemoved:Connect(function(child)
									t15.RemoveCachedValue(child, "Value", "NPC", child.Name)
								end))
								t15.AddConnection("Resource Caching", t13.Workspace.worldResources.DescendantAdded:Connect(function(descendant)
									if descendant:IsA("Model") then
										t15.CacheValue(descendant, nil, descendant.Parent.Parent.Name == "choppable" and "Choppable" or "Mineable", descendant.Name)
									end
								end))
								t15.AddConnection("Resource Eviction", t13.Workspace.worldResources.DescendantAdded:Connect(function(descendant)
									if descendant:IsA("Model") then
										t15.RemoveCachedValue(descendant, "Value", descendant.Parent.Parent.Name == "choppable" and "Choppable" or "Mineable", descendant.Name)
									end
								end))

								local v559 = lib:CreateWindow({
									Title = "Aura",
									Footer = "Version: " .. t18.Version,
									CornerRadius = 8,
									Size = UDim2.fromOffset(640, 420),
									Position = UDim2.new(1, -800, 1, -600),
									Center = t18.IsMobile and true or false
								})
								local Player = v559:AddTab("Player", "user")
								local Movement = Player:AddLeftGroupbox("Movement", "footprints")
								local Pickup = Player:AddLeftGroupbox("Pickup", "backpack")
								local Immunity = Player:AddRightGroupbox("Immunity", "shield")
								local Spawning = Player:AddRightGroupbox("Spawning", "bed")

								Movement:AddToggle("Speed", {
									Text = "Speed",
									Default = false,
									Visible = true,
									Callback = function(p172)
										t15.DisableConnection("Speed")

										if p172 then
											t15.AddConnection("Speed", t13.RunService.Heartbeat:Connect(function(dt)
												if t15.GetConnection("Fly") then
													return
												end

												local Humanoid = t15.GetBodyPart("Humanoid")

												if not Humanoid then
													return
												end

												local state = Humanoid:GetState()

												if Humanoid.SeatPart or state == Enum.HumanoidStateType.Climbing then
													return
												end

												if state == Enum.HumanoidStateType.FallingDown then
													Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
												end

												LocalPlayer.Character:TranslateBy(Humanoid.MoveDirection * dt * Options.Speed.Value)
											end))
										end
									end
								}):AddKeyPicker("SpeedKeybind", {
									Default = "X",
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Speed"
								})
								Movement:AddSlider("Speed", {
									Text = "Speed",
									Default = 25,
									Min = 0,
									Max = 25,
									Rounding = 0,
									Compact = true
								})
								Movement:AddToggle("JumpPower", {
									Text = "Jump Power",
									Default = false,
									Visible = true,
									Callback = function(p173)
										t15.ToggleJumpPower(p173)
									end
								}):AddKeyPicker("JumpPowerKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Jump Power"
								})
								Movement:AddSlider("JumpPower", {
									Text = "Jump Power",
									Default = 100,
									Min = 0,
									Max = 200,
									Rounding = 0,
									Compact = true,
									Callback = function(p174)
										if not Toggles.JumpPower.Value then
											return
										end

										local Humanoid = t15.GetBodyPart("Humanoid")

										if not Humanoid then
											return
										end

										Humanoid.JumpPower = p174
									end
								})
								Movement:AddDivider()
								Movement:AddToggle("Fly", {
									Text = "Fly",
									Default = false,
									Visible = true,
									Callback = function(p175)
										t15.DisableConnection("Fly")

										if p175 then
											local vector3 = Vector3.zero

											t15.AddConnection("Fly", t13.RunService.Heartbeat:Connect(function()
												if t18.IsPhantomTargeting then
													return
												end

												local Humanoid = t15.GetBodyPart("Humanoid")
												local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

												if not HumanoidRootPart or not Humanoid then
													return
												end

												if not t18.BodyVelocity or not t18.BodyVelocity.Parent then
													local BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart)

													BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
													BodyVelocity.Velocity = Vector3.zero
													BodyVelocity.P = 1250
													t18.BodyVelocity = BodyVelocity
												end

												if t18.InvisibleFly and not t18.DesyncCamera then
													local Part = Instance.new("Part", workspace)

													Part.Size = Vector3.new(2, 2, 1)
													Part.CanCollide = false
													Part.Anchored = true
													Part.Transparency = 1
													t18.DesyncCamera = Part
												end

												if t18.InvisibleFly then
													if CurrentCamera.CameraSubject ~= t18.DesyncCamera then
														CurrentCamera.CameraSubject = t18.DesyncCamera
													end
												elseif CurrentCamera.CameraSubject ~= Humanoid then
													CurrentCamera.CameraSubject = Humanoid
												end

												if Humanoid.AutoRotate then
													Humanoid.AutoRotate = false
												end

												if not Humanoid.PlatformStand then
													Humanoid.PlatformStand = true
												end

												local LookVector = CurrentCamera.CFrame.LookVector
												local MoveDirection = Humanoid.MoveDirection
												local Magnitude = MoveDirection.Magnitude

												if Magnitude > 0 then
													local v576 = LookVector:Dot(MoveDirection)

													MoveDirection = MoveDirection.Unit * (t18.FlySpeed * Magnitude)

													if v576 ~= 0 then
														MoveDirection += Vector3.new(0, LookVector.Y * (t18.FlySpeed * 1.5), 0) * v576
													end
												end

												local cFrame = CFrame.new(HumanoidRootPart.Position, HumanoidRootPart.Position + Vector3.new(LookVector.X, 0, LookVector.Z).Unit)
												local n18 = 0

												if not t13.UserInputService:GetFocusedTextBox() then
													if t13.UserInputService:IsKeyDown(Enum.KeyCode.Space) then
														n18 = t18.FlySpeed
													end

													if t13.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
														n18 = -t18.FlySpeed
													end
												end

												local v579 = MoveDirection + Vector3.new(0, n18, 0)

												if v579.Magnitude > 0 then
													vector3 = v579
												else
													vector3 *= 0.85

													if vector3.Magnitude < 0.1 then
														vector3 = Vector3.zero
													end
												end

												t18.BodyVelocity.Velocity = vector3
												HumanoidRootPart.Velocity = Vector3.zero
												HumanoidRootPart.RotVelocity = Vector3.zero

												if t18.InvisibleFly then
													if not t18.IsNoclipping then
														t15.Noclip(true)
													end

													if not t18.FlyHighlight.Adornee then
														t18.FlyHighlight.Adornee = LocalPlayer.Character
													end

													t18.DesyncCamera.CFrame = cFrame * CFrame.new(0, 2, 0)

													if CurrentCamera.CameraSubject ~= t18.DesyncCamera then
														CurrentCamera.CameraSubject = t18.DesyncCamera
													end

													HumanoidRootPart.CFrame = cFrame + Vector3.new(0, 150, 0)
													t13.RunService.RenderStepped:Wait()
												else
													if t18.IsNoclipping then
														t15.Noclip(false)
													end

													if t18.FlyHighlight.Adornee then
														t18.FlyHighlight.Adornee = nil
													end
												end

												HumanoidRootPart.CFrame = cFrame
											end), function()
												local Humanoid = t15.GetBodyPart("Humanoid")

												if t18.FlyHighlight.Adornee then
													t18.FlyHighlight.Adornee = nil
												end

												if t18.IsNoclipping then
													t15.Noclip(false)
												end

												if Humanoid then
													Humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
													Humanoid.PlatformStand = false
													Humanoid.AutoRotate = true

													if CurrentCamera.CameraSubject ~= Humanoid then
														CurrentCamera.CameraSubject = Humanoid
													end
												end

												if t18.BodyVelocity then
													t18.BodyVelocity:Destroy()
													t18.BodyVelocity = nil
												end

												if t18.DesyncCamera then
													t18.DesyncCamera:Destroy()
													t18.DesyncCamera = nil
												end
											end)
										end
									end
								}):AddKeyPicker("FlyKeybind", {
									Default = "G",
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Fly"
								})
								Movement:AddToggle("Invisible", {
									Text = "+ Invisible",
									Default = false,
									Visible = true,
									Tooltip = "[Option for fly] Might have issues",
									Callback = function(p176)
										t18.InvisibleFly = p176
									end
								}):AddColorPicker("InvisibleHighlightColor", {
									Title = "Invisible Highlight Color",
									Default = Color3.fromRGB(207, 160, 255),
									Transparency = 0,
									Callback = function()
										local InvisibleHighlightColor = Options.InvisibleHighlightColor
										local flyHl = t18.FlyHighlight

										if not InvisibleHighlightColor or not flyHl then
											return
										end

										flyHl.FillColor = InvisibleHighlightColor.Value
										flyHl.FillTransparency = InvisibleHighlightColor.Transparency
									end
								}):AddKeyPicker("InvisibleKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Invisible"
								})
								Movement:AddSlider("FlySpeed", {
									Text = "Fly Speed",
									Default = t18.FlySpeed,
									Min = 0,
									Max = 40,
									Rounding = 0,
									Compact = true,
									Callback = function(p177)
										t18.FlySpeed = p177
									end
								})
								Movement:AddDivider()
								Movement:AddToggle("NoSlowdown", {
									Text = "No Slowdown",
									Default = false,
									Visible = true,
									Tooltip = "Does not work with full inventory.",
									Callback = function(p178)
										if not LocalPlayer.Character then
											return
										end

										t15.WalkSpeedChanger(p178, 16)
									end
								})
								Movement:AddToggle("InfiniteStamina", {
									Text = "Infinite Stamina",
									Default = false,
									Visible = true,
									Callback = function(p179)
										if not LocalPlayer.Character then
											return
										end

										local Humanoid = t15.GetBodyPart("Humanoid")

										if Humanoid and not Humanoid:GetStateEnabled(Enum.HumanoidStateType.Jumping) then
											Humanoid:SetStateEnabled(Enum.HumanoidStateType.Jumping, true)
										end

										t15.ToggleCharacterScript("stamina", not p179)
									end
								})
								Pickup:AddToggle("AutoPickup", {
									Text = "Auto Pickup",
									Default = false,
									Visible = true,
									Callback = function(p180)
										t15.DisableConnection("Auto Pickup")

										if p180 then
											local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											local u584 = true

											t15.AddConnection("Auto Pickup", t13.Workspace.droppedItems.ChildAdded:Connect(function(child)
												if Toggles.IgnoreClientItems.Value and child:GetAttribute("from") == LocalPlayer.UserId then
													return
												end

												task.wait(0.15)

												if t15.IsValidBodyPart(HumanoidRootPart) then
													if isnetworkowner(child) then
														child.CFrame = CFrame.new(HumanoidRootPart.Position) - Vector3.new(0, 2, 0)
													end

													if (HumanoidRootPart.Position - child.Position).Magnitude < Options.PickupDistance.Value then
														t13.ReplicatedStorage.remoteInterface.inventory.pickupItem:FireServer(child)
													end
												end
											end), function()
												u584 = false
											end)

											while u584 do
												task.wait(0.15)

												if t15.IsValidBodyPart(HumanoidRootPart) then
													for _, child in pairs(t13.Workspace.droppedItems:GetChildren()) do
														if child and (not Toggles.IgnoreClientItems.Value or child:GetAttribute("from") ~= LocalPlayer.UserId) then
															task.spawn(function()
																if isnetworkowner(child) then
																	child.CFrame = CFrame.new(HumanoidRootPart.Position) - Vector3.new(0, 2, 0)
																end

																if (HumanoidRootPart.Position - child.Position).Magnitude < Options.PickupDistance.Value then
																	t13.ReplicatedStorage.remoteInterface.inventory.pickupItem:FireServer(child)
																end
															end)
														end
													end
												else
													HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
												end
											end
										end
									end
								}):AddKeyPicker("AutoPickupKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Auto Pickup"
								})
								Pickup:AddSlider("PickupDistance", {
									Text = "Max Pickup Distance",
									Default = 20,
									Min = 0,
									Max = 20,
									Rounding = 0,
									Compact = true
								})
								Pickup:AddToggle("IgnoreClientItems", {
									Text = "Ignore Client Items",
									Default = true,
									Visible = true
								})
								Immunity:AddToggle("NoFallDamage", {
									Text = "No Fall Damage",
									Default = false,
									Visible = true,
									Callback = function(p181)
										if not LocalPlayer.Character then
											return
										end

										if not t15.ToggleCharacterScript("fallDamage", not p181) then
											lib:Notify({
												Title = "Aura | No Fall Damage",
												Description = "Failed to toggle no fall damage! Reseting your character might resolve this issue.",
												Time = 4
											})
										end
									end
								})
								Immunity:AddToggle("AntiLava", {
									Text = "Anti Lava",
									Default = false,
									Visible = true,
									Callback = function(p182)
										t15.DisableConnection("Anti Lava")

										if p182 then
											for _, v in pairs(t13.CollectionService:GetTagged("LAVA")) do
												t13.CollectionService:RemoveTag(v, "LAVA")
												t13.CollectionService:AddTag(v, "FAKE_LAVA")
											end

											t15.AddConnection("Anti Lava", t13.CollectionService:GetInstanceAddedSignal("LAVA"):Connect(function(p183)
												t13.CollectionService:RemoveTag(p183, "LAVA")
												t13.CollectionService:AddTag(p183, "FAKE_LAVA")
											end), function()
												for _, v in pairs(t13.CollectionService:GetTagged("FAKE_LAVA")) do
													t13.CollectionService:RemoveTag(v, "FAKE_LAVA")
													t13.CollectionService:AddTag(v, "LAVA")
												end
											end)
										end
									end
								})
								Immunity:AddToggle("AntiFire", {
									Text = "Anti Fire",
									Default = false,
									Visible = true,
									Callback = function(p184)
										t15.DisableConnection("Anti Fire")

										if p184 then
											for _, v in pairs(t13.CollectionService:GetTagged("FIRE")) do
												t13.CollectionService:RemoveTag(v, "FIRE")
												t13.CollectionService:AddTag(v, "FAKE_FIRE")
											end

											t15.AddConnection("Anti Fire", t13.CollectionService:GetInstanceAddedSignal("FIRE"):Connect(function(p185)
												t13.CollectionService:RemoveTag(p185, "FIRE")
												t13.CollectionService:AddTag(p185, "FAKE_FIRE")
											end), function()
												for _, v in pairs(t13.CollectionService:GetTagged("FAKE_FIRE")) do
													t13.CollectionService:RemoveTag(v, "FAKE_FIRE")
													t13.CollectionService:AddTag(v, "FIRE")
												end
											end)
										end
									end
								})
								Immunity:AddDivider()
								Immunity:AddToggle("AutoEat", {
									Text = "Auto Eat",
									Default = false,
									Visible = true,
									Callback = function(p186)
										t18.AutoEat = p186

										if p186 then
											while t18.AutoEat do
												task.wait(0.1)

												if t18.Unloaded then
													break
												end

												local Humanoid = t15.GetBodyPart("Humanoid")

												if Humanoid then
													local v596 = math.round(Humanoid.Health / Humanoid.MaxHealth * 100)
													local instantHealth

													if t18.AutoEatHealth and v596 < Options.HealthThreshold.Value then
														instantHealth = t15.GetBestInventoryItem("instantHealth")
													elseif t18.AutoEatHunger and t15.GetHunger() < Options.HungerThreshold.Value then
														instantHealth = t15.GetBestInventoryItem("food")
													end

													if instantHealth then
														t13.ReplicatedStorage.remoteInterface.interactions.eat:FireServer(instantHealth)
													end
												end
											end
										end
									end
								})
								Immunity:AddToggle("AutoEatHunger", {
									Text = "+ Hunger",
									Default = t18.AutoEatHunger,
									Visible = true,
									Callback = function(p187)
										t18.AutoEatHunger = p187
									end
								})
								Immunity:AddSlider("HungerThreshold", {
									Text = "Hunger Threshold",
									Default = t18.HungerThreshold,
									Min = 0,
									Max = t18.MaxHunger,
									Rounding = 0,
									Compact = true
								})
								Immunity:AddToggle("AutoEatHealth", {
									Text = "+ Health",
									Default = t18.AutoEatHunger,
									Visible = true,
									Callback = function(p188)
										t18.AutoEatHealth = p188
									end
								})
								Immunity:AddSlider("HealthThreshold", {
									Text = "Health Threshold",
									Default = t18.HealthThreshold,
									Suffix = "%",
									Min = 0,
									Max = 100,
									Rounding = 0,
									Compact = true
								})
								Spawning:AddToggle("AutoRespawn", {
									Text = "Auto Respawn",
									Default = false,
									Visible = true,
									Callback = function(p189)
										if p189 then
											if not LocalPlayer.Character then
												t15.Spawn()
											end

											while Toggles.AutoRespawn.Value do
												task.wait(0.1)

												if t18.Unloaded then
													break
												end

												if t18.HasRespawned and not LocalPlayer.Character then
													t15.Spawn()
												elseif not t15.HasSpawned() then
													t15.HideSpawnUI()
												end
											end
										end
									end
								})
								Spawning:AddSlider("AutoRespawnDelay", {
									Text = "Respawn Delay",
									Default = 2,
									Min = 0,
									Max = 25,
									Rounding = 0,
									Compact = true
								})
								Spawning:AddSlider("AutoRespawnHeight", {
									Text = "Respawn Height",
									Default = 3,
									Min = 0,
									Max = 30,
									Rounding = 0,
									Compact = true
								})
								Spawning:AddDivider()
								Spawning:AddToggle("ChooseSpawnGamepass", {
									Text = "Choose Spawn Gamepass",
									Default = false,
									Visible = true,
									Tooltip = "Not permanent",
									DisabledTooltip = "You already own this gamepass",
									Disabled = t18.PickSpawnPosition,
									Callback = function(p190)
										LocalPlayer:SetAttribute("PickSpawnPosition", p190)
									end
								})
								Spawning:AddToggle("DeathRespawn", {
									Text = "Death Respawn",
									Default = false,
									Visible = true,
									Callback = function(p191)
										if p191 then
											if Toggles.RespawnAtPosition.Value then
												Toggles.RespawnAtPosition:SetValue(false)
											end
										end
									end
								})
								Spawning:AddToggle("RespawnAtPosition", {
									Text = "Respawn At Position",
									Default = false,
									Visible = true,
									Callback = function(p192)
										if p192 and Toggles.DeathRespawn.Value then
											Toggles.DeathRespawn:SetValue(false)
										end
									end
								})
								Spawning:AddDropdown("RespawnPosition", {
									Text = "Respawn Position",
									Values = t15.Indexify(t16.Teleports),
									Default = "Desert"
								})
								Spawning:AddButton({
									Text = "Reset",
									DoubleClick = true,
									Func = function()
										if not LocalPlayer.Character then
											lib:Notify({
												Title = "Aura | Reset Character",
												Description = "You are not alive and can not reset",
												Time = 3
											})

											return
										end

										if LocalPlayer:GetAttribute("inCombat") then
											lib:Notify({
												Title = "Aura | Reset Character",
												Description = "You can not safely reset your character while in combat",
												Time = 3
											})

											return
										end

										t13.ReplicatedStorage.remoteInterface.character.reset:InvokeServer()
									end
								}):AddButton({
									Text = "Combat Reset",
									DoubleClick = true,
									Func = function()
										if not LocalPlayer.Character then
											lib:Notify({
												Title = "Aura | Reset Character",
												Description = "You are not alive and can not reset",
												Time = 3
											})

											return
										end

										if not LocalPlayer:GetAttribute("inCombat") then
											local meleeDamage = t15.GetBestHotbarSlot("meleeDamage", false)

											if meleeDamage then
												local now2 = tick()

												t15.MeleePlayer(LocalPlayer, meleeDamage)

												while true do
													task.wait()

													if LocalPlayer:GetAttribute("inCombat") then
														break
													elseif tick() - now2 > 2 then
														break
													end
												end
											end
										end

										t13.ReplicatedStorage.remoteInterface.character.reset:InvokeServer()
									end
								})

								local Auras = v559:AddTab("Auras", "sword")
								local v601 = Auras:AddLeftGroupbox("Kill Aura", "sword")
								local v602 = Auras:AddLeftGroupbox("NPC Aura", "cat")
								local Legit = Auras:AddRightGroupbox("Legit", "badge-check")
								local v604 = Auras:AddRightGroupbox("Silent Aim", "target")
								local v605 = Auras:AddRightGroupbox("Chop Aura", "tree-palm")
								local v606 = Auras:AddRightGroupbox("Mine Aura", "pickaxe")

								v601:AddToggle("KillAura", {
									Text = "Kill Aura",
									Default = false,
									Visible = true,
									Callback = function(p193)
										if p193 then
											local n19 = 0

											while Toggles.KillAura.Value do
												task.wait()

												if t18.Unloaded then
													break
												end

												if not t15.GetConnection("Phantom Target") then
													local v608, v609 = t15.GetClosestPlayer({
														TeamCheck = Toggles.TeamCheck.Value,
														AllyCheck = Toggles.AllyCheck.Value
													})

													if v608 and not (v609 > 15) then
														if Toggles.PhantomMode.Value then
															t15.PhantomTarget(v608)
															task.wait(0.5)
														elseif tick() - n19 > 0.2 then
															t15.MeleePlayer(v608)
															n19 = tick()
														end
													end
												end
											end

											if t18.IsNoclipping then
												t15.Noclip(false)
											end

											t15.DisableConnection("Phantom Target")
										end
									end
								}):AddKeyPicker("KillAuraKeybind", {
									Default = "L",
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Kill Aura"
								})
								v601:AddDivider()
								v601:AddToggle("PhantomMode", {
									Text = "+ Phantom Mode",
									Default = false,
									Visible = true,
									Tooltip = "Press R to manually hit",
									Callback = function(p194)
										if not p194 then
											t15.DisableConnection("Phantom Target")
										end
									end
								}):AddKeyPicker("PhantomModeKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Phantom Mode"
								})
								v601:AddToggle("AutoPhantomHit", {
									Text = "+ Auto Phantom Hit",
									Default = false,
									Visible = true
								}):AddKeyPicker("AutoPhantomHitKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Auto Phantom Hit"
								})
								v601:AddToggle("PhantomSpectate", {
									Text = "+ Phantom Spectate",
									Default = false,
									Visible = true
								})
								v601:AddSlider("PhantomOffset", {
									Text = "Phantom Mode Offset",
									Default = 12,
									Min = 0,
									Max = 13,
									Rounding = 0,
									Compact = true
								})
								v601:AddDivider()
								v601:AddToggle("TeamCheck", {
									Text = "+ Team Check",
									Default = true,
									Visible = true
								})
								v601:AddToggle("AllyCheck", {
									Text = "+ Ally Check",
									Default = true,
									Visible = true
								})
								v601:AddDivider()
								v601:AddButton({
									Text = "Enter Combat Mode",
									Func = function()
										if LocalPlayer:GetAttribute("inCombat") then
											lib:Notify({
												Title = "Aura | Combat Mode",
												Description = "You are already in combat.",
												Time = 3
											})

											return
										end

										local meleeDamage = t15.GetBestHotbarSlot("meleeDamage", false)

										if meleeDamage then
											t15.MeleePlayer(LocalPlayer, meleeDamage)
										else
											lib:Notify({
												Title = "Aura | Combat Mode",
												Description = "You have to equip a weapon.",
												Time = 3
											})
										end
									end
								})
								v602:AddToggle("NPCAura", {
									Text = "NPC Aura",
									Default = false,
									Visible = true,
									Callback = function(p195)
										if p195 then
											while Toggles.NPCAura.Value do
												task.wait(0.25)

												if t18.Unloaded then
													break
												end

												if LocalPlayer.Character then
													local meleeDamage = t15.GetBestHotbarSlot("meleeDamage")

													if meleeDamage then
														local npc, v613 = t15.GetClosestCachedValue("NPC", nil, Toggles.IgnoreSelfTamed.Value and function(p196)
															return p196:GetAttribute("TamedBy") ~= LocalPlayer.UserId
														end)

														if npc and npc.PrimaryPart and v613 <= Options.NPCAuraDistance.Value then
															t15.MeleeAI(npc, meleeDamage)
														end
													end
												end
											end
										end
									end
								}):AddKeyPicker("NPCAuraKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "NPC Aura"
								})
								v602:AddSlider("NPCAuraDistance", {
									Text = "NPC Aura Distance",
									Default = 25,
									Min = 0,
									Max = 25,
									Rounding = 0,
									Compact = true
								})
								v602:AddToggle("IgnoreSelfTamed", {
									Text = "Ignore Self Tamed",
									Default = false,
									Visible = true
								})
								v602:AddToggle("DisableHurtboxes", {
									Text = "Disable Hurtboxes",
									Default = false,
									Visible = true,
									Tooltip = "Makes bosses not able to hit you",
									Callback = function(p197)
										if p197 then
											local hurtByAIAttack = t13.ReplicatedStorage.remoteInterface.character.hurtByAIAttack
											local clone = hurtByAIAttack:Clone()

											clone.Parent = hurtByAIAttack.Parent
											hurtByAIAttack.Parent = nil

											while true do
												task.wait(0.1)

												if Toggles.DisableHurtboxes.Value then
													if t18.Unloaded then
														break
													end
												else
													break
												end
											end

											hurtByAIAttack.Parent = clone.Parent
											clone:Destroy()
										end
									end
								})
								Legit:AddToggle("Reach", {
									Text = "Reach",
									Default = false,
									Visible = true,
									Callback = function(p198)
										t15.ToggleReach(p198)
									end
								}):AddKeyPicker("ReachKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Reach"
								})
								Legit:AddSlider("ReachDistance", {
									Text = "Reach Range",
									Default = 20,
									Min = 0,
									Max = 20,
									Rounding = 0,
									Compact = true
								})

								local t28 = {
									Type = "Toggle",
									Value = true
								}

								if type(getgc) ~= "function" or type(getupvalues) ~= "function" or type(setupvalue) ~= "function" then
									t28.Value = false
								end

								v604:AddToggle("SilentAim", {
									Text = "Silent Aim",
									Default = false,
									Disabled = not t28.Value,
									Visible = true,
									DisabledTooltip = not t28.Value and "Silent Aim is not supported on your executor" or nil,
									Callback = function(p199)
										if p199 then
											t15.HookSilentAim()
										end
									end
								}):AddKeyPicker("SilentAimKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Silent Aim"
								})

								local v617 = v604:AddDependencyBox()

								v617:SetupDependencies({ {
									t28,
									true
								} })
								v617:AddDropdown("SilentAimMode", {
									Text = "Mode",
									Values = {
										"FOV",
										"RAGE"
									},
									Default = "RAGE"
								})
								v617:AddDropdown("SilentAimPart", {
									Text = "Target Part",
									Values = {
										"HumanoidRootPart",
										"Head",
										"UpperTorso",
										"Torso"
									},
									Default = "HumanoidRootPart"
								})
								v617:AddToggle("SilentAimPredict", {
									Text = "Prediction",
									Default = true,
									Visible = true
								})
								v617:AddToggle("SilentAimWallbang", {
									Text = "Terrain Wallbang",
									Default = true,
									Visible = true
								})
								v617:AddToggle("FOVCircle", {
									Text = "FOV Circle",
									Default = false,
									Visible = true,
									Callback = function(p200)
										if not t18.FOVCircle then
											local Circle = Drawing.new("Circle")

											Circle.Radius = Options.SilentAimFOV.Value
											Circle.Thickness = 2
											Circle.Position = t13.UserInputService:GetMouseLocation()
											Circle.Visible = false

											local FOVCircleColor = Options.FOVCircleColor

											Circle.Color = FOVCircleColor.Value
											Circle.Transparency = 1 - FOVCircleColor.Transparency
											t18.FOVCircle = Circle
										end

										if not p200 then
											return t15.DisableConnection("FOVCircle")
										end

										t18.FOVCircle.Visible = true
										t15.AddConnection("FOVCircle", t13.RunService.RenderStepped:Connect(function()
											if not Toggles.FOVCircle.Value or not t18.FOVCircle then
												return
											end

											t18.FOVCircle.Position = t13.UserInputService:GetMouseLocation()
											t18.FOVCircle.Radius = Options.SilentAimFOV.Value
										end), function()
											if t18.FOVCircle then
												t18.FOVCircle.Visible = false
											end
										end)

										return nil
									end
								}):AddColorPicker("FOVCircleColor", {
									Title = "Circle Color",
									Default = Color3.fromRGB(219, 68, 103),
									Transparency = 0,
									Callback = function()
										if t18.FOVCircle then
											local FOVCircleColor = Options.FOVCircleColor

											t18.FOVCircle.Color = FOVCircleColor.Value
											t18.FOVCircle.Transparency = 1 - FOVCircleColor.Transparency
										end
									end
								})
								v617:AddSlider("SilentAimFOV", {
									Text = "Field of View",
									Default = 150,
									Min = 20,
									Max = 500,
									Rounding = 0,
									Compact = true,
									Callback = function(p201)
										if t18.FOVCircle then
											t18.FOVCircle.Radius = p201
										end
									end
								})
								task.spawn(function()
									while true do
										if not t18.Unloaded then
											if t18.SilentAim.Hooked then
												break
											end

											if not t15.HookSilentAim() then
												task.wait(1)

												continue
											end

											break
										end

										break
									end
								end)
								v605:AddToggle("ChopAura", {
									Text = "Chop Aura",
									Default = false,
									Visible = true,
									Callback = function(p202)
										if p202 then
											while Toggles.ChopAura.Value do
												task.wait(0.25)

												if t18.Unloaded then
													break
												end

												if LocalPlayer.Character then
													local axeStrength = t15.GetBestHotbarSlot("axeStrength")

													if axeStrength then
														local Choppable, v623 = t15.GetClosestCachedValue("Choppable")

														if Choppable and v623 <= Options.ChopAuraDistance.Value then
															if Toggles.HighlightChoppable.Value and t18.ChopHighlight.Adornee ~= Choppable then
																t18.ChopHighlight.Adornee = Choppable
															end

															t15.Chop(Choppable, axeStrength)
														elseif t18.ChopHighlight.Adornee then
															t18.ChopHighlight.Adornee = nil
														end
													end
												end
											end
										end
									end
								}):AddKeyPicker("ChopAuraKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Chop Aura"
								})
								v605:AddSlider("ChopAuraDistance", {
									Text = "Chop Aura Distance",
									Default = 40,
									Min = 0,
									Max = 40,
									Rounding = 0,
									Compact = true
								})
								v605:AddToggle("HighlightChoppable", {
									Text = "+ Highlight Choppable",
									Default = false,
									Visible = true,
									Callback = function(p203)
										if not p203 then
											t18.ChopHighlight.Adornee = nil
										end
									end
								}):AddColorPicker("HighlightChoppableColor", {
									Title = "Choppable Highlight Color",
									Default = Color3.fromRGB(207, 160, 255),
									Transparency = 0,
									Callback = function()
										local HighlightChoppableColor = Options.HighlightChoppableColor
										local chopHl = t18.ChopHighlight

										if not HighlightChoppableColor or not chopHl then
											return
										end

										chopHl.FillColor = HighlightChoppableColor.Value
										chopHl.FillTransparency = HighlightChoppableColor.Transparency
									end
								})
								v606:AddToggle("MineAura", {
									Text = "Mine Aura",
									Default = false,
									Visible = true,
									Callback = function(p204)
										if p204 then
											while Toggles.MineAura.Value do
												task.wait(0.25)

												if t18.Unloaded then
													break
												end

												if LocalPlayer.Character then
													local pickaxeStrength = t15.GetBestHotbarSlot("pickaxeStrength")

													if pickaxeStrength then
														local Mineable, v627 = t15.GetClosestCachedValue("Mineable")

														if Mineable and v627 <= Options.MineAuraDistance.Value then
															if Toggles.HighlightMineable.Value and t18.MineHighlight.Adornee ~= Mineable then
																t18.MineHighlight.Adornee = Mineable
															end

															t15.Mine(Mineable, pickaxeStrength)
														elseif t18.MineHighlight.Adornee then
															t18.MineHighlight.Adornee = nil
														end
													end
												end
											end
										end
									end
								}):AddKeyPicker("MineAuraKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Mine Aura"
								})
								v606:AddSlider("MineAuraDistance", {
									Text = "Mine Aura Distance",
									Default = 30,
									Min = 0,
									Max = 30,
									Rounding = 0,
									Compact = true
								})
								v606:AddToggle("HighlightMineable", {
									Text = "+ Highlight Mineable",
									Default = false,
									Visible = true,
									Callback = function(p205)
										if not p205 then
											t18.MineHighlight.Adornee = nil
										end
									end
								}):AddColorPicker("HighlightMineableColor", {
									Title = "Mineable Highlight Color",
									Default = Color3.fromRGB(207, 160, 255),
									Transparency = 0,
									Callback = function()
										local HighlightMineableColor = Options.HighlightMineableColor
										local mineHl = t18.MineHighlight

										if not HighlightMineableColor or not mineHl then
											return
										end

										mineHl.FillColor = HighlightMineableColor.Value
										mineHl.FillTransparency = HighlightMineableColor.Transparency
									end
								})

								local Farming = v559:AddTab("Farming", "repeat")
								local Mineables = Farming:AddLeftGroupbox("Mineables", "pickaxe")
								local Choppables = Farming:AddRightGroupbox("Choppables", "axe")
								local Bosses = Farming:AddLeftGroupbox("Bosses", "angry")
								local Settings = Farming:AddRightGroupbox("Settings", "settings")
								local v634 = Mineables:AddLabel("> N/A ores left")

								Mineables:AddDivider()
								Mineables:AddToggle("AutofarmOres", {
									Text = "Autofarm Ores",
									Default = false,
									Visible = true,
									Callback = function(p206)
										if p206 then
											if Toggles.AutofarmChoppables.Value then
												Toggles.AutofarmChoppables:SetValue(false)
											end

											task.wait(0.15)

											local GetAllInstances = t15.GetAllInstances
											local Indexify = t15.Indexify
											local v637 = GetAllInstances(Indexify(Options.SelectedOres.Value or Options.SelectedOres.Default), t13.Workspace.worldResources.mineable)
											local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											local Position = HumanoidRootPart and HumanoidRootPart.Position or nil
											local u640 = true
											local t29 = {}

											for k, v in pairs({
												MineAura = false,
												AutoPickup = true,
												AutoRespawn = true
											}) do
												local v644 = Toggles[k]

												t29[k] = {
													Old = v644.Value,
													Suggested = v
												}

												if v644.Value ~= v then
													task.spawn(function()
														v644:SetValue(v)
													end)
												end
											end

											t15.AddConnection("Swim Sound Disable", t13.SoundService.ChildAdded:Connect(function(child)
												if child.Name == "Enter Water" then
													child.Volume = 0
												end
											end))
											t15.AddConnection("Farm Safety", t13.RunService.Heartbeat:Connect(function()
												if t15.IsValidBodyPart(HumanoidRootPart) then
													return
												end

												HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											end), function()
												u640 = false
												t15.DisableConnection("Swim Sound Disable")

												if t18.IsNoclipping then
													t15.Noclip(false)
												end

												if not t18.Unloaded then
													v634:SetText("> " .. #v637 .. " ores left")

													for k, v in pairs(t29) do
														local v647 = Toggles[k]

														if v647.Value ~= v.Old then
															v647:SetValue(v.Old)
														end
													end
												end
											end)

											local now2 = tick()
											local n20 = 0
											local Position2

											while u640 do
												task.wait()

												if LocalPlayer.Character and HumanoidRootPart then
													local v651 = t15.Indexify(Options.SelectedOres.Value or Options.SelectedOres.Default)
													local now3 = tick()

													if now3 - now2 > 5 then
														v637 = t15.GetAllInstances(v651, t13.Workspace.worldResources.mineable)
														now2 = now3
													end

													local v653, v654, v655 = t15.GetClosestInstance(v637, function(p207, p208)
														local v656 = p208.Y > -10000

														if v656 then
															v656 = (p207:GetAttribute("health") or 0) > 0
														end

														return v656
													end)

													if v655 then
														v634:SetText("> " .. v655 .. " ores left")
													end

													if v653 then
														t15.Debug("Found " .. tostring(v653))

														if not t18.IsNoclipping then
															t15.Noclip(true)
														end

														local Position3 = v653:GetAttribute("cf").Position

														now2 = now3

														local v658, now4, n21, attribute, now5, now6, BodyVelocity, attribute2, Value, u667, now7

														if v654 < 25 then
															t15.Debug("Teleported directly to ore")
															HumanoidRootPart.CFrame = CFrame.new(Position3)

															if not u640 then
																break
															end

															t15.Debug("Autofarm is still running")
															v658 = false
															now4 = tick()
															n21 = 0
															attribute = v653:GetAttribute("health")
															now5 = tick()

															while true do
																task.wait()

																if not Toggles.AutofarmOres.Value then
																	t15.Debug("Autofarm was disabled while in loop")

																	break
																end

																now6 = tick()

																if LocalPlayer.Character and t15.IsValidBodyPart(HumanoidRootPart) then
																	if t18.BodyVelocity and t18.BodyVelocity.Parent then
																		if t18.BodyVelocity.Parent ~= HumanoidRootPart then
																			t18.BodyVelocity.Parent = HumanoidRootPart
																		end
																	else
																		BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart)
																		BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
																		BodyVelocity.Velocity = Vector3.zero
																		BodyVelocity.P = math.huge
																		t18.BodyVelocity = BodyVelocity
																	end

																	attribute2 = v653:GetAttribute("health")
																	now4 = now6

																	if attribute2 ~= attribute then
																		now5 = now6
																		attribute = attribute2
																	end

																	if not (now6 - n21 < 0.3) or not (now6 - now5 > 3) then
																		Value = LocalPlayer.Air.Value

																		if Value <= 10 or v658 and Value < 50 then
																			HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																			HumanoidRootPart.Velocity = Vector3.zero
																			v658 = true
																		else
																			v658 = false
																			HumanoidRootPart.CFrame = CFrame.new(Position3) + Vector3.new(0, 13, 0)
																			t15.Debug("Regularly teleported to the ore")

																			if now6 - n21 > 0.15 then
																				t15.Mine(v653)
																				t15.Debug("Mined the ore")
																				n21 = now6
																			end
																		end

																		if u640 and not (v653:GetAttribute("health") <= 0) then
																			continue
																		end
																	end
																elseif now6 - now4 > 5 then
																	t15.Spawn()

																	break
																else
																	t15.Debug("Failed to find client character or root")

																	if not u640 or v653:GetAttribute("health") <= 0 then
																		break
																	end
																end

																break
															end

															if not u640 or not Toggles.AutofarmOres.Value then
																t15.Debug("Autofarm finished outside of loop")

																break
															end

															t15.Debug("The ore was mined")
															u667 = false
															now7 = tick()
															task.spawn(function()
																task.wait(0.5)

																while true do
																	task.wait()

																	if #t15.GetInstancesWithinRange(t13.Workspace.droppedItems:GetChildren(), Position3, 8) <= 1 then
																		break
																	elseif tick() - now7 > 3 or not Toggles.AutofarmOres.Value or t18.Unloaded then
																		break
																	end
																end

																t15.Debug("Picked up all the items")
																u667 = true
															end)

															repeat
																task.wait()

																if not t15.IsValidBodyPart(HumanoidRootPart) then
																	break
																end

																HumanoidRootPart.CFrame = CFrame.new(Position3) + Vector3.new(0, 4, 0)
																HumanoidRootPart.Velocity = Vector3.zero
															until u667 or tick() - now7 > 3

															t15.Debug("Finished picking up items")

															if t15.IsValidBodyPart(HumanoidRootPart) and HumanoidRootPart.Position.Y < 10 then
																repeat
																	task.wait()

																	if not t15.IsValidBodyPart(HumanoidRootPart) then
																		break
																	end

																	HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																	HumanoidRootPart.Velocity = Vector3.zero
																until LocalPlayer.Air.Value >= 100 or not Toggles.AutofarmOres.Value or t18.Unloaded
															end

															t15.Debug("Completed thread")
														else
															t15.Debug("Respawn teleporting to ore")
															t15.TeleportTo(function()
																return Position3 + Vector3.new(0, 4, 0)
															end, Toggles.ForceTeleport.Value, true)
															task.wait(1)
															HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

															if HumanoidRootPart then
																t15.Debug("Successfully respawn teleported to ore")

																if not u640 then
																	break
																end

																t15.Debug("Autofarm is still running")
																v658 = false
																now4 = tick()
																n21 = 0
																attribute = v653:GetAttribute("health")
																now5 = tick()

																while true do
																	task.wait()

																	if not Toggles.AutofarmOres.Value then
																		t15.Debug("Autofarm was disabled while in loop")

																		break
																	end

																	now6 = tick()

																	if LocalPlayer.Character and t15.IsValidBodyPart(HumanoidRootPart) then
																		if t18.BodyVelocity and t18.BodyVelocity.Parent then
																			if t18.BodyVelocity.Parent ~= HumanoidRootPart then
																				t18.BodyVelocity.Parent = HumanoidRootPart
																			end
																		else
																			BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart)
																			BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
																			BodyVelocity.Velocity = Vector3.zero
																			BodyVelocity.P = math.huge
																			t18.BodyVelocity = BodyVelocity
																		end

																		attribute2 = v653:GetAttribute("health")
																		now4 = now6

																		if attribute2 ~= attribute then
																			now5 = now6
																			attribute = attribute2
																		end

																		if not (now6 - n21 < 0.3) or not (now6 - now5 > 3) then
																			Value = LocalPlayer.Air.Value

																			if Value <= 10 or v658 and Value < 50 then
																				HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																				HumanoidRootPart.Velocity = Vector3.zero
																				v658 = true
																			else
																				v658 = false
																				HumanoidRootPart.CFrame = CFrame.new(Position3) + Vector3.new(0, 13, 0)
																				t15.Debug("Regularly teleported to the ore")

																				if now6 - n21 > 0.15 then
																					t15.Mine(v653)
																					t15.Debug("Mined the ore")
																					n21 = now6
																				end
																			end

																			if u640 and not (v653:GetAttribute("health") <= 0) then
																				continue
																			end
																		end
																	elseif now6 - now4 > 5 then
																		t15.Spawn()

																		break
																	else
																		t15.Debug("Failed to find client character or root")

																		if not u640 or v653:GetAttribute("health") <= 0 then
																			break
																		end
																	end

																	break
																end

																if not u640 or not Toggles.AutofarmOres.Value then
																	t15.Debug("Autofarm finished outside of loop")

																	break
																end

																t15.Debug("The ore was mined")
																u667 = false
																now7 = tick()
																task.spawn(function()
																	task.wait(0.5)

																	while true do
																		task.wait()

																		if #t15.GetInstancesWithinRange(t13.Workspace.droppedItems:GetChildren(), Position3, 8) <= 1 then
																			break
																		elseif tick() - now7 > 3 or not Toggles.AutofarmOres.Value or t18.Unloaded then
																			break
																		end
																	end

																	t15.Debug("Picked up all the items")
																	u667 = true
																end)

																repeat
																	task.wait()

																	if not t15.IsValidBodyPart(HumanoidRootPart) then
																		break
																	end

																	HumanoidRootPart.CFrame = CFrame.new(Position3) + Vector3.new(0, 4, 0)
																	HumanoidRootPart.Velocity = Vector3.zero
																until u667 or tick() - now7 > 3

																t15.Debug("Finished picking up items")

																if t15.IsValidBodyPart(HumanoidRootPart) and HumanoidRootPart.Position.Y < 10 then
																	repeat
																		task.wait()

																		if not t15.IsValidBodyPart(HumanoidRootPart) then
																			break
																		end

																		HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																		HumanoidRootPart.Velocity = Vector3.zero
																	until LocalPlayer.Air.Value >= 100 or not Toggles.AutofarmOres.Value or t18.Unloaded
																end

																t15.Debug("Completed thread")
															else
																t15.Debug("Root was not found after respawn teleporting")
															end
														end
													else
														task.wait(0.5)
														t15.Debug("Failed to find ore")

														if t18.BodyVelocity then
															t18.BodyVelocity:Destroy()
														end

														local now4 = tick()

														if table.find(v651, "Sulfur Vent") and now4 - n20 > 30 then
															Position2 = HumanoidRootPart.Position
															n20 = now4
															t15.TeleportTo(Vector3.new(1678, 23, 2226), Toggles.ForceTeleport.Value, true)
														elseif Position2 and now4 - n20 > 4 then
															t15.TeleportTo(Position2, Toggles.ForceTeleport.Value, true)
															Position2 = nil
														end
													end
												end
											end

											t15.Debug("Autofarm is finished")
											v634:SetText("> N/A ores left")

											if t15.IsValidBodyPart(HumanoidRootPart) and Position and not t18.Unloaded then
												local Magnitude = (HumanoidRootPart.Position - Position).Magnitude

												if Magnitude < 25 then
													HumanoidRootPart.CFrame = CFrame.new(Position)
												elseif Magnitude > 60 and Magnitude > 200 then
													t15.TeleportTo(function()
														return Position
													end, Toggles.ForceTeleport.Value, true)
												end
											end

											if t18.BodyVelocity then
												t18.BodyVelocity:Destroy()
												t18.BodyVelocity = nil
											end
										else
											t15.DisableConnection("Farm Safety")
										end
									end
								})

								local t30 = {}

								for _, child in pairs(t13.Workspace.worldResources:GetChildren()) do
									if child:GetAttribute("resourceType") == "Ore" and not child:GetAttribute("obstacle") and not child:GetAttribute("irregularSpawn") then
										table.insert(t30, child.Name)
									end
								end

								Mineables:AddDropdown("SelectedOres", {
									Text = "Selected Ores",
									Default = { "Gold Vein" },
									Multi = true,
									Values = t15.SortAlphabetically(t30)
								})

								local v674 = Choppables:AddLabel("> N/A choppables left")

								Choppables:AddDivider()
								Choppables:AddToggle("AutofarmChoppables", {
									Text = "Autofarm Choppables",
									Default = false,
									Visible = true,
									Callback = function(p209)
										if p209 then
											if Toggles.AutofarmOres.Value then
												Toggles.AutofarmOres:SetValue(false)
											end

											task.wait(0.15)

											local v675 = t15.GetAllInstances(t15.Indexify(Options.SelectedChoppables.Value or Options.SelectedChoppables.Default), t13.Workspace.worldResources.choppable)
											local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											local Position = HumanoidRootPart and HumanoidRootPart.Position or nil
											local u678 = true
											local t31 = {}

											for k, v in pairs({
												ChopAura = false,
												AutoPickup = true,
												AutoRespawn = true
											}) do
												local v682 = Toggles[k]

												t31[k] = {
													Old = v682.Value,
													Suggested = v
												}

												if v682.Value ~= v then
													task.spawn(function()
														v682:SetValue(v)
													end)
												end
											end

											t15.AddConnection("Farm Safety", t13.RunService.Heartbeat:Connect(function()
												if t15.IsValidBodyPart(HumanoidRootPart) then
													return
												end

												HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											end), function()
												u678 = false

												if not t18.Unloaded then
													v634:SetText("> " .. #v675 .. " choppables left")

													for k, v in pairs(t31) do
														local v685 = Toggles[k]

														if v685.Value ~= v.Old then
															v685:SetValue(v.Old)
														end
													end
												end
											end)

											local now2 = tick()

											while u678 do
												task.wait()

												if LocalPlayer.Character and HumanoidRootPart then
													local now3 = tick()

													if now3 - now2 > 5 then
														v675 = t15.GetAllInstances(t15.Indexify(Options.SelectedChoppables.Value or Options.SelectedChoppables.Default), t13.Workspace.worldResources.choppable)
														now2 = now3
													end

													local v688, v689, v690 = t15.GetClosestInstance(v675, function(p210, p211)
														local v691 = p211.Y > -10000

														if v691 then
															v691 = (p210:GetAttribute("health") or 0) > 0
														end

														return v691
													end)

													if v690 then
														v674:SetText("> " .. v690 .. " choppables left")
													end

													if v688 then
														local Position2 = v688:GetAttribute("cf").Position

														now2 = now3

														local n22, attribute, now4, attribute2, now5, BodyVelocity, u699, now6

														if v689 < 25 then
															HumanoidRootPart.CFrame = CFrame.new(Position2)
															n22 = 0
															attribute = v688:GetAttribute("health")
															now4 = tick()

															while true do
																task.wait()

																if not Toggles.AutofarmChoppables.Value then
																	break
																end

																if not LocalPlayer.Character or not t15.IsValidBodyPart(HumanoidRootPart) then
																	if not u678 or v688:GetAttribute("health") <= 0 then
																		break
																	end
																end

																attribute2 = v688:GetAttribute("health")
																now5 = tick()

																if attribute2 ~= attribute then
																	now4 = now5
																	attribute = attribute2
																end

																if not (now5 - n22 < 0.3) or not (now5 - now4 > 3) then
																	if t18.BodyVelocity and t18.BodyVelocity.Parent then
																		if t18.BodyVelocity.Parent ~= HumanoidRootPart then
																			t18.BodyVelocity.Parent = HumanoidRootPart
																		end
																	else
																		BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart)
																		BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
																		BodyVelocity.Velocity = Vector3.zero
																		BodyVelocity.P = math.huge
																		t18.BodyVelocity = BodyVelocity
																	end

																	HumanoidRootPart.CFrame = CFrame.new(Position2) + Vector3.new(0, 13, 0)

																	if now5 - n22 > 0.15 then
																		t15.Chop(v688)
																		n22 = now5
																	end

																	if u678 and not (v688:GetAttribute("health") <= 0) then
																		continue
																	end
																end

																break
															end

															if not u678 or not Toggles.AutofarmChoppables.Value then
																break
															end

															u699 = false
															now6 = tick()
															task.spawn(function()
																task.wait(0.5)

																while true do
																	task.wait()

																	if #t15.GetInstancesWithinRange(t13.Workspace.droppedItems:GetChildren(), Position2, 8) <= 1 then
																		break
																	elseif tick() - now6 > 3 or not Toggles.AutofarmChoppables.Value or t18.Unloaded then
																		break
																	end
																end

																u699 = true
															end)

															repeat
																task.wait()

																if not t15.IsValidBodyPart(HumanoidRootPart) then
																	break
																end

																HumanoidRootPart.CFrame = CFrame.new(Position2) + Vector3.new(0, 4, 0)
																HumanoidRootPart.Velocity = Vector3.zero
															until u699

															if t15.IsValidBodyPart(HumanoidRootPart) and HumanoidRootPart.Position.Y < 10 then
																repeat
																	task.wait()

																	if not t15.IsValidBodyPart(HumanoidRootPart) then
																		break
																	end

																	HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																	HumanoidRootPart.Velocity = Vector3.zero
																until LocalPlayer.Air.Value >= 100 or not Toggles.AutofarmChoppables.Value or t18.Unloaded
															end
														else
															t15.TeleportTo(function()
																return Position2 + Vector3.new(0, 4, 0)
															end, Toggles.ForceTeleport.Value, true)
															task.wait(1)
															HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

															if HumanoidRootPart then
																n22 = 0
																attribute = v688:GetAttribute("health")
																now4 = tick()

																while true do
																	task.wait()

																	if not Toggles.AutofarmChoppables.Value then
																		break
																	end

																	if not LocalPlayer.Character or not t15.IsValidBodyPart(HumanoidRootPart) then
																		if not u678 or v688:GetAttribute("health") <= 0 then
																			break
																		end
																	end

																	attribute2 = v688:GetAttribute("health")
																	now5 = tick()

																	if attribute2 ~= attribute then
																		now4 = now5
																		attribute = attribute2
																	end

																	if not (now5 - n22 < 0.3) or not (now5 - now4 > 3) then
																		if t18.BodyVelocity and t18.BodyVelocity.Parent then
																			if t18.BodyVelocity.Parent ~= HumanoidRootPart then
																				t18.BodyVelocity.Parent = HumanoidRootPart
																			end
																		else
																			BodyVelocity = Instance.new("BodyVelocity", HumanoidRootPart)
																			BodyVelocity.MaxForce = Vector3.new(1, 1, 1) * math.huge
																			BodyVelocity.Velocity = Vector3.zero
																			BodyVelocity.P = math.huge
																			t18.BodyVelocity = BodyVelocity
																		end

																		HumanoidRootPart.CFrame = CFrame.new(Position2) + Vector3.new(0, 13, 0)

																		if now5 - n22 > 0.15 then
																			t15.Chop(v688)
																			n22 = now5
																		end

																		if u678 and not (v688:GetAttribute("health") <= 0) then
																			continue
																		end
																	end

																	break
																end

																if not u678 or not Toggles.AutofarmChoppables.Value then
																	break
																end

																u699 = false
																now6 = tick()
																task.spawn(function()
																	task.wait(0.5)

																	while true do
																		task.wait()

																		if #t15.GetInstancesWithinRange(t13.Workspace.droppedItems:GetChildren(), Position2, 8) <= 1 then
																			break
																		elseif tick() - now6 > 3 or not Toggles.AutofarmChoppables.Value or t18.Unloaded then
																			break
																		end
																	end

																	u699 = true
																end)

																repeat
																	task.wait()

																	if not t15.IsValidBodyPart(HumanoidRootPart) then
																		break
																	end

																	HumanoidRootPart.CFrame = CFrame.new(Position2) + Vector3.new(0, 4, 0)
																	HumanoidRootPart.Velocity = Vector3.zero
																until u699

																if t15.IsValidBodyPart(HumanoidRootPart) and HumanoidRootPart.Position.Y < 10 then
																	repeat
																		task.wait()

																		if not t15.IsValidBodyPart(HumanoidRootPart) then
																			break
																		end

																		HumanoidRootPart.CFrame = CFrame.new(HumanoidRootPart.Position.X, 150, HumanoidRootPart.Position.Z)
																		HumanoidRootPart.Velocity = Vector3.zero
																	until LocalPlayer.Air.Value >= 100 or not Toggles.AutofarmChoppables.Value or t18.Unloaded
																end
															else
															end
														end
													else
														task.wait(0.5)

														if t18.BodyVelocity then
															t18.BodyVelocity:Destroy()
														end
													end
												end
											end

											v634:SetText("> N/A ores left")

											if t15.IsValidBodyPart(HumanoidRootPart) and Position and not t18.Unloaded then
												local Magnitude = (HumanoidRootPart.Position - Position).Magnitude

												if Magnitude < 25 then
													HumanoidRootPart.CFrame = CFrame.new(Position)
												elseif Magnitude > 60 and Magnitude > 200 then
													t15.TeleportTo(function()
														return Position
													end, Toggles.ForceTeleport.Value, true)
												end
											end

											if t18.BodyVelocity then
												t18.BodyVelocity:Destroy()
												t18.BodyVelocity = nil
											end
										else
											t15.DisableConnection("Farm Safety")
										end
									end
								})

								local t32 = {
									"Tree",
									"Bush"
								}
								local t33 = {}

								for _, child in pairs(t13.Workspace.worldResources:GetChildren()) do
									local attribute = child:GetAttribute("resourceType")

									if attribute and table.find(t32, attribute) and not child:GetAttribute("irregularSpawn") then
										table.insert(t33, child.Name)
									end
								end

								t15.SortAlphabetically(t33)
								Choppables:AddDropdown("SelectedChoppables", {
									Text = "Selected Choppables",
									Default = { t33[1] },
									Multi = true,
									Values = t33
								})
								Bosses:AddToggle("KillBoss", {
									Text = "Kill Boss",
									Default = false,
									Visible = true,
									Callback = function(p212)
										if p212 then
											local Value = Options.SelectedBoss.Value
											local u708 = false
											local u709 = false
											local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
											local Position = HumanoidRootPart and HumanoidRootPart.Position

											if not Position then
												lib:Notify("You are not alive", 3)

												return
											end

											for _, bosse in pairs(t16.Bosses) do
												local v714 = t16.Teleports[bosse]

												if v714 and bosse == Value then
													t15.TeleportTo(v714)
													u708 = true
												end
											end

											local t34 = {}

											for k, v in pairs({
												DisableHurtboxes = true,
												NPCAura = true
											}) do
												local v718 = Toggles[k]

												t34[k] = {
													Old = v718.Value,
													Suggested = v
												}

												if v718.Value ~= v then
													task.spawn(function()
														v718:SetValue(v)
													end)
												end
											end

											local u719 = true
											local now2 = tick()
											local u721
											local t35 = {}

											t35["The Titan"] = {
												{
													Attribute = "State",
													Value = "Stomp",
													Offset = 40
												},
												{
													Attribute = "HighlightColor",
													Value = Color3.fromRGB(17, 73, 255),
													Offset = 40
												}
											}
											pcall(function()
												while true do
													if not Toggles.KillBoss.Value then
														return
													end

													task.wait()

													if t18.Unloaded then
														return
													end

													local now3 = tick()

													u721 = u721 or t13.Workspace.AI_Server:FindFirstChild(Value)

													if not u721 or not u721.PrimaryPart then
														if now3 - now2 > 3 then
															break
														end
													end

													if (u721:GetAttribute("Health") or 0) <= 0 then
														lib:Notify(Value .. " has died", 8)
														u709 = true

														return
													end

													if not t15.IsValidBodyPart(HumanoidRootPart) then
														HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

														continue
													end

													now2 = tick()

													if not (t15.RemoveYAxis(HumanoidRootPart.Position - u721.PrimaryPart.Position).Magnitude <= 20) then
														t15.TeleportTo(function()
															return u721.PrimaryPart.Position
														end, false, true)
														u708 = true

														local exitTo

														while true do
															task.wait()

															if not t18.Unloaded and Toggles.KillBoss.Value then
																if LocalPlayer.Character then
																	exitTo = 1

																	break
																end
															else
																break
															end
														end

														if exitTo == 1 then
															task.wait(1.5)

															continue
														end

														return
													end

													local n23 = 12
													local ipairs_ = ipairs
													local v727 = t35[Value] or {}

													for _, v in ipairs_(v727) do
														if u721:GetAttribute(v.Attribute) == v.Value then
															n23 = v.Offset

															break
														end
													end

													HumanoidRootPart.CFrame = CFrame.new(u721.PrimaryPart.Position) + Vector3.new(0, n23, 0)
													HumanoidRootPart.Velocity = Vector3.zero
												end

												local v730 = t15.GetInstancesWithinRange(t13.Workspace.worldResources.mineable:GetChildren(), nil, 80)

												for _, v in pairs(v730) do
													if t15.IsIrregularSpawn(v) then
														u719 = false

														break
													end
												end

												if u719 then
													lib:Notify(Value .. " has not spawned", 3)
												else
													lib:Notify(Value .. " has died", 8)
												end
											end)

											if not t18.Unloaded then
												if not u709 and u708 and u719 then
													t15.TeleportTo(Position, false, true)
												end

												if HumanoidRootPart then
													HumanoidRootPart.CFrame = HumanoidRootPart.CFrame
													HumanoidRootPart.Velocity = Vector3.zero
												end

												for k, v in pairs(t34) do
													local v735 = Toggles[k]

													if v735.Value ~= v.Old then
														v735:SetValue(v.Old)
													end
												end
											end

											if Toggles.KillBoss.Value then
												Toggles.KillBoss:SetValue(false)
											end
										end
									end
								})
								Bosses:AddDropdown("SelectedBoss", {
									Text = "Selected Boss",
									Default = { "The Samurai" },
									Values = t15.SortAlphabetically(t16.Bosses)
								})
								Settings:AddToggle("ForceTeleport", {
									Text = "Force Teleport",
									Tooltip = "Teleports even if you are in combat",
									Default = false,
									Visible = true
								})

								local Teleports = v559:AddTab("Teleports", "map-pin")
								local Preset = Teleports:AddLeftGroupbox("Preset", "chart-candlestick")
								local Custom = Teleports:AddRightGroupbox("Custom", "sliders-horizontal")
								local Settings2 = Teleports:AddRightGroupbox("Settings", "settings")

								Preset:AddDropdown("TeleportToLocation", {
									Text = "Teleport To Location",
									Values = t15.SortAlphabetically(t15.Indexify(t16.Teleports)),
									Callback = function(p213)
										if not p213 then
											return
										end

										Options.TeleportToLocation:SetValue(nil)
										t15.TeleportTo(t16.Teleports[p213], Toggles.ForceTeleportSetting.Value)
									end
								})

								local t36 = {}

								for _, child in pairs(t13.Players:GetChildren()) do
									table.insert(t36, child.DisplayName .. " (@" .. child.Name .. ")")
								end

								Preset:AddDropdown("TeleportToPlayer", {
									Text = "Teleport To Player",
									Values = t36,
									Callback = function(p214)
										if not p214 then
											return
										end

										local v743 = string.match(p214, "%(@(.-)%)")

										if not v743 then
											return
										end

										local v744 = t13.Players:FindFirstChild(v743)

										Options.TeleportToPlayer:SetValue(nil)

										local HumanoidRootPart = v744 and t15.GetBodyPart("HumanoidRootPart", v744)

										if not HumanoidRootPart then
											lib:Notify({
												Title = "Aura | Teleport",
												Description = v744.DisplayName .. " is not alive",
												Time = 3
											})

											return
										end

										t15.TeleportTo(HumanoidRootPart.Position, Toggles.ForceTeleportSetting.Value)
									end
								})
								Preset:AddDivider()
								Preset:AddButton({
									Text = "Teleport to Death Position",
									Func = function()
										if t18.DeathPosition then
											t15.TeleportTo(t18.DeathPosition, Toggles.ForceTeleportSetting.Value)

											return
										end

										lib:Notify("Failed to find your death position", 3)
									end
								})

								if lib.IsMobile then
									Custom:AddButton({
										Text = "Click Teleport",
										Func = function()
											t15.AddConnection("ClickTeleport", t13.UserInputService.TouchTap:Connect(function(p215, p216)
												if p216 then
													return
												end

												t15.DisableConnection("ClickTeleport")
												t15.DisableConnection("ClickTeleport2")

												local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
												local v747 = p215[1]

												if not HumanoidRootPart or not v747 then
													return
												end

												local v748 = CurrentCamera:ScreenPointToRay(v747.X, v747.Y)
												local raycastParams = RaycastParams.new()

												raycastParams.FilterDescendantsInstances = { LocalPlayer.Character }
												raycastParams.FilterType = Enum.RaycastFilterType.Exclude

												local hit = workspace:Raycast(v748.Origin, v748.Direction * 5000, raycastParams)

												if not hit or not hit.Position then
													return
												end

												if (HumanoidRootPart.Position - hit.Position).Magnitude < 9000 then
													t15.TeleportTo(hit.Position + Vector3.new(0, 2.5, 0), Toggles.ForceTeleportSetting.Value)
												else
													lib:Notify({
														Title = "Aura | Click Teleport",
														Description = "You can not teleport that far",
														Time = 3
													})
												end
											end))
											t15.AddConnection("ClickTeleport2", t13.UserInputService.InputBegan:Connect(function(input, gameProcessed)
												if gameProcessed then
													return
												end

												if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
													t15.DisableConnection("ClickTeleport")
													t15.DisableConnection("ClickTeleport2")

													local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
													local p = mouse.Hit.p

													if not HumanoidRootPart or not p then
														return
													end

													if (HumanoidRootPart.Position - p).Magnitude < 3000 then
														t15.TeleportTo(p + Vector3.new(0, 2.5, 0), Toggles.ForceTeleportSetting.Value)
													else
														lib:Notify({
															Title = "Aura | Click Teleport",
															Description = "You can not teleport that far",
															Time = 3
														})
													end
												end
											end))
										end
									})
								else
									Custom:AddToggle("CtrlTeleport", {
										Text = "Ctrl + Click Teleport",
										Default = false,
										Visible = true,
										Callback = function(p217)
											if p217 then
												t15.AddConnection("CtrlTeleport", t13.UserInputService.InputBegan:Connect(function(input, gameProcessed)
													if gameProcessed then
														return
													end

													if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
														if t13.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
															local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")
															local p = mouse.Hit.p

															if not HumanoidRootPart or not p then
																return
															end

															if (HumanoidRootPart.Position - p).Magnitude < 3000 then
																t15.TeleportTo(p + Vector3.new(0, 2.5, 0), Toggles.ForceTeleportSetting.Value)
															else
																lib:Notify({
																	Title = "Aura | Ctrl Teleport",
																	Description = "You can not teleport that far",
																	Time = 3
																})
															end
														end
													end
												end))
											else
												t15.DisableConnection("CtrlTeleport")
											end
										end
									})
								end

								Custom:AddDivider()
								Custom:AddInput("PositionTeleport", {
									Text = "Vector3 Teleport",
									Finished = true,
									ClearTextOnFocus = false,
									Placeholder = "0, 0, 0",
									Callback = function(p218)
										if p218 then
											if not (#p218 < 5) then
												local parts = p218:gsub(" ", ""):split(",")
												local v756 = tonumber(parts[1])
												local v757 = tonumber(parts[2])
												local v758 = tonumber(parts[3])

												if v756 and v757 and v758 then
													t15.TeleportTo(Vector3.new(v756, v757, v758), Toggles.ForceTeleportSetting.Value)

													return
												end

												lib:Notify({
													Title = "Aura | Teleport",
													Description = "Invalid Vector3 position format",
													Time = 3
												})

												return
											end
										end
									end
								})
								Custom:AddButton({
									Text = "Copy Vector3",
									Func = function()
										local HumanoidRootPart = t15.GetBodyPart("HumanoidRootPart")

										if not HumanoidRootPart then
											lib:Notify("You are not alive", 3)

											return
										end

										if not setclipboard then
											lib:Notify({
												Title = "Aura | Missing Function",
												Description = "Your executor does not support a required function: setclipboard",
												Time = 3
											})

											return
										end

										local Position = HumanoidRootPart.Position

										setclipboard(math.round(Position.X) .. ", " .. math.round(Position.Y) .. ", " .. math.round(Position.Z))
										lib:Notify({
											Title = "Aura | Copy Position",
											Description = "Successfully copied position",
											Time = 3
										})
									end
								})
								Custom:AddDivider()
								Custom:AddInput("TeleportToStructure", {
									Text = "Teleport To Structure",
									Finished = true,
									ClearTextOnFocus = false,
									Placeholder = "Darksteel Forge",
									Callback = function(p219)
										if not p219 or #p219 < 3 then
											return
										end

										local v761 = t15.GetAllInstances(p219, t13.Workspace.placedStructures, function(p220)
											return p220:GetAttribute("health") ~= nil
										end)

										if #v761 <= 0 then
											lib:Notify({
												Title = "Aura | Structure Teleport",
												Description = "Failed to find a structure with the name '" .. p219 .. "'",
												Time = 3
											})

											return
										end

										t15.TeleportTo(v761[math.random(1, #v761)]:GetPivot().Position + Vector3.new(0, 3, 0), Toggles.ForceTeleportSetting.Value)
									end
								})
								Settings2:AddToggle("ForceTeleportSetting", {
									Text = "Force Teleport",
									Tooltip = "Teleports even if you are in combat",
									Default = false,
									Visible = true
								})

								local Players = v559:AddTab("Visuals", "eye"):AddLeftGroupbox("Players", "users")

								Players:AddToggle("PlayerVisuals", {
									Text = "Player Visuals",
									Default = false,
									Callback = function(p221)
										t15.DisableConnection("Player Visuals")

										if p221 then
											local u763 = true
											local t37 = {}

											local function v765(p222)
												if p222.Hidden then
													return
												end

												p222.Hidden = true

												for _, element in pairs(p222.Elements) do
													element.Visible = false
												end
											end
											local function v768(p223, p224)
												local v769 = Drawing.new(p223)

												for k, v in pairs(p224) do
													v769[k] = v
												end

												return v769
											end
											local function v772(p225)
												local t38

												t38 = {
													Elements = {
														Name = v768("Text", {
															Text = p225.Name,
															Color = Options.PlayerNameColor.Value,
															Transparency = 1 - Options.PlayerNameColor.Transparency,
															Outline = true,
															OutlineColor = Color3.new(0, 0, 0),
															Center = true,
															Size = 14
														})
													},
													Disable = function()
														for _, element in pairs(t38.Elements) do
															element:Remove()
														end

														t18.PlayerVisuals[p225.Name] = nil
														t37[p225.Name] = nil
													end,
													Hidden = false
												}
												t18.PlayerVisuals[p225.Name] = t38
											end

											task.spawn(function()
												while u763 do
													for _, child in pairs(t13.Players:GetChildren()) do
														if child ~= LocalPlayer then
															if not t18.PlayerVisuals[child.Name] then
																v772(child)
															end

															t37[child.Name] = {
																Root = t15.GetBodyPart("HumanoidRootPart", child),
																Humanoid = t15.GetBodyPart("Humanoid", child)
															}
														end
													end

													task.wait(0.25)
												end
											end)
											t15.AddConnection("V Player Added", t13.Players.PlayerAdded:Connect(function(player)
												v772(player)
											end))
											t15.AddConnection("V Player Removing", t13.Players.PlayerRemoving:Connect(function(player)
												local v778 = t18.PlayerVisuals[player.Name]

												if v778 then
													v778.Disable()
												end
											end))
											t15.AddConnection("Player Visuals", t13.RunService.Heartbeat:Connect(function()
												for k, v in pairs(t37) do
													if k ~= LocalPlayer.Name then
														local v781 = t18.PlayerVisuals[k]

														if v781 then
															if v.Root and v.Humanoid then
																local v782, v783 = CurrentCamera:WorldToViewportPoint(v.Root.Position)

																if v783 and v782 then
																	v781.Hidden = false

																	if Toggles.ShowPlayerName.Value then
																		local Name = v781.Elements.Name

																		Name.Visible = true
																		Name.Position = Vector2.new(v782.X, v782.Y)
																	else
																		v781.Elements.Name.Visible = false
																	end
																else
																	v765(v781)
																end
															else
																v765(v781)
															end
														end
													end
												end
											end), function()
												u763 = false
												t15.DisableConnection("V Player Removing")
												t15.DisableConnection("V Player Added")

												for _, playerVisual in pairs(t18.PlayerVisuals) do
													playerVisual.Disable()
												end
											end)
										end
									end
								}):AddKeyPicker("PlayerVisuals", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Player Visuals"
								})
								Players:AddToggle("ShowPlayerName", {
									Text = "Player Name",
									Default = false
								}):AddColorPicker("PlayerNameColor", {
									Title = "Player Name Color",
									Default = Color3.new(1, 1, 1),
									Transparency = 0,
									Callback = function()
										local PlayerNameColor = Options.PlayerNameColor

										for _, playerVisual in pairs(t18.PlayerVisuals) do
											playerVisual.Elements.Name.Color = PlayerNameColor.Value
											playerVisual.Elements.Name.Transparency = 1 - PlayerNameColor.Transparency
										end
									end
								})

								local Miscellaneous = v559:AddTab("Miscellaneous", "box")
								local Equipment = Miscellaneous:AddLeftGroupbox("Equipment", "shirt")
								local Avatar = Miscellaneous:AddLeftGroupbox("Avatar", "user")
								local Crafts = Miscellaneous:AddLeftGroupbox("Crafts", "hammer")
								local Environment = Miscellaneous:AddRightGroupbox("Environment", "cloud-moon")
								local Server = Miscellaneous:AddRightGroupbox("Server", "book-dashed")
								local Extra = Miscellaneous:AddRightGroupbox("Extra", "book-dashed")

								Equipment:AddToggle("AutoEquipArmor", {
									Text = "Auto Equip Armor",
									Default = false,
									Callback = function(p226)
										if p226 then
											while Toggles.AutoEquipArmor.Value do
												task.wait()

												if t18.Unloaded then
													break
												end

												local t39 = {
													t15.GetBestInventoryItem("defense", "Helmet"),
													t15.GetBestInventoryItem("defense", "Shirt"),
													t15.GetBestInventoryItem("defense", "Pants"),
													t15.GetBestInventoryItem("defense", "Backpack"),
													(t15.GetBestInventoryItem("defense", "Shield"))
												}
												local v798 = t15.GetEquippedClothing()

												for k, v in pairs(t39) do
													if v and v798[tonumber(k)] ~= v then
														task.spawn(function()
															t13.ReplicatedStorage.remoteInterface.inventory.equipClothing:InvokeServer("inventory", k, v)
														end)
													end
												end

												task.wait(0.5)
											end

											if not t18.Unloaded and Toggles.UnequipOnDisable.Value then
												for i2 = 1, 5 do
													if i2 ~= 4 then
														task.spawn(function()
															t13.ReplicatedStorage.remoteInterface.inventory.equipClothing:InvokeServer("inventory", i2, -1)
														end)
													end
												end
											end
										end
									end
								}):AddKeyPicker("AutoEquipArmorKeybind", {
									Default = nil,
									SyncToggleState = true,
									Mode = "Toggle",
									Text = "Auto Equip Armor"
								})
								Equipment:AddToggle("UnequipOnDisable", {
									Text = "+ Unequip On Disable",
									Tooltip = "Unequips your armor when disabling Auto Equip Armor. Used for faking",
									Default = false
								})
								Avatar:AddToggle("Hide Helmet", {
									Text = "Hide Helmet",
									Default = false,
									Callback = function(p227)
										t13.ReplicatedStorage.remoteInterface.character.setHelmetHidden:InvokeServer(p227)
									end
								})
								Avatar:AddToggle("Hide Hair", {
									Text = "Hide Hair",
									Default = false,
									Callback = function(p228)
										t13.ReplicatedStorage.remoteInterface.character.setHairHidden:InvokeServer(p228)
									end
								})

								for _, craft in ipairs(t18.Crafts) do
									Crafts:AddButton({
										Text = "Craft " .. craft.Name,
										Func = function()
											local t40 = {}

											for _, item in ipairs(craft.Items) do
												table.insert(t40, type(item) == "function" and item() or item)
											end

											local v807 = t15.CraftMultipleItems(t40)

											if v807 == true then
												lib:Notify({
													Title = "Aura | Crafting",
													Description = "Successfully crafted " .. craft.Name,
													Time = 3
												})
											else
												lib:Notify({
													Title = "Aura | Crafting",
													Description = "Failed to craft " .. craft.Name .. ". " .. tostring(v807),
													Time = 5
												})
											end
										end
									})
								end

								Crafts:AddDivider()
								Crafts:AddToggle("UseSpear", {
									Text = "Use Spear",
									Default = false,
									Tooltip = "Crafts spear instead of sword if available"
								})
								Environment:AddToggle("AlwaysDay", {
									Text = "Always Day",
									Default = false,
									Callback = function(p229)
										t15.DisableConnection("Always Day")

										if p229 then
											t15.AddConnection("Always Day", t13.Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
												t13.Lighting.ClockTime = 12
											end), function()
												local Value = t13.Lighting.day.Value

												t13.Lighting.day.Value = Value
												LocalPlayer.PlayerScripts.dayNightEffects.Disabled = false
												task.wait(0.1)
												t13.ReplicatedStorage.game.TimeOfDay.dayToNightLength.Value = 15
												t13.ReplicatedStorage.game.TimeOfDay.nightToDayLength.Value = 15

												if not Value then
													t13.Lighting.ClockTime = 23.9
												end

												LocalPlayer.PlayerScripts.dayNightEffects.Disabled = true
												LocalPlayer.PlayerScripts.dayNightEffects.Disabled = false
											end)
											LocalPlayer.PlayerScripts.dayNightEffects.Disabled = true
											t13.ReplicatedStorage.game.TimeOfDay.dayToNightLength.Value = 0.0001
											t13.ReplicatedStorage.game.TimeOfDay.nightToDayLength.Value = 0.0001
											t13.Lighting.lightingDay.Value = true
											t13.Lighting.ClockTime = 12
										end
									end
								})
								Server:AddButton({
									Text = "Serverhop",
									Func = function()
										if Toggles.LoadAuraServerhop.Value and type(queue_on_teleport) == "function" then
											queue_on_teleport(([[
												if not game:IsLoaded() then
													game.Loaded:Wait()
												end
												loadstring(game:HttpGet("https://raw.githubusercontent.com/GOAT218/aura-assets/main/Aura.lua?cb=" .. os.time()))()
											]]))
										end

										local v809 = t15.Serverhop()

										if type(v809) == "string" then
											lib:Notify({
												Title = "Aura | Serverhop",
												Description = v809,
												Time = 5
											})
										end
									end
								})
								Server:AddButton({
									Text = "Rejoin",
									Func = function()
										if Toggles.LoadAuraServerhop.Value and type(queue_on_teleport) == "function" then
											queue_on_teleport(([[
												if not game:IsLoaded() then
													game.Loaded:Wait()
												end
												loadstring(game:HttpGet("https://raw.githubusercontent.com/GOAT218/aura-assets/main/Aura.lua?cb=" .. os.time()))()
											]]))
										end

										t13.TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId)
									end
								})
								Server:AddDivider()

								if type(queue_on_teleport) == "function" then
									Server:AddToggle("LoadAuraServerhop", {
										Text = "Auto Load Aura",
										Defualt = false
									})
								else
									Toggles.LoadAuraServerhop = {
										Value = false
									}
								end

								Server:AddButton({
									Text = "Clear Server History",
									Tooltip = "This clears the history, making you able to join old servers again",
									Func = function()
										delfile("Aura/History.json")
										lib:Notify({
											Title = "Aura | Servers",
											Description = "Cleard server history successfully",
											Time = 5
										})
									end
								})
								Extra:AddDivider()
								Extra:AddToggle("HitSound", {
									Text = "Hit Sound",
									Defualt = false
								})
								Extra:AddDropdown("SelectedHitSound", {
									Text = "Hit Sound",
									Default = "Lightning",
									Values = {
										"Lightning",
										"Place Building",
										"Woosh",
										"Venom Spit",
										"SpiderWalk1",
										"SpiderWalk5",
										"Pickaxe Hit Resource",
										"Bow Fire",
										"Arrow Hit Ground"
									},
									Callback = function(p230)
										lib:SetNotifySide(p230)
									end
								})

								local Settings3 = v559:AddTab("Settings", "settings")
								local Menu = Settings3:AddRightGroupbox("Menu", "menu")
								local Developer = Settings3:AddLeftGroupbox("Developer", "code")

								Menu:AddToggle("KeybindMenuOpen", {
									Text = "Open Keybind Menu",
									Default = lib.KeybindFrame.Visible,
									Callback = function(p231)
										lib.KeybindFrame.Visible = p231
									end
								})
								Menu:AddToggle("ShowCustomCursor", {
									Text = "Custom Cursor",
									Default = true,
									Callback = function(p232)
										lib.ShowCustomCursor = p232
									end
								})
								Menu:AddDropdown("NotificationSide", {
									Values = {
										"Left",
										"Right"
									},
									Default = "Right",
									Text = "Notification Side",
									Callback = function(p233)
										lib:SetNotifySide(p233)
									end
								})
								Menu:AddDropdown("DPIDropdown", {
									Values = {
										"50%",
										"75%",
										"100%",
										"125%",
										"150%",
										"175%",
										"200%"
									},
									Default = "100%",
									Text = "DPI Scale",
									Callback = function(p234)
										local v813 = p234:gsub("%%", "")
										local v814 = tonumber(v813)

										lib:SetDPIScale(v814)
									end
								})
								Menu:AddDivider()
								Menu:AddLabel("Menu bind"):AddKeyPicker("MenuKeybind", {
									Default = "RightShift",
									NoUI = true,
									Text = "Menu keybind"
								})
								Menu:AddButton("Unload", function()
									getgenv().DisableAura()
								end)
								Developer:AddToggle("Debugging", {
									Text = "Debugging",
									Default = false
								})
								Developer:AddButton({
									Text = "Toggle Console",
									Func = function()
										t13.StarterGui:SetCore("DevConsoleVisible", not t13.CoreGui.DevConsoleMaster.DevConsoleWindow.Visible)
									end
								})

								local n24 = 0
								local n25 = 0

								t15.AddConnection("Telementery", t13.RunService.Heartbeat:Connect(function(dt)
									local v817 = math.floor(1 / dt)
									local now2 = tick()

									if now2 - n24 > 0.5 then
										local v819 = math.round(tonumber(string.split(t13.Stats.Network.ServerStatsItem["Data Ping"]:GetValueString(), "(")[1]) or 0)
										local v820 = v817 .. " FPS | " .. v819 .. "ms"
										local s2 = ""

										for i2 = 1, 20 - #v820 do
											s2 ..= " "
										end

										v559:SetFooter("Version: " .. t18.Version .. s2 .. v820)
										n25 = v819
										n24 = now2
									end
								end))
								lib.ToggleKeybind = Options.MenuKeybind
								lib2:SetLibrary(lib)
								lib3:SetLibrary(lib)
								lib3:SetIgnoreIndexes({
									"PositionTeleport",
									"TeleportToStructure"
								})
								lib3:SetFolder("Aura/" .. game.PlaceId)
								lib3:BuildConfigSection(Settings3)
								lib2:ApplyToTab(Settings3)
								lib3:LoadAutoloadConfig()
								print("[ AURA ]: Successfully loaded script! Took " .. math.round((tick() - now) * 100) / 100 .. " seconds.")
			end)

			break
		end
	end

	if not u187 then
		v2("Loader did not start; retry or check executor compatibility.")
	end
end

v174()
