-- Deobfuscated from Luraph v15.2 by luraph_deobf
-- Source: Lynx-FishIt.input.lua
-- Stage-2.5: Unpacked Chunk #2 (user root=proto#44, bootstrap_steps=3294721)
-- Protos: 767 VM + 0 native JIT | Blocks: 7843 | Ops lifted: 22323 (100.00%) | SMC: xorshift=6598, dyn_unpack=18930, lazy_xor=12559

local fn15, fn16, fn17, fn18, fn19, fn20, fn21, fn22, fn23, fn24, fn25, fn26, fn27, fn28, fn29, fn30, fn31, fn32, fn33, fn34
local fn35, fn36, fn37, fn38, fn39, fn40, fn41, fn42, fn43, fn44, fn45, fn46, fn47, fn48, fn49, fn50, fn51, fn52, fn53, fn54
local fn55, fn56, fn57, fn58, fn59, fn60, fn61, fn62, fn63, fn64, fn65, fn66, fn67, fn68, fn69, fn70, fn71, fn72, fn73, fn74
local fn75, fn76, fn77, fn78, fn79, fn80, fn81, fn82, fn83, fn84, fn85, fn86, fn87, fn100, fn116

local function fn(arg, arg2)
	local v6
	local _blockFlags = _G._blockFlags
	local n = _blockFlags.epoch[arg]

	if not n then
		n = 0
	end

	local n2 = n + 1
	local v = n2
	_blockFlags.epoch[arg] = n2
	local v2 = _G

	if arg2 then
		v6 = true
	else
		v6 = false
	end

	v2[arg] = v6
	local thread = coroutine.running()
	v6 = os.clock
	v6 = os.clock()
	v6 = v6 + _blockFlags.maxSeconds

	task.spawn(function(...)
		while _blockFlags.epoch[arg] == v do
			if not _G[arg] then
				break
			end

			local now = os.clock()

			if not (v6 >= now) then
				if _blockFlags.busy then
					local v3 = _blockFlags.busy(arg)

					if v3 then
						local now2 = os.clock()
						v6 = now2 + _blockFlags.maxSeconds
					end
				end
			end

			local v2 = coroutine.status(thread)

			if v2 == "dead" then
				break
			end

			local now3 = os.clock()

			if not (v6 >= now3) then
				break
			end

			task.wait(_blockFlags.pollInterval)
		end
	end)
end

local function fn2(arg)
	_G.SetBlockFlag("OrbThrowing", arg)
end

local function fn3(arg)
	_G.SetBlockFlag("AutoMineActive", arg)
end

local function fn4(arg)
	_G.SetBlockFlag("_treasureHuntBusy", arg)
end

local function fn5(n, arg)
	local _key0, _key1
	local tbl = {
		RF_ChargeFishingRod = fn15,
		RF_RequestMinigame = fn16,
		RF_CancelFishingInputs = fn17,
		RF_UpdateAutoFishingState = fn18,
		RF_ConsumePotion = fn19,
		RF_PurchaseCharm = fn20,
		RF_SellItem = fn21,
		RF_SellAllItems = fn22,
		RF_PurchaseFishingRod = fn23,
		RF_PurchaseBait = fn24,
		RF_UpdateFishingRadar = fn25,
		RF_StartCrafting = fn26,
	}

	local n2 = 243458598

	local function fn184(...)
		return _G.EventResolver:GetRemoteFunction("ConfirmCrafting")
	end

	n = _key0
	n = bit32.bxor(n, 2626475776)
	n = bit32.bxor(243458598, n)
	tbl.RF_ConfirmCrafting = fn184
	tbl.RF_CancelCrafting = fn27
	tbl.RF_ConsumeCaveCrystal = fn28
	tbl.RF_PurchaseWeatherEvent = fn29
	tbl.RF_SacrificeAtlantisSellAll = fn30
	tbl.RF_EquipOxygenTank = fn31
	tbl.RF_UnequipOxygenTank = fn32
	tbl.RF_ConsumeItem = fn33
	tbl.RF_EquipToolFromHotbar = fn34
	tbl.RF_PurchaseMarketItem = fn35
	tbl.RF_RodCraftingMinigameClick = fn36
	tbl.RF_FinishRodCraftingMinigame = fn37
	tbl.RF_PurchaseBlackMarketItem = fn38
	tbl.RF_ThrowBathBomb = fn39
	tbl.RE_PlayRodCraftingMinigame = fn40
	tbl.RE_FishingCompleted = fn41
	tbl.RE_MinigameChanged = fn42
	n2 = n
	n = 107728865

	local function fn185(...)
		local packed = table.pack(_G.EventResolver:GetRemoteEvent("FishCaught"))

		return packed
	end

	n = bit32.bxor(107728865, bit32.bor(_key1 + 896020082, 0))
	tbl.RE_FishCaught = fn185
	tbl.RE_FavoriteItem = fn43
	tbl.RE_EquipItem = fn44
	tbl.RE_ActivateEnchantingAltar = fn45
	tbl.RE_ActivateSecondEnchantingAltar = fn46
	tbl.RE_RollEnchant = fn47
	tbl.RE_UpdateEnchantState = fn48
	fn185 = 254052836

	local function fn186(...)
		local packed = table.pack(_G.EventResolver:GetRemoteEvent("BaitSpawned"))

		return packed
	end

	fn185 = bit32.bxor(254052836, bit32.bor(_key1 + 1187049628, 0))
	tbl.RE_BaitSpawned = fn186
	tbl.RE_ObtainedNewFishNotification = fn49
	tbl.RE_PlaceLeverItem = fn50
	tbl.RE_PlaceElementalCrystal = fn51
	tbl.RE_EquipBait = fn52
	tbl.RE_PlayFishEffect = fn53
	tbl.RE_PlayAbilityVFX = fn54
	tbl.RE_SetAbilityAura = fn55
	tbl.RE_TextEffect = fn56
	tbl.RE_BaitCastVisual = fn57
	tbl.RE_FishCaughtVisual = fn58
	tbl.RE_DialogueEnded = fn59
	tbl.RE_PickaxeMining = fn60
	tbl.RE_SpawnTotem = fn61
	tbl.RE_ClaimPirateChest = fn62
	tbl.RE_PlacePressureItem = fn63
	tbl.RE_TotemPickup = fn64
	tbl.RE_TotemCreated = fn65
	tbl.RE_PlaceLeviathanPressureItem = fn66
	tbl.RE_UnequipItem = fn67
	tbl.RE_ClaimRelic = fn68
	tbl.RF_GetDrops = fn69
	tbl.RE_TradePlazaTeleport = fn70
	tbl.RE_TreasureChestClaimed = fn71
	tbl.RE_TextNotification = fn72
	tbl.RE_BPPurchaseRequest = fn73
	tbl.RF_PurchaseGear = fn74
	tbl.RF_CreateTranscendedStone = fn75
	tbl.RE_DisplaySystemMessage = fn76
	tbl.RE_RhythmMinigameInput = fn77
	tbl.RE_RhythmMinigameEnded = fn78
	tbl.RE_RhythmMinigamePlay = fn79
	tbl.RE_HolidayLootboxResult = fn80
	tbl.RF_PurchaseDrink = fn81
	tbl.RF_ConsumeDrink = fn82
	tbl.RF_ClaimJournalReward = fn83
	tbl.RF_ClaimBounty = fn84
	tbl.RE_LockBounty = fn85
	fn184 = 170612171

	local function fn187(...)
		return _G.EventResolver:GetRemoteEvent("AnomalyTearOpened")
	end

	fn184 = 165185595
	tbl.RE_AnomalyTearOpened = fn187
	tbl.netFolder = fn86
	tbl.IsInitialized = fn87
	local v = tbl[arg]

	if v then
		local v5 = v()

		if v5 then
			return v5
		end
	end

	return nil
end

local function fn6(arg, arg2, arg3)
	rawset(arg, arg2, arg3)
end

local function fn7(...)
end

local function fn8(...)
	local genv = getgenv()
	genv._fishNotifConn:Disconnect()
end

local function fn9(...)
	local v1
	if typeof(queue_on_teleport) == "function" then
		v1 = queue_on_teleport

		if v1 then
			return v1
		end
	end

	if syn then
		if typeof(syn.queue_on_teleport) == "function" then
			v1 = syn.queue_on_teleport

			if v1 then
				return v1
			end
		end
	end

	if fluxus then
		if typeof(fluxus.queue_on_teleport) == "function" then
			v1 = fluxus.queue_on_teleport

			if v1 then
				return v1
			end
		end
	end

	if solara then
		if typeof(solara.queue_on_teleport) == "function" then
			v1 = solara.queue_on_teleport

			if v1 then
				return v1
			end
		end
	end

	if Delta then
		if typeof(Delta.queue_on_teleport) == "function" then
			v1 = Delta.queue_on_teleport

			if v1 then
				return v1
			end
		end
	end

	v1 = getgenv

	if v1 then
		local genv = getgenv()
		v1 = typeof(genv.queue_on_teleport) == "function"

		if not v1 then
			return v1
		end

		local genv2 = getgenv()

		return genv2.queue_on_teleport
	end
end

local function fn10(arg)
	return pcall(arg)
end

local function fn11(arg)
	local v = arg:match("^[A-Z]+/(.+)$")

	if v then
		return v
	end

	return arg
end

local function fn12(arg)
	arg._isInitialized = false
	arg._netFolder = nil
	arg._remoteEvents = {}
	arg._remoteFunctions = {}
end

local function fn13(arg)
	return arg._isInitialized
end

local function fn14(...)
	_G.EventResolver:Init()
end

fn15 = function(...)
	return _G.EventResolver:GetRemoteFunction("ChargeFishingRod")
end

fn16 = function(...)
	return _G.EventResolver:GetRemoteFunction("RequestFishingMinigameStarted")
end

fn17 = function(...)
	return _G.EventResolver:GetRemoteFunction("CancelFishingInputs")
end

fn18 = function(...)
	return _G.EventResolver:GetRemoteFunction("UpdateAutoFishingState")
end

fn19 = function(...)
	return _G.EventResolver:GetRemoteFunction("ConsumePotion")
end

fn20 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseCharm")
end

fn21 = function(...)
	return _G.EventResolver:GetRemoteFunction("SellItem")
end

fn22 = function(...)
	return _G.EventResolver:GetRemoteFunction("SellAllItems")
end

fn23 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseFishingRod")
end

fn24 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseBait")
end

fn25 = function(...)
	return _G.EventResolver:GetRemoteFunction("UpdateFishingRadar")
end

fn26 = function(...)
	return _G.EventResolver:GetRemoteFunction("StartCrafting")
end

fn27 = function(...)
	return _G.EventResolver:GetRemoteFunction("CancelCrafting")
end

fn28 = function(...)
	return _G.EventResolver:GetRemoteFunction("ConsumeCaveCrystal")
end

fn29 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseWeatherEvent")
end

fn30 = function(...)
	return _G.EventResolver:GetRemoteFunction("SacrificeAtlantisSellAll")
end

fn31 = function(...)
	return _G.EventResolver:GetRemoteFunction("EquipOxygenTank")
end

fn32 = function(...)
	return _G.EventResolver:GetRemoteFunction("UnequipOxygenTank")
end

fn33 = function(...)
	return _G.EventResolver:GetRemoteFunction("ConsumeItem")
end

fn34 = function(...)
	return _G.EventResolver:GetRemoteEvent("EquipToolFromHotbar")
end

fn35 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseMarketItem")
end

fn36 = function(...)
	return _G.EventResolver:GetRemoteFunction("RodCraftingMinigameClick")
end

fn37 = function(...)
	return _G.EventResolver:GetRemoteFunction("FinishRodCraftingMinigame")
end

fn38 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseBlackMarketItem")
end

fn39 = function(...)
	return _G.EventResolver:GetRemoteFunction("ThrowBathBomb")
end

fn40 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlayRodCraftingMinigame")
end

fn41 = function(...)
	return _G.EventResolver:GetRemoteEvent("CatchFishCompleted")
end

fn42 = function(...)
	return _G.EventResolver:GetRemoteEvent("FishingMinigameChanged")
end

fn43 = function(...)
	return _G.EventResolver:GetRemoteEvent("FavoriteItem")
end

fn44 = function(...)
	return _G.EventResolver:GetRemoteEvent("EquipItem")
end

fn45 = function(...)
	return _G.EventResolver:GetRemoteEvent("ActivateEnchantingAltar")
end

fn46 = function(...)
	return _G.EventResolver:GetRemoteEvent("ActivateSecondEnchantingAltar")
end

fn47 = function(...)
	return _G.EventResolver:GetRemoteEvent("RollEnchant")
end

fn48 = function(...)
	return _G.EventResolver:GetRemoteEvent("UpdateEnchantState")
end

fn49 = function(...)
	return _G.EventResolver:GetRemoteEvent("ObtainedNewFishNotification")
end

fn50 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlaceLeverItem")
end

fn51 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlaceElementalCrystal")
end

fn52 = function(...)
	return _G.EventResolver:GetRemoteEvent("EquipBait")
end

fn53 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlayFishingEffect")
end

fn54 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlayAbilityVFX")
end

fn55 = function(...)
	return _G.EventResolver:GetRemoteEvent("SetAbilityAura")
end

fn56 = function(...)
	return _G.EventResolver:GetRemoteEvent("ReplicateTextEffect")
end

fn57 = function(...)
	return _G.EventResolver:GetRemoteEvent("BaitCastVisual")
end

fn58 = function(...)
	return _G.EventResolver:GetRemoteEvent("CaughtFishVisual")
end

fn59 = function(...)
	return _G.EventResolver:GetRemoteEvent("DialogueEnded")
end

fn60 = function(...)
	return _G.EventResolver:GetRemoteEvent("PickaxeMining")
end

fn61 = function(...)
	return _G.EventResolver:GetRemoteEvent("SpawnTotem")
end

fn62 = function(...)
	return _G.EventResolver:GetRemoteEvent("ClaimPirateChest")
end

fn63 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlacePressureItem")
end

fn64 = function(...)
	return _G.EventResolver:GetRemoteEvent("TotemPickup")
end

fn65 = function(...)
	return _G.EventResolver:GetRemoteEvent("TotemCreated")
end

fn66 = function(...)
	return _G.EventResolver:GetRemoteEvent("PlaceLeviathanPressureItem")
end

fn67 = function(...)
	return _G.EventResolver:GetRemoteEvent("UnequipItem")
end

fn68 = function(...)
	return _G.EventResolver:GetRemoteEvent("ClaimRelic")
end

fn69 = function(...)
	return _G.EventResolver:GetRemoteFunction("GetDrops")
end

fn70 = function(...)
	return _G.EventResolver:GetRemoteEvent("TradePlazaTeleport")
end

fn71 = function(...)
	return _G.EventResolver:GetRemoteEvent("TreasureChestClaimed")
end

fn72 = function(...)
	return _G.EventResolver:GetRemoteEvent("TextNotification")
end

fn73 = function(...)
	return _G.EventResolver:GetRemoteEvent("BPPurchaseRequest")
end

fn74 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseGear")
end

fn75 = function(...)
	return _G.EventResolver:GetRemoteFunction("CreateTranscendedStone")
end

fn76 = function(...)
	return _G.EventResolver:GetRemoteEvent("DisplaySystemMessage")
end

fn77 = function(...)
	return _G.EventResolver:GetRemoteEvent("RhythmMinigameInput")
end

fn78 = function(...)
	return _G.EventResolver:GetRemoteEvent("RhythmMinigameEnded")
end

fn79 = function(...)
	return _G.EventResolver:GetRemoteEvent("RhythmMinigamePlay")
end

fn80 = function(...)
	return _G.EventResolver:GetRemoteEvent("HolidayLootboxResult")
end

fn81 = function(...)
	return _G.EventResolver:GetRemoteFunction("PurchaseDrink")
end

fn82 = function(...)
	return _G.EventResolver:GetRemoteFunction("ConsumeDrink")
end

fn83 = function(...)
	return _G.EventResolver:GetRemoteFunction("IM/ClaimReward")
end

fn84 = function(...)
	return _G.EventResolver:GetRemoteFunction("ClaimBounty")
end

fn85 = function(...)
	return _G.EventResolver:GetRemoteEvent("LockBounty")
end

fn86 = function(...)
	return _G.EventResolver:GetNetFolder()
end

fn87 = function(...)
	return _G.EventResolver:IsReady()
end

local function fn88(arg, str, arg2, arg3)
	if arg > str then
		if arg > arg2 then
			str = "255,90,90"
		else
			str = "255,220,90"
		end
	else
		str = "80,255,140"
	end

	return ("<font color=\"rgb(%s)\">%s</font>"):format(str, arg3)
end

local function fn89(packed)
	packed = table.pack(math.floor(packed))
	local v = tostring(table.unpack(packed, 1, packed.n)):reverse()
	packed = v:gsub("(%d%d%d)", "%1.")
	packed = packed:reverse()
	local v2 = packed:gsub("^%.", "")

	return v2
end

local function fn90(...)
end

local function fn91(child)
	local attr = child:GetAttribute("AbilityVFX")

	if attr ~= true then
		return
	end

	task.defer(child.Destroy, child)
end

local function fn92(...)
	return ("xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx"):gsub("[xy]", fn100)
end

local function fn93(arg)
	task.spawn(function(...)
		pcall(arg)
	end)
end

local function fn94(arg, arg2, arg3)
	local n = arg.Speed * (2 * math.ceil(((math.max(arg3, arg2) - arg2) / arg.Speed + arg.Phase - 1) / 2) + 1 - arg.Phase)

	return arg2 + n
end

local function fn95(list)
	local tbl = {}
	local typeName = type(list)

	if typeName ~= "table" then
		return tbl
	end

	for typeName, item in ipairs(list) do
		tbl[item] = true
	end

	return tbl
end

local function fn96(list, list2)
	local tbl = {}
	local typeName = next(list2)
	local flag = typeName ~= nil
	typeName = type(list)

	if typeName ~= "table" then
		return tbl
	end

	for typeName, item in ipairs(list) do
		if type(item) == "string" then
			if list2[item] then
				tbl[#tbl + 1] = item
			elseif not flag then
				tbl[#tbl + 1] = item
			end
		end
	end

	return tbl
end

local function fn97(metadata)
	if metadata then
		metadata = metadata.Metadata

		if metadata then
			local variant = metadata.Variant

			if not variant then
				variant = metadata.VariantName

				if not variant then
					variant = metadata.MutationName

					if not variant then
						variant = metadata.VariantId
					end
				end
			end

			if type(variant) ~= "string" then
				return nil
			end

			local v = variant:gsub("^%s+", "")
			local v2 = v:gsub("%s+$", "")

			if v2 == "" then
				return nil
			end

			if v2 ~= "None" then
				return v2
			end

			return nil
		end
	end

	return nil
end

local function fn98(arg)
	local flag = arg.tier ~= nil

	if not flag then
		if arg.names then
			local v = next(arg.names)
			flag = v ~= nil

			if flag then
				return flag
			end
		end

		if arg.rarities then
			local v2 = next(arg.rarities)
			flag = v2 ~= nil

			if flag then
				return flag
			end
		end

		flag = arg.variants

		if flag then
			local v3 = next(arg.variants)

			return v3 ~= nil
		end
	end

	return flag
end

local function fn99(arg, arg2)
	local v1
	if 0 >= #arg2 then
		v1 = { "Loading..." }
	else
		v1 = table.clone(arg2)

		if not v1 then
			v1 = { "Loading..." }
		end
	end

	return bit32.bxor(arg, 341620373), v1
end

fn100 = function(arg)
	if arg ~= "x" then
		return string.format("%x", math.random(8, 11))
	end

	return string.format("%x", math.random(0, 15))
end

local function fn101(...)
	local uv1
	uv1:InvokeServer()
end

local function fn102(...)
	local uv1, uv2
	if uv1.pending then
		return
	end

	uv1.pending = true

	task.delay(0.5, function(...)
		uv1.pending = false

		for _, item in ipairs(uv1.watchers) do
			if item.state.enabled then
				local state = item.state
				local v = item.filter()
				uv2(state, v, true)
			end
		end
	end)
end

local function fn103(arg, tbl, arg2)
	if 0 < #arg then
		return arg
	end

	if 0 < #tbl then
		return tbl
	end

	tbl = { arg2 }

	return tbl
end

local function fn104(list)
	if type(list) == "table" then
		local v, v2 = next(list)
		list = v2

		if type(v) == "number" then
			if not list then
				type(list)
				list = v
			end

			if type(list) == "string" then
				if list then
					return list
				end
			end

			return ""
		end

		type(list)
		list = v
	end
end

local function fn105(arg, anchored)
	if not arg then
		return
	end

	for _, item in ipairs(arg:GetDescendants()) do
		local isMatch = item:IsA("BasePart")

		if isMatch then
			item.Anchored = anchored
		end
	end
end

local function fn106(arg)
	local n = arg.Position + Vector3.new(0, 10, 0)

	return CFrame.new(n, n + arg.LookVector)
end

local function fn107(...)
	local tbl = {}
	local tbl2 = {}
	local tbl3 = {}
	local tbl4 = {}
	local nPC = workspace.NPC
	local packed = table.pack(nPC:GetChildren())

	for name, flag in ipairs(table.unpack(packed, 1, packed.n)) do
		local isMatch = flag:IsA("Model")

		if isMatch then
			isMatch = #tbl
			tbl[isMatch + 1] = flag
		end
	end

	table.sort(tbl, fn116)

	for isMatch, packed in ipairs(tbl) do
		local str
		local name = packed.Name
		name = tbl4[name]

		if not name then
			name = 0
		end

		local n = name + 1
		name = packed.Name
		tbl4[name] = n
		local flag = n == 1

		if flag then
			flag = packed.Name

			if not flag then
				str = ("%s (%d)"):format(packed.Name, n)
				flag = str
			end
		else
			str = ("%s (%d)"):format(packed.Name, n)
			flag = str
		end

		tbl2[isMatch] = flag
		name = tbl2[isMatch]
		tbl3[name] = packed
	end

	return tbl2, tbl3
end

local function fn108(arg)
	if not arg then
		return 0
	end

	if arg == "" then
		return 0
	end

	local str = tostring(arg):gsub("%D", "")

	if str == "" then
		str = "0"
	end

	local n = tonumber(str)

	if n then
		return n
	end

	return 0
end

local function fn109(arg)
	local result
	local ok2 = 179357194
	local ok = bit32.bxor(arg, 430687603)
	ok = bit32.bxor(179357194, ok)

	local function fn246(...)
		return require(game.ReplicatedStorage.Events)
	end

	ok2 = ok
	ok, result = pcall(fn246)

	if not ok then
		ok = {}

		return ok
	end

	ok = type(result)

	if ok ~= "table" then
		ok = {}

		return ok
	end

	local tbl = {}

	for ok, result in pairs(result) do
		if type(result) == "table" then
			if result.WeatherMachine then
				if result.WeatherMachinePrice then
					table.insert(tbl, ok)
				end
			end
		end
	end

	table.sort(tbl)

	return tbl
end

local function fn110(arg)
	local items = arg.Items

	if items then
		local noDisplay = arg.NoDisplay
		items = not noDisplay

		if not noDisplay then
			local chapter = arg.Chapter

			if chapter then
				chapter = arg.Chapter ~= 1
			end

			return not chapter
		end
	end

	return items
end

local function fn111(arg)
	local zones = workspace:FindFirstChild("Zones")
	local flag = zones == nil

	if flag then
		return flag
	end

	local child = zones:FindFirstChild(arg)

	return child ~= nil
end

local function fn112(arg)
	if arg.Players then
		if type(arg.Players) == "table" then
			return #arg.Players
		end
	end

	return 0
end

local function fn113(...)
	local v2
	local child = workspace:FindFirstChild("Sunken Wreckage")

	if child then
		local treasure = child:FindFirstChild("Treasure")

		if treasure then
			local attr = treasure:GetAttribute("Opened")

			if not attr then
				return treasure, child
			end
		end
	end

	return v2, child
end

local function fn114(arg)
	local v = arg:match("^(.-)%s+x%d+$")

	if v then
		return v
	end

	return arg
end

local function fn115(...)
	local lynxGUIConfigs = isfolder("LynxGUI_Configs")

	if lynxGUIConfigs then
		return
	end

	makefolder("LynxGUI_Configs")
end

fn116 = function(arg, arg2)
	if arg.Name ~= arg2.Name then
		return arg.Name < arg2.Name
	end

	local pivot = arg:GetPivot()
	local x = pivot.X
	local pivot2 = arg2:GetPivot()

	return x < pivot2.X
end

local function fn117(arg, arg2)
	return arg.Price < arg2.Price
end

local function fn118(...)
	return true
end

local function fn119(...)
	local uv1
	uv1.RF_CancelCrafting:InvokeServer()
end

local function fn120(arg, arg2)
	local now = os.clock()

	while true do
		local v = arg()

		if v then
			break
		end

		local now2 = os.clock()

		if now2 - now >= arg2 then
			break
		end

		task.wait(0.1)
	end

	return arg()
end

local function fn121(arg)
	local uv1
	local v = uv1:Get("EquippedItems")

	return table.find(v, arg)
end

local function fn122(...)
	local uv1, uv2
	local v = uv1:Get("EquippedId")

	return v == uv2.UUID
end

local function fn123(...)
	local uv1, uv2, uv3, uv4, uv5, uv6, uv7, uv8, uv9, uv10, uv11, uv12, uv13, uv14, uv15, _key0
	local v6
	local controllers = task.spawn
	local n = 364081916
	local n2 = _key0
	n2 = bit32.bxor(n2, 2420825366)
	n2 = bit32.bxor(364081916, n2)

	local function fn308(...)
		uv1.RF_CancelFishingInputs:InvokeServer()
	end

	n = n2
	task.spawn(pcall, fn308)
	controllers = uv3.Controllers
	controllers = controllers.FishingController
	local sharedVal = uv2
	n2 = sharedVal(controllers)
	n2:RequestClientStopFishing(true)
	controllers = task.wait
	task.wait(1.5)
	controllers = uv5.UUID
	sharedVal = uv4
	controllers = sharedVal(controllers)

	if not controllers then
		v6 = uv6
		n2 = v6:Get("EquippedItems")
		local v = n2
		controllers = #n2
		local n3 = controllers - 1
		controllers = n3
		sharedVal = uv3.Shared
		sharedVal = sharedVal.Constants
		n2 = uv2
		sharedVal = n2(sharedVal)
		sharedVal = sharedVal.MaxEquippedItems

		if not (sharedVal > n3) then
			v6 = uv6
			n2 = v6
			sharedVal = v6.Get
			controllers = sharedVal
			v6 = { "Inventory", "Items" }
			sharedVal = table.pack(sharedVal(n2, v6))
			controllers = ipairs

			for controllers, sharedVal in ipairs(table.unpack(sharedVal, 1, sharedVal.n)) do
				local v3 = table.find(v, sharedVal.UUID)

				if v3 then
					v6 = uv7

					if v6 then
						v6 = table.find(v, uv7.UUID)

						if not (v6 >= v3) then
							uv7 = sharedVal
						end
					else
						uv7 = sharedVal
					end
				end
			end

			controllers = uv7

			if not controllers then
				return
			end

			n2 = uv1.RE_UnequipItem
			sharedVal = n2
			controllers = n2.FireServer
			n2 = uv7.UUID
			controllers(sharedVal, n2)
			controllers = 357219003

			sharedVal = function(...)
				local v = uv4(uv7.UUID)

				return not v
			end

			controllers = 186022076
			n2 = uv8
			n2(sharedVal, 2)
		end

		uv9 = true
		controllers = uv1.RE_EquipItem
		controllers:FireServer(uv5.UUID, "Gears")
		controllers = 426526198

		sharedVal = function(...)
			return uv4(uv5.UUID)
		end

		controllers = 351375207
		n2 = uv8
		n2(sharedVal, 3)
	end

	controllers = 1
	sharedVal = 3
	n2 = 1

	for controllers = controllers, sharedVal, n2 do
		controllers = controllers // 32
		controllers = bit32.band(controllers, 16383)
		sharedVal = uv10
		sharedVal = sharedVal()

		if sharedVal then
			break
		end

		controllers = uv5.UUID
		sharedVal = uv4
		controllers = sharedVal(controllers)

		if not controllers then
			break
		end

		n2 = uv1.RF_EquipToolFromHotbar
		sharedVal = n2
		controllers = n2.FireServer
		n2 = uv5.UUID
		v6 = uv4
		n2 = table.pack(v6(n2))
		controllers(sharedVal, table.unpack(n2, 1, n2.n))
		controllers = uv8
		sharedVal = uv10
		controllers(sharedVal, 2)
	end

	controllers = uv10
	controllers = controllers()

	if not controllers then
		return
	end

	controllers = uv11.run
	sharedVal = uv12

	if controllers ~= sharedVal then
		return
	end

	controllers = uv1.RF_ThrowBathBomb
	local v4 = controllers
	v6 = controllers.InvokeServer
	controllers = v6
	v6 = v6(v4, uv5.UUID, uv13)
	controllers = v6.Success
	controllers = controllers == true
	uv14 = controllers
	controllers = v6.ErrorMessage

	if not controllers then
		controllers = "Ditolak server."
	end

	uv15 = controllers
end

local function fn124(...)
	local uv1, uv2, uv3, uv4, uv5, uv6, uv7, v2
	local uUID = uv1

	if uUID then
		uUID = uv3.UUID
		v2 = uv2
		uUID = v2(uUID)

		if uUID then
			uv4.RE_UnequipItem:FireServer(uv3.UUID)

			uUID = function(...)
				local v = uv2(uv3.UUID)

				return not v
			end

			v2 = uv5
			v2(uUID, 2)
		end
	end

	uUID = uv6

	if uUID then
		uUID = uv6.UUID
		v2 = uv2
		uUID = v2(uUID)

		if not uUID then
			local uUID2 = uv6.UUID
			local v = uv7
			local id = uv6.Id
			v2 = uv4.RE_EquipItem
			uUID = uv4.RE_EquipItem.FireServer
			local itemData = v:GetItemData(id)
			uUID(v2, uUID2, itemData.Data.Type)

			return
		end
	end
end

local function fn125(...)
	local uv1, uv2
	return uv1.run ~= uv2
end

local function fn126(arg, arg2)
	local now = os.clock()

	while true do
		local v = arg()

		if v then
			break
		end

		local now2 = os.clock()

		if not (arg2 >= now2 - now) then
			return false
		end

		task.wait(0.05)
	end

	return true
end

local function fn127(arg)
	local v1
	local islands = workspace:FindFirstChild("Islands")

	if islands then
		v1 = islands:FindFirstChild("Lava Basin")

		if not v1 then
			v1 = nil
		end
	else
		v1 = nil
	end

	return v1, bit32.bxor(arg, 84401939)
end

local function fn128(arg, arg2)
	for arg2, item in ipairs(arg2:GetChildren()) do
		if item.Name == "BasinCrystal" then
			local proximityPrompt = item:FindFirstChildOfClass("ProximityPrompt")

			if proximityPrompt then
				if proximityPrompt.Enabled then
					return true, item, proximityPrompt, 107976052
				end
			end
		end
	end

	return false, nil, nil, bit32.bxor(arg, 536372880)
end

local function fn129(...)
	local uv1, uv2
	uv1.RF_ConsumePotion:InvokeServer(uv2.UUID, 1)
end

local function fn130(...)
	local uv1, uv2, uv3, uv4
	if not uv1.enabled then
		return
	end

	local v = uv2(uv3.Text:match("(.+)%/"))

	if uv1.target > v then
		return
	end

	uv4()
end

local function fn131(...)
	local uv1, uv2, uv3
	local v = uv1

	if bit32.bxor(uv3, 332672484) == 64359678 then
		uv3 = bit32.bxor(uv3, 2350228789)
	end

	v.RF_EquipToolFromHotbar:FireServer(uv2)
end

local function fn132(...)
	local uv1, uv2, uv3
	local v = uv1

	if bit32.bxor(uv3, 307458354) == 266489465 then
		uv3 = bit32.bxor(uv3, 4108295555)
	end

	v.RE_EquipItem:FireServer(uv2, "Gears")
end

local function fn133(...)
	anc:Disconnect()
end

local _key0, _key1, dataModel10, dataModel11, dataModel12, dataModel18, dataModel7, dataModel8, dataModel9, thread, str, fn177, v145, v15, fn178, v17
local v170, v171, n20, v19, v20
local packed = table.pack(...)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local dataModel4 = game
game:GetService("Workspace")
local dataModel2 = nil
local RunService = game:GetService("RunService")
dataModel2 = "ReplicatedStorage"
local Players = game:GetService("Players")
local localPlayer = Players.LocalPlayer
local dataModel3 = _key0
local n = bit32.bxor(382324626, dataModel3)
dataModel2 = "RunService"
game:GetService("UserInputService")
local flag = false
_G.AutoMineActive = false
_G.OrbThrowing = false
_G._treasureHuntBusy = false
dataModel2 = _G
dataModel4 = {}
local dataModel5 = _key0
dataModel5 = bit32.rshift(dataModel5, 1)
local dataModel6 = {}
dataModel4.epoch = dataModel6
dataModel4.maxSeconds = 300
dataModel4.pollInterval = 1
dataModel2._blockFlags = dataModel4
_G.SetBlockFlag = fn
_G.SetOrbThrowing = fn2
_G.SetMining = fn3
_G.SetTreasureBusy = fn4
local tbl = {}

local function fn134(arg)
	if not arg then
		return nil
	elseif tbl[arg] then
		return tbl[arg]
	end

	local ok, result = pcall(function(...)
		return require(arg)
	end)

	if ok then
		if result then
			tbl[arg] = result

			return result
		end
	end

	return nil
end

local v = nil

local function fn135(...)
	if v then
		return v
	end

	local ok, result = pcall(function(...)
		local packages = ReplicatedStorage:FindFirstChild("Packages")
		local packages2 = packages

		if packages then
			local replion = ReplicatedStorage.Packages:FindFirstChild("Replion")
			packages2 = replion
		end

		local v = fn134(packages2)

		if not v then
			return
		end

		local replion2 = v.Client:GetReplion("Data")

		if replion2 then
			return replion2
		end

		local v2 = v.Client:WaitReplion("Data", 5)

		return v2
	end)

	if ok then
		if result then
			v = result
		end
	end

	return v
end

local v2 = nil

local function fn136(...)
	if v2 then
		return v2
	end

	local ok, result = pcall(function(...)
		return fn134(ReplicatedStorage.Packages.Replion)
	end)

	if ok then
		if result then
			v2 = result
		end
	end

	return v2
end

dataModel3 = loadstring
dataModel2 = "Players"
local ReplicatedStorage2 = table.pack(game:HttpGet("https://raw.githubusercontent.com/habibrodriguez7-art/MainLib/refs/heads/main/rewrite.lua"))
dataModel2 = loadstring(table.unpack(ReplicatedStorage2, 1, ReplicatedStorage2.n))
local v12 = dataModel2()
dataModel6 = _G
local n2 = 199082244

dataModel4 = function(arg)
	local _key1
	local tbl = { _isInitialized = false }
	tbl._remoteEvents = {}
	tbl._remoteFunctions = {}
	tbl._netFolder = nil
	local n = 512348397

	local function fn179(arg)
		local flag = #arg >= 32

		if not flag then
			return flag
		end

		local v = arg:match("^[0-9a-f]+$")

		return v ~= nil
	end

	local v = fn11
	local n22 = 270245173

	local function fn180(...)
		local _netFolder = tbl._netFolder

		if _netFolder then
			if tbl._netFolder.Parent then
				return tbl._netFolder
			end
		end

		local ok, result = pcall(function(...)
			return ReplicatedStorage.Packages._Index["sleitnick_net@0.2.0"].net
		end)

		if ok then
			if result then
				tbl._netFolder = result

				return result
			end
		end

		return _netFolder
	end

	n = 144587414

	local function fn181(arg)
		local children = arg:GetChildren()
		local n = 1

		while not (n > #children) do
			local v6 = children[n]
			local v2 = children[n + 1]
			local v3 = v(v6.Name)

			if v2 then
				if v6.ClassName ~= v2.ClassName then
					n = n + 1
				else
					local v4 = fn179(v3)

					if v4 then
						n = n + 1
					else
						local v5 = fn179(v(v2.Name))

						if v5 then
							local isMatch = v6:IsA("RemoteFunction")

							if isMatch then
								tbl._remoteFunctions[v3] = v2
							else
								local isMatch2 = v6:IsA("RemoteEvent")

								if isMatch2 then
									tbl._remoteEvents[v3] = v2
								else
									local isMatch3 = v6:IsA("UnreliableRemoteEvent")

									if isMatch3 then
										tbl._remoteEvents[v3] = v2
									end
								end
							end

							n = n + 2
						else
							n = n + 1
						end
					end
				end
			else
				n = n + 1
			end
		end
	end

	local n3 = 374687526
	n22 = 112522279

	local function fn182(arg, arg2)
		if arg[arg2] then
			if not arg[arg2].Parent then
				local v = fn180()

				if v then
					fn181(v)
				end
			end
		end

		return arg[arg2]
	end

	tbl.Init = function(arg)
		if arg._isInitialized then
			return true
		end

		local v = fn180()

		if not v then
			warn("[EventResolver] Folder Net tidak ditemukan!")

			return false
		end

		arg._remoteEvents = {}
		arg._remoteFunctions = {}
		fn181(v)
		arg._isInitialized = true

		return true
	end

	n3 = 84621893

	tbl.GetRemoteFunction = function(arg, arg2)
		if not arg._isInitialized then
			arg:Init()
		end

		return fn182(arg._remoteFunctions, arg2)
	end

	tbl.GetRemoteEvent = function(arg, arg2)
		if not arg._isInitialized then
			arg:Init()
		end

		return fn182(arg._remoteEvents, arg2)
	end

	tbl.Reset = fn12
	tbl.IsReady = fn13
	local n4 = 140013254

	local function fn183(arg)
		local packed = table.pack(fn180())

		return packed
	end

	tbl.GetNetFolder = fn183
	n4 = bit32.bxor(140013254, bit32.bxor(arg, 105702817))
	tbl:Init()
	n2 = bit32.bxor(arg, 392575465)

	return _key1, 52973937
end

dataModel5 = bit32.bxor(n, 1641913843)
dataModel2 = dataModel4
dataModel3 = dataModel5
dataModel2, dataModel3 = dataModel4(dataModel5)
local dataModel = dataModel3
local n3 = bit32.bxor(n, n2)
dataModel6.EventResolver = dataModel2
dataModel4 = localPlayer.CharacterAdded
dataModel3 = dataModel4
dataModel2 = dataModel4.Connect

dataModel4 = function(...)
	local v1, v22
	task.wait(3)
	v = v1
	v2 = v22
	v1 = _G.EventResolver
	v1:Reset()
	task.spawn(fn14)
end

dataModel2(dataModel3, dataModel4)
dataModel5 = setmetatable
dataModel3 = {}
dataModel4 = { __index = fn5 }
dataModel6 = fn6
dataModel4.__newindex = fn6
dataModel2 = setmetatable
dataModel2 = setmetatable(dataModel3, dataModel4)
local dataModel13 = dataModel2
dataModel3 = fn7
dataModel2 = getgenv
dataModel2 = dataModel2()
dataModel2 = dataModel2._fishNotifConn

if dataModel2 then
	dataModel2 = pcall
	dataModel4 = fn8
	dataModel5 = dataModel
	pcall(fn8)
	dataModel2 = getgenv
	dataModel2 = dataModel2()
	dataModel2._fishNotifConn = nil
end

dataModel2 = getgenv
dataModel2 = dataModel2()
dataModel2 = dataModel2._fishNotifThread

if dataModel2 then
	dataModel2 = pcall
	dataModel4 = task.cancel
	dataModel5 = getgenv
	dataModel5 = dataModel5()
	dataModel5 = dataModel5._fishNotifThread
	dataModel2(dataModel4, dataModel5)
	dataModel2 = getgenv
	dataModel2 = dataModel2()
	dataModel2._fishNotifThread = nil
end

dataModel2 = ReplicatedStorage2
ReplicatedStorage2 = game:GetService("ReplicatedStorage")
dataModel2 = ReplicatedStorage2.Controllers
dataModel2 = dataModel2.TextNotificationController
dataModel4 = fn134(dataModel2)
dataModel2 = ReplicatedStorage2.Shared
dataModel2 = dataModel2.ItemUtility
dataModel5 = fn134(dataModel2)

if dataModel4 then
	dataModel2 = dataModel5

	if dataModel5 then
		dataModel6 = {}
		thread = false
		str = nil

		dataModel7 = function(arg, arg2, arg3)
			local typeName = type(arg)

			if typeName ~= "function" then
				return nil
			elseif 3 >= arg2 then
				local result, v
				typeName = arg3[arg]

				if typeName then
					return nil
				end

				arg3[arg] = true
				typeName, result = pcall(debug.getupvalues, arg)
				local typeName3 = result

				if not typeName then
					return nil
				end

				typeName = type(result)

				if typeName ~= "table" then
					return nil
				end

				typeName = #result
				result = typeName - 1
				typeName = 1
				local typeName2 = 1

				for typeName = typeName, result, typeName2 do
					result = typeName3[typeName + 1]
					v = typeName3[typeName]
					typeName2 = type(v)

					if typeName2 == "table" then
						typeName2 = typeof(result)

						if typeName2 == "Instance" then
							typeName2 = result.Name

							if typeName2 == "Frame" then
								typeName2 = result.Parent

								if typeName2 then
									result = result.Parent
									result = result.Name

									if result == "Text Notifications" then
										typeName = typeName3[typeName]

										return typeName
									end
								end
							end
						end
					end
				end

				for typeName, result in pairs(typeName3) do
					typeName3 = type(result)

					if typeName3 ~= "function" then
						typeName3 = type(result)
						typeName3 = typeName3 == "table"

						if typeName3 then
							typeName3 = arg2 == 0

							if typeName3 then
								local v2, v3, v4 = pairs(result)
								typeName3 = v2
								v = v3
								local v5 = v4

								for typeName3, v in typeName3, v, v5 do
									if type(v) == "function" then
										local v6 = dataModel7(v, arg2 + 1, arg3)

										if v6 then
											return v6
										end
									end
								end
							end
						end
					else
						typeName3 = dataModel7
						local v7 = typeName3(result, arg2 + 1, arg3)

						if v7 then
							return v7
						end
					end
				end

				return nil
			end

			return nil
		end

		dataModel8 = function(...)
			if str then
				return str
			end

			pcall(function(...)
				local v = dataModel7(dataModel4.DeliverNotification, 0, {})
				str = v
			end)

			return str
		end

		dataModel8()

		fn177 = function(arg, arg2, arg3)
			local typeName = type(arg)

			if typeName ~= "function" then
				return nil
			elseif 4 >= arg2 then
				local v
				typeName = arg3[arg]

				if typeName then
					return nil
				end

				arg3[arg] = true
				local ok, result = pcall(debug.getupvalues, arg)
				local v2 = result

				if not ok then
					return nil
				end

				typeName = type(result)

				if typeName ~= "table" then
					return nil
				end

				ok, result, v = pairs(result)
				typeName = ok
				local v3 = result
				local v4 = v

				for typeName, v3 in typeName, v3, v4 do
					ok = typeof(v3)

					if ok == "Instance" then
						ok = v3.Name

						if ok == "Tile" then
							ok = v3.Parent

							if ok == nil then
								local textFrame = v3:FindFirstChild("TextFrame")

								if textFrame then
									return v3
								end
							end
						end
					end
				end

				for ok, result in pairs(v2) do
					typeName = type(result)

					if typeName ~= "function" then
						typeName = type(result)
						typeName = typeName == "table"

						if typeName then
							typeName = arg2 == 0

							if typeName then
								local v5, v6, v7 = pairs(result)
								v2 = v5
								local v8 = v6
								local v9 = v7

								for v2, v8 in v2, v8, v9 do
									typeName = fn177
									local v10 = typeName(v8, arg2 + 1, arg3)

									if v10 then
										return v10
									end
								end
							end
						end
					else
						typeName = fn177
						local v11 = typeName(result, arg2 + 1, arg3)

						if v11 then
							return v11
						end
					end
				end

				return nil
			end

			return nil
		end

		dataModel9 = nil
		v15 = nil

		dataModel10 = function(...)
			local isMatch, header, v5, v6, backgroundColor3
			local packed = dataModel9

			if packed then
				packed = dataModel9

				return packed
			end

			local v = dataModel4
			local grad = dataModel4
			packed, header, v5 = pairs(grad)
			local v2 = v6

			for packed, header in packed, header, v5 do
				isMatch = {}
				local v3 = fn177
				backgroundColor3 = v3(header, 0, isMatch)
				v2 = backgroundColor3

				if backgroundColor3 then
					break
				end
			end

			if not v2 then
				return v6
			end

			local textFrame = v2.TextFrame
			local tbl = {}
			packed = table.pack(v2:GetChildren())

			for backgroundColor3, grad in ipairs(table.unpack(packed, 1, packed.n)) do
				isMatch = grad:IsA("UIStroke")

				if isMatch then
					packed = #tbl
					tbl[packed + 1] = grad
				end
			end

			v5 = { tile = v2, strokes = tbl }
			isMatch = v2:FindFirstChildOfClass("UIGradient")
			v5.grad = isMatch
			isMatch = v2:FindFirstChildOfClass("UIPadding")
			v5.pad = isMatch
			isMatch = textFrame:FindFirstChildOfClass("UIListLayout")
			v5.list = isMatch
			isMatch = textFrame:FindFirstChild("Header")

			if isMatch then
				header = textFrame.Header
				isMatch = header:FindFirstChildOfClass("UIStroke")
			end

			v5.headerStroke = isMatch
			isMatch = textFrame:FindFirstChild("Label")

			if isMatch then
				header = textFrame.Label
				isMatch = header:FindFirstChildOfClass("UIStroke")
			end

			v5.labelStroke = isMatch
			isMatch = textFrame:FindFirstChild("Label")

			if isMatch then
				header = textFrame.Label
				isMatch = header:FindFirstChildOfClass("UIGradient")
			end

			v5.labelGrad = isMatch
			dataModel9 = v5
			packed = dataModel9
			header = {}
			backgroundColor3 = v2.BackgroundColor3
			header.bg = backgroundColor3
			backgroundColor3 = v2.BackgroundTransparency
			header.bgT = backgroundColor3
			backgroundColor3 = packed.grad

			if backgroundColor3 then
				grad = packed.grad
				backgroundColor3 = grad.Rotation
			end

			header.gradRot = backgroundColor3
			backgroundColor3 = packed.grad

			if backgroundColor3 then
				grad = packed.grad
				backgroundColor3 = grad.Transparency
			end

			header.gradT = backgroundColor3
			backgroundColor3 = packed.pad

			if backgroundColor3 then
				grad = packed.pad
				isMatch = not v

				if not isMatch then
					backgroundColor3 = grad.PaddingLeft
					header.padL = backgroundColor3
					backgroundColor3 = packed.pad

					if backgroundColor3 then
						grad = packed.pad
						backgroundColor3 = grad.PaddingRight
					end

					header.padR = backgroundColor3
					backgroundColor3 = packed.list

					if backgroundColor3 then
						grad = packed.list
						backgroundColor3 = grad.Padding
					end

					header.listPad = backgroundColor3
					backgroundColor3 = packed.headerStroke

					if backgroundColor3 then
						grad = packed.headerStroke
						backgroundColor3 = grad.StrokeSizingMode
					end

					header.headerMode = backgroundColor3
					backgroundColor3 = packed.headerStroke

					if backgroundColor3 then
						grad = packed.headerStroke
						backgroundColor3 = grad.Thickness
					end

					header.headerTh = backgroundColor3
					backgroundColor3 = packed.labelStroke

					if backgroundColor3 then
						grad = packed.labelStroke
						backgroundColor3 = grad.StrokeSizingMode
					end
				end
			end

			header.labelMode = backgroundColor3
			backgroundColor3 = packed.labelStroke

			if backgroundColor3 then
				grad = packed.labelStroke
				backgroundColor3 = grad.Thickness
			end

			header.labelTh = backgroundColor3
			backgroundColor3 = packed.labelStroke

			if backgroundColor3 then
				grad = packed.labelStroke

				return grad()
			end

			header.labelT = backgroundColor3
			backgroundColor3 = packed.labelGrad

			if backgroundColor3 then
				packed = packed.labelGrad
				backgroundColor3 = packed.Rotation
			end

			header.labelGradRot = backgroundColor3
			v5 = {}
			header.strokesOn = v5
			v15 = header

			for isMatch, v3 in ipairs(tbl) do
				packed = v15.strokesOn
				header = v3.Enabled
				packed[isMatch] = header
			end

			packed = dataModel9

			return packed
		end

		dataModel3 = function(arg)
			pcall(function(...)
				local padding, keypoint
				local tile = dataModel10
				local v = tile()

				if not v then
					return
				end

				tile = arg
				local flag = tile == "Old Style"
				local v2 = v15
				tile = v.tile

				if flag then
					tile.BackgroundColor3 = Color3.new(0, 0, 0)
					tile.BackgroundTransparency = 0.8
				else
					local bgT = v2.bgT
					tile.BackgroundColor3 = v2.bg
					tile.BackgroundTransparency = bgT
				end

				tile = v.grad

				if tile then
					tile = v.grad
					tile.Rotation = 0
					local grad = v.grad
					local tbl = {}
					keypoint = NumberSequenceKeypoint.new(0, 1)
					padding = NumberSequenceKeypoint.new(0.1, 0)
					tbl[1] = keypoint
					tbl[2] = padding
					tbl[3] = NumberSequenceKeypoint.new(0.9, 0)
					local packed = table.pack(NumberSequenceKeypoint.new(1, 1))
					table.move(packed, 1, packed.n, 4, tbl)
					tile = NumberSequence.new(tbl)

					if not tile then
						tile = v2.gradT
					end

					grad.Transparency = tile
				end

				local strokes = v.strokes

				for tile, keypoint in ipairs(strokes) do
					keypoint.Enabled = not flag
				end

				tile = v.pad

				if tile then
					tile = v.pad
					tile.PaddingLeft = UDim.new(0, 50)
					tile = v.pad
					tile.PaddingRight = UDim.new(0, 50)
				end

				tile = v.list

				if tile then
					tile = v.list
					tile.Padding = UDim.new(0, 5)
				end

				tile = v.headerStroke

				if tile then
					tile = v.headerStroke
					padding = Enum.StrokeSizingMode.FixedSize

					if not Enum.StrokeSizingMode.FixedSize then
						padding = v2.headerMode
					end

					tile.StrokeSizingMode = padding
					tile = v.headerStroke
					tile.Thickness = 2
				end

				tile = v.labelStroke

				if tile then
					tile = v.labelStroke
					padding = Enum.StrokeSizingMode.FixedSize

					if not Enum.StrokeSizingMode.FixedSize then
						padding = v2.labelMode
					end

					tile.StrokeSizingMode = padding
					tile = v.labelStroke
					tile.Thickness = 2
					tile = v.labelStroke
					tile.Transparency = 0.35
				end

				tile = v.labelGrad

				if tile then
					tile = v.labelGrad
					tile.Rotation = 0
				end

				tile = localPlayer.PlayerGui
				local child = tile:FindFirstChild("Text Notifications")

				if child then
					local frame = child:FindFirstChild("Frame")

					if frame then
						local uiListLayout = frame:FindFirstChildOfClass("UIListLayout")

						if uiListLayout then
							keypoint = v2.stackPad

							if keypoint == strokes then
								padding = uiListLayout.Padding
								v2.stackPad = padding
							end

							uiListLayout.Padding = UDim.new(0, 5)

							return
						end
					end
				end
			end)
		end

		dataModel2 = bit32.bxor(n3, 1937286361)
		dataModel11 = dataModel2

		fn178 = function(arg)
			local getItemDataFromItemType = dataModel5.GetItemDataFromItemType

			if dataModel11 + 135687872 ~= 367653820 then
				dataModel11 = bit32.bxor(dataModel11, 1751543033)
			end

			local items = getItemDataFromItemType("Items", arg)

			if items then
				return "Items"
			end

			local v = dataModel5.GetItemDataFromItemType("Fishing Rods", arg)

			if v then
				return "Fishing Rods"
			end

			return "Items"
		end

		v17 = function(...)
			if thread then
				return
			end

			thread = true
			local genv = getgenv()

			local thread2 = task.spawn(function(...)
				local v2
				while 0 < #dataModel6 do
					local v = table.remove(dataModel6, 1)

					pcall(function(...)
						local str = dataModel8
						local v4 = str()

						if v4 then
							local v2
							str = ("Item:%s:%s"):format(v.itemType, tostring(v.itemId))
							v4[str] = v2
						end

						local tbl = { Type = "Item" }
						local itemType = v.itemType
						local v3 = dataModel4
						str = dataModel4.DeliverNotification
						tbl.ItemType = itemType
						tbl.ItemId = v.itemId
						tbl.InventoryItem = v.inventoryItem
						tbl.Quantity = 1
						tbl.CustomDuration = 5
						str(v3, tbl)
					end)

					task.wait(0.6)
				end

				thread = false
				local genv = getgenv()
				genv._fishNotifThread = v2
			end)

			genv._fishNotifThread = thread2
		end

		dataModel2 = getgenv
		dataModel12 = dataModel2()
		dataModel2 = dataModel13.RE_ObtainedNewFishNotification
		n20 = _key0
		n20 = bit32.bxor(n20, 1036472697)
		n20 = bit32.bxor(dataModel11, n20)
		dataModel11 = n20
		dataModel2 = dataModel2.OnClientEvent
		v19 = dataModel2
		ReplicatedStorage2 = dataModel2.Connect
		dataModel2 = ReplicatedStorage2

		v20 = function(itemId, inventoryItem)
			if not itemId then
				return
			end

			local tbl = { itemId = itemId, inventoryItem = inventoryItem }
			local v = fn178(itemId)
			tbl.itemType = v
			table.insert(dataModel6, tbl)
			v17()
		end

		ReplicatedStorage2 = ReplicatedStorage2(v19, v20)
		dataModel12._fishNotifConn = ReplicatedStorage2
	end
end

local function fn137(...)
	local v = fn135
	local v3 = v()

	if not v3 then
		return v
	end

	local ok, result = pcall(function(...)
		return v3:Get("EquippedType")
	end)

	if ok then
		return result == "Fishing Rods"
	end

	return v
end

local function fn138(arg)
	local flag
	for flag = 1, arg do
		flag = fn137
		flag = flag()

		if flag then
			return true
		end

		pcall(function(...)
			local rF_CancelFishingInputs = dataModel13.RF_CancelFishingInputs

			if not rF_CancelFishingInputs then
				return
			end

			rF_CancelFishingInputs:InvokeServer()
		end)

		pcall(function(...)
			local rF_EquipToolFromHotbar = dataModel13.RF_EquipToolFromHotbar

			if not rF_EquipToolFromHotbar then
				return
			end

			rF_EquipToolFromHotbar:FireServer(1)
		end)

		task.wait(0.15)
	end

	flag = fn137
	flag = flag()
	flag = flag == true

	return flag
end

local function fn139(...)
	if not localPlayer.Character then
		return
	end

	local v = fn137()

	if v then
		return
	end

	fn138(12)
end

local v19 = fn9

local function fn140(arg)
	local v6
	local typeName = v19
	local v = typeName()
	typeName = type(v)

	if typeName ~= "function" then
		v12:MakeNotify({
			Title = "Auto Execute",
			Description = "Executor ini tidak support auto execute setelah teleport (queue_on_teleport).",
			Delay = 5,
		})

		return false
	end

	local str = "        if not game:IsLoaded() then game.Loaded:Wait() end\n        if getgenv().__lynxAutoExec == game.JobId then return end\n        getgenv().__lynxAutoExec = game.JobId\n        local LocalPlayer = game:GetService(\"Players\").LocalPlayer\n        local deadline = os.clock() + 60\n        repeat task.wait(0.5)\n            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass(\"Humanoid\")\n        until (hum and hum.Health > 0) or os.clock() > deadline\n        task.wait(1.5)\n        %s\n        local ok, err = pcall(function() loadstring(game:HttpGet(%q))() end)\n        if not ok then warn(\"[AutoExec] Error:\", err) end\n    "
	local format = ("        if not game:IsLoaded() then game.Loaded:Wait() end\n        if getgenv().__lynxAutoExec == game.JobId then return end\n        getgenv().__lynxAutoExec = game.JobId\n        local LocalPlayer = game:GetService(\"Players\").LocalPlayer\n        local deadline = os.clock() + 60\n        repeat task.wait(0.5)\n            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass(\"Humanoid\")\n        until (hum and hum.Health > 0) or os.clock() > deadline\n        task.wait(1.5)\n        %s\n        local ok, err = pcall(function() loadstring(game:HttpGet(%q))() end)\n        if not ok then warn(\"[AutoExec] Error:\", err) end\n    ").format

	if arg then
		v6 = "getgenv().__autoTreasureJoin = true"
	else
		v6 = ""
	end

	format = format(str, v6, "https://raw.githubusercontent.com/4LynxX/Lynx/refs/heads/main/LynxxMain.lua")
	local ok = pcall(v, format)

	return ok
end

dataModel2 = getgenv
dataModel2 = dataModel2()
dataModel2.sharedQueueAutoExecute = fn140
local v20 = fn10
local v35 = nil
dataModel2 = {}
dataModel3 = task.spawn

dataModel4 = function(...)
	while true do
		local length = dataModel2
		length = #length

		if 0 >= length then
			task.wait()
		end

		length = {}
		local v = dataModel2
		dataModel2 = length

		for length, item in ipairs(v) do
			local v2 = item[1]
			task.spawn(v2, table.unpack(item, 2, item.n))
		end

		task.wait()
	end
end

task.spawn(dataModel4)

dataModel3 = function(arg)
	return function(...)
		local packed = table.pack(...)
		local v = dataModel2
		local n = #dataModel2 + 1
		local packed2 = table.pack(table.unpack(packed, 1, packed.n))
		local packed3 = table.pack(arg, table.unpack(packed2, 1, packed2.n))
		v[n] = packed3
	end
end

local dataModel17 = dataModel3

local function fn141(arg, arg4, arg5)
	local rF_UpdateAutoFishingState = dataModel13.RF_UpdateAutoFishingState

	if rF_UpdateAutoFishingState then
		local ok = pcall(rF_UpdateAutoFishingState.InvokeServer, rF_UpdateAutoFishingState, arg)

		if ok then
			if not arg then
				return true
			end

			if not arg4 then
				return true
			end

			if not arg5 then
				return true
			end

			local function fn188(arg)
				if arg then
					return
				end

				local v = arg5()

				if not v then
					return
				end

				task.delay(1, function(...)
					local v = arg5()

					if v then
						local v2 = arg4:Get("AutoFishing")

						if not v2 then
							pcall(rF_UpdateAutoFishingState.InvokeServer, rF_UpdateAutoFishingState, true)

							return
						end
					end
				end)
			end

			local v = dataModel17
			local v2 = arg4
			local onChange = arg4.OnChange

			return onChange(v2, "AutoFishing", v(fn188))
		end
	end

	return nil
end

local flag2 = false
local tbl2 = {}
dataModel3 = {}
tbl2.active = dataModel3
local v36 = nil

dataModel2 = function(arg)
	tbl2.active[arg] = true
end

tbl2.start = dataModel2

dataModel2 = function(arg)
	tbl2.active[arg] = nil
end

tbl2.finish = dataModel2
dataModel2 = _G._blockFlags

dataModel4 = function(arg)
	local flag = arg == "OrbThrowing"

	if not flag then
		return flag
	end

	local v = next(tbl2.active)

	return v ~= nil
end

dataModel2.busy = dataModel4
local tbl3 = { enabled = true }
dataModel2 = {}
dataModel6 = "trench"
dataModel2[1] = "elemental"
dataModel2[2] = "bossevent"
dataModel2[3] = "event"
dataModel2[4] = "trench"
tbl3.order = dataModel2

dataModel3 = {
	elemental = "Elemental Teleport",
	bossevent = "Runic Koi / Lochness",
	event = "Event Teleport",
	trench = "Active Trench",
}

tbl3.labels = dataModel3
dataModel3 = {}
tbl3.probes = dataModel3

dataModel2 = function(arg, arg2)
	local probes = tbl3.probes
	local tbl = tbl3.probes[arg]

	if not tbl then
		tbl = {}
	end

	probes[arg] = tbl
	table.insert(tbl3.probes[arg], arg2)
end

tbl3.register = dataModel2

dataModel2 = function(arg)
	local probes = tbl3.probes
	local tbl = probes[arg]

	if not tbl then
		tbl = {}
	end

	for probes, item in ipairs(tbl) do
		local ok, result = pcall(item)

		if ok then
			if result == true then
				return true
			end
		end
	end

	return false
end

tbl3.live = dataModel2

dataModel2 = function(arg)
	local enabled = tbl3.enabled

	if not enabled then
		return false
	end

	for enabled, item in ipairs(tbl3.order) do
		if item == arg then
			return false
		end

		local v = tbl3.live(item)

		if v then
			return true
		end
	end

	return false
end

tbl3.yields = dataModel2
local tbl4 = { cf = nil }
dataModel3 = {}
tbl4.holders = dataModel3
tbl4.returning = nil
tbl4.trip = 0

local function fn142(...)
	local character = localPlayer.Character

	if not character then
		return character
	end

	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	return humanoidRootPart
end

dataModel2 = function(arg)
	return tbl4.holders[arg] == true
end

tbl4.holds = dataModel2

dataModel2 = function(...)
	local v2
	local v = next(tbl4.holders)

	return v ~= v2
end

tbl4.busy = dataModel2

dataModel2 = function(arg)
	if tbl4.holders[arg] then
		return
	end

	local v = next(tbl4.holders)

	if not v then
		local v2 = fn142()
		local v3 = tbl4
		local returning = tbl4.returning

		if not returning then
			if v2 then
				returning = v2.CFrame

				if not returning then
					returning = tbl4.cf
				end

				v3.cf = returning
				tbl4.returning = nil
				local v4 = tbl4
				v4.trip = v4.trip + 1
				tbl4.holders[arg] = true

				return
			end

			returning = tbl4.cf
		end
	end

	tbl4.holders[arg] = true
end

tbl4.leave = dataModel2

dataModel2 = function(arg)
	if not tbl4.holders[arg] then
		return false
	end

	tbl4.holders[arg] = nil
	local v = next(tbl4.holders)

	if v then
		return false
	end

	local cf = tbl4.cf
	tbl4.cf = nil

	if not cf then
		return false
	end

	tbl4.returning = cf
	local v3 = tbl4
	v3.trip = v3.trip + 1
	local trip = tbl4.trip

	task.spawn(function(...)
		local _key0, v2, v8
		local now = os.clock()

		while true do
			v2 = _G.OrbThrowing

			if not v2 then
				break
			end

			v2 = tbl4.trip

			if v2 ~= trip then
				break
			end

			v2 = os.clock
			v2 = os.clock()
			local n = v2 - now
			v2 = n

			if n >= 120 then
				break
			end

			v2 = task.wait
			task.wait(1)
		end

		local v = fn142()
		v2 = trip

		if tbl4.trip ~= v2 then
			return
		elseif not v then
			return
		end

		local n2 = 321861264

		v2 = function(...)
			v.CFrame = cf + Vector3.new(0, 5, 0)
			v.Anchored = true
		end

		n2 = bit32.bxor(321861264, bit32.bxor(_key0, 2996366716))
		pcall(v2)
		v2 = pcall
		task.spawn(pcall, localPlayer.RequestStreamAroundAsync, localPlayer, cf.Position, 5)
		v2 = _key0
		v2 = v2 ~= 8972313
		task.wait(2.5)

		if not v.Parent then
			return
		end

		v2 = trip

		if tbl4.trip ~= v2 then
			v2 = 311068004

			local function fn198(...)
				v.Anchored = false
			end

			v2 = 452104013
			pcall(fn198)

			return
		end

		v2 = 388229508

		local function fn199(...)
			v.Anchored = false
			v.CFrame = cf
			v.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			v.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end

		v2 = 389185293
		pcall(fn199)
		tbl4.returning = v8
	end)

	return true
end

tbl4.done = dataModel2
dataModel5 = rawget
dataModel3 = _G
dataModel4 = "http"
dataModel2 = rawget
rawget(dataModel3, "http")
v19 = v12
ReplicatedStorage2 = v12.Window
dataModel2 = ReplicatedStorage2
v20 = { Title = "Lynx", Footer = "Fish It" }
ReplicatedStorage2 = ReplicatedStorage2(v19, v20)
v20 = ReplicatedStorage2
v19 = ReplicatedStorage2.AddTab
dataModel2 = v19
local tbl5 = { Name = "Main", Icon = "home" }
v19 = v19(v20, tbl5)
dataModel4 = {}
dataModel3 = { run = 0 }
dataModel4.anim = dataModel3
dataModel4.rod = 0
dataModel4.radar = false
dataModel3 = {}
dataModel4.water = dataModel3
dataModel3 = {}
dataModel4.players = dataModel3
dataModel3 = {}
dataModel4.ability = dataModel3
dataModel2 = v20
v20 = v19:AddSection("Support Features")
dataModel5 = "<font color=\"rgb(90,40,10)\"> \194\183 </font>"

dataModel6 = function(tbl, name, arg, text, arg2, arg3)
	local _key0, _key1
	local playerGui = localPlayer:WaitForChild("PlayerGui")
	local child = playerGui:FindFirstChild(name)

	if child then
		child:Destroy()

		if not tbl then
			return
		end
	elseif not tbl then
		return
	end

	child = bit32.bor(_key0 + 3296807313, 0)

	local function fn189(className, parent, arg, list)
		local n
		local inst = Instance.new(className)

		for n, value in pairs(list) do
			inst[n] = value
		end

		inst.Parent = parent
		n = bit32.bxor(arg, 33818806)

		return n, inst
	end

	local tbl2 = { Name = name }
	child = bit32.bxor(child, bit32.bxor(_key1, 2822788480))
	tbl2.ResetOnSpawn = false
	tbl2.IgnoreGuiInset = true
	tbl2.ZIndexBehavior = Enum.ZIndexBehavior.Global
	tbl2.DisplayOrder = 999999
	local ScreenGui, ScreenGui2 = fn189("ScreenGui", playerGui, _key1 - 3137569784, tbl2)
	local v = ScreenGui2
	local tbl3 = { Size = UDim2.new(0, 0, 0, 30), AutomaticSize = Enum.AutomaticSize.X }
	tbl3.Position = UDim2.new(0.5, 0, 0, arg)
	tbl3.AnchorPoint = Vector2.new(0.5, 0)
	tbl3.BackgroundColor3 = Color3.new(0.07058823853731155, 0.0313725508749485, 0.007843137718737125)
	tbl3.BackgroundTransparency = 0.45
	tbl3.BorderSizePixel = 0
	local Frame, Frame2 = fn189("Frame", ScreenGui2, 130950754, tbl3)
	local v2 = Frame2
	fn189("UIDragDetector", Frame2, 130950754, {})
	local tbl4 = { CornerRadius = UDim.new(1, 0) }
	fn189("UICorner", Frame2, 130950754, tbl4)
	local tbl5 = { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }
	fn189("UIPadding", Frame2, 130950754, tbl5)
	local tbl6 = {}

	local tbl7 = {
		ColorSequenceKeypoint.new(0, Color3.new(0.0313725508749485, 0.01568627543747425, 0.003921568859368563)),
		ColorSequenceKeypoint.new(0.25, Color3.new(0.11764705926179886, 0.0470588244497776, 0.007843137718737125)),
		ColorSequenceKeypoint.new(0.5, Color3.new(0.27450981736183167, 0.10980392247438431, 0.01568627543747425)),
		ColorSequenceKeypoint.new(0.75, Color3.new(0.11764705926179886, 0.0470588244497776, 0.007843137718737125)),
		ColorSequenceKeypoint.new(1, Color3.new(0.0313725508749485, 0.01568627543747425, 0.003921568859368563)),
	}

	tbl6.Color = ColorSequence.new(tbl7)
	fn189("UIGradient", Frame2, 130950754, tbl6)

	local tbl8 = {
		Size = UDim2.new(0.699999988079071, 0, 0, 1),
		Position = UDim2.new(0.15000000596046448, 0, 0, 1),
		BackgroundColor3 = Color3.new(1, 0.6274510025978088, 0.23529411852359772),
		BackgroundTransparency = 0.5,
		BorderSizePixel = 0,
	}

	local Frame3, Frame4 = fn189("Frame", Frame2, 130950754, tbl8)
	local tbl9 = { CornerRadius = UDim.new(1, 0) }
	fn189("UICorner", Frame4, 130950754, tbl9)
	local tbl10 = {}

	local tbl11 = {
		NumberSequenceKeypoint.new(0, 1),
		NumberSequenceKeypoint.new(0.2, 0.3),
		NumberSequenceKeypoint.new(0.5, 0.2),
		NumberSequenceKeypoint.new(0.8, 0.3),
		NumberSequenceKeypoint.new(1, 1),
	}

	tbl10.Transparency = NumberSequence.new(tbl11)
	fn189("UIGradient", Frame4, 130950754, tbl10)

	tbl = {
		Size = UDim2.new(0, 0, 1, 0),
		AutomaticSize = Enum.AutomaticSize.X,
		BackgroundTransparency = 1,
		Text = text,
		TextColor3 = Color3.new(0.8235294222831726, 0.5882353186607361, 0.3137255012989044),
		TextSize = 11,
		Font = Enum.Font.GothamBold,
		RichText = true,
	}

	local TextLabel, TextLabel2 = fn189("TextLabel", v2, 130950754, tbl)

	while v.Parent do
		local ok, result = pcall(arg3)

		if ok then
			if result then
				TextLabel2.Text = result
			end
		end

		task.wait(arg2)
	end
end

thread = { Title = "No Fishing Animation", Default = false }

dataModel7 = function(fn190)
	local _key1, v5
	local anim = dataModel4.anim
	local run = anim.run
	local n = run + 1
	run = n
	anim.run = n
	local char = anim.char

	if char then
		v5 = anim.char
		v5:Disconnect()
		anim.char = nil
	end

	char = anim.track

	if char then
		v5 = anim.track
		v5:Disconnect()
		anim.track = nil

		if not fn190 then
			return
		end
	elseif not fn190 then
		return
	end

	local run2 = anim.run
	local tbl = {}
	local typeName = pairs
	char = ReplicatedStorage.Modules
	char = char.Animations
	run = fn134
	local tbl2 = run(char)

	if not tbl2 then
		tbl2 = {}
	end

	run = tbl2

	for char, run in pairs(tbl2) do
		typeName = type
		typeName = type(char)

		if typeName == "string" then
			local v
			typeName = v
			v = char:match("%s%-%s(.+)$")
		end

		typeName = type
		type(run)
	end

	run = 40696522

	v5 = function(arg)
		if arg.Animation then
			if tbl[arg.Animation.AnimationId] then
				arg:Stop(0)

				return
			end
		end
	end

	char = _key1
	char = bit32.bxor(40696522, char - 878465129)
	run = char
	typeName = 338122349

	fn190 = function(fn200)
		local humanoid = fn200:WaitForChild("Humanoid", 10)

		if humanoid then
			local animator = humanoid:WaitForChild("Animator", 10)

			if animator then
				local animationPlayed = anim.run
				local v = run2

				if animationPlayed ~= v then
					return
				end

				animationPlayed = anim.track

				if animationPlayed then
					anim.track:Disconnect()
				end

				v = anim
				animationPlayed = animator.AnimationPlayed

				fn200 = function(animationTrack)
					task.defer(v5, animationTrack)
				end

				local conn = animationPlayed:Connect(fn200)
				v.track = conn

				for _, animationPlayed in ipairs(animator:GetPlayingAnimationTracks()) do
					v5(animationPlayed)
				end

				return
			end
		end
	end

	typeName = 328951335
	char = localPlayer.CharacterAdded
	local v3 = char:Connect(fn190)
	anim.char = v3
	char = localPlayer
	char = char.Character

	if not char then
		return
	end

	char = localPlayer.Character
	fn190(char)
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Auto Equip Rod", Default = false }

dataModel7 = function(arg)
	local v = dataModel4
	v.rod = v.rod + 1
	local rod = dataModel4.rod

	if arg then
		while dataModel4.rod == rod do
			if not _G.AutoMineActive then
				if not _G.OrbThrowing then
					if not _G.CosmicTrading then
						local v2 = fn137()

						if v2 == false then
							fn138(12)
						end
					end
				end
			end

			task.wait(1)
		end
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Bypass Radar", Default = false }

dataModel7 = function(radar)
	if radar == dataModel4.radar then
		return
	end

	dataModel4.radar = radar
	dataModel13.RF_UpdateFishingRadar:InvokeServer(radar)
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Lock Position", Default = false, NoSave = true }

dataModel7 = function(fn191)
	if dataModel4.lock then
		dataModel4.lock:Disconnect()
		dataModel4.lock = nil

		if not fn191 then
			return
		end
	elseif not fn191 then
		return
	end

	local v = nil
	local v2 = dataModel4
	local heartbeat = RunService.Heartbeat

	fn191 = function(...)
		local v2 = fn142()

		if not v2 then
			return
		end

		local cFrame = v

		if not v then
			cFrame = v2.CFrame
		end

		v = cFrame
		v2.CFrame = v
	end

	local v3 = heartbeat:Connect(fn191)
	v2.lock = v3
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Show Real Ping Panel", Default = false }

dataModel7 = function(arg)
	if dataModel4.fps then
		dataModel4.fps:Disconnect()
		dataModel4.fps = nil
	end

	local n = 0
	local now = os.clock()

	if arg then
		local v = dataModel4
		local heartbeat = RunService.Heartbeat

		local v3 = heartbeat:Connect(function(...)
			n = n + 1
		end)

		v.fps = v3
	end

	local Stats = game:GetService("Stats")
	local performanceStats = Stats:FindFirstChild("PerformanceStats")
	local v4 = fn88

	dataModel6(arg, "LynxPanelMonitor", 14, "-- ms  \194\183  CPU --  \194\183  -- fps", 1, function(...)
		local v14, v5, v7
		if n == 0 then
			local v

			return v
		end

		local v2 = n
		local now3 = os.clock()
		local n4 = math.floor(v2 / (now3 - now))
		local now2 = os.clock()
		n = 0
		now = now2

		if performanceStats then
			v5 = performanceStats.Ping:GetValue()

			if not v5 then
				v14 = localPlayer:GetNetworkPing()
				v5 = v14 * 1000
			end
		else
			v14 = localPlayer:GetNetworkPing()
			v5 = v14 * 1000
		end

		local n2 = math.floor(v5)

		if performanceStats then
			v7 = performanceStats.CPU:GetValue()

			if not v7 then
				v7 = 1000 / math.max(n4, 1)
			end
		else
			v7 = 1000 / math.max(n4, 1)
		end

		local n3 = math.floor(v7)
		local v3 = v4(n2, 50, 100, n2 .. " ms")
		local v42 = dataModel5
		local v5 = v4(n3, 33, 50, n3 .. " ms")
		local v6 = dataModel5
		local v7 = v4(-n4, -50, -30, n4 .. " fps")

		return v3 .. v42 .. "CPU " .. v5 .. v6 .. v7
	end)
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Voidspire Rod Pity Panel", Default = false }

dataModel7 = function(arg)
	local v = fn89

	dataModel6(arg, "LynxPityPanel", 50, "Voidspire Pity  --/--", 1, function(...)
		local sharedVal = ReplicatedStorage.Shared
		sharedVal = sharedVal.FishingRodModifiers
		local format = fn134
		sharedVal = format(sharedVal)
		sharedVal = sharedVal.SECRETPity
		local requirement = sharedVal.Requirement
		sharedVal = fn135
		local tbl = sharedVal()
		format = tbl
		sharedVal = tbl.Get
		tbl = { "Modifiers", "SECRETPity" }
		sharedVal = sharedVal(format, tbl)

		if not sharedVal then
			sharedVal = 0
		end

		tbl = "Voidspire Pity  <font color=\"rgb(255,200,120)\">%s/%s</font>  <font color=\"rgb(80,255,140)\">(%.2f%%)</font>"
		format = ("Voidspire Pity  <font color=\"rgb(255,200,120)\">%s/%s</font>  <font color=\"rgb(80,255,140)\">(%.2f%%)</font>").format
		local v4 = format
		format = v
		local v2 = format(sharedVal)
		format = v
		local v3 = format(requirement)
		sharedVal = sharedVal / requirement

		return v4(tbl, v2, v3, math.min(sharedVal * 100, 100))
	end)
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Disable Cutscenes", Default = false }

dataModel7 = function(noCutscene)
	dataModel4.noCutscene = noCutscene

	if not noCutscene then
		return
	end

	if dataModel4.cutscenePlay then
		return
	end

	local v = fn134(ReplicatedStorage.Controllers.CutsceneController)
	dataModel4.cutscenePlay = v.Play

	noCutscene = function(arg, ...)
		local packed = table.pack(select(2, ...))

		if dataModel4.noCutscene then
			return
		end

		local cutscenePlay = dataModel4.cutscenePlay
		local packed2 = table.pack(table.unpack(packed, 1, packed.n))

		return cutscenePlay(arg, table.unpack(packed2, 1, packed2.n))
	end

	v.Play = noCutscene
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Disable Obtained Fish Notification", Default = false }

dataModel7 = function(noNotif)
	dataModel4.noNotif = noNotif
	local str = "Small Notification"
	local child = localPlayer.PlayerGui:WaitForChild("Small Notification", 5)

	if child then
		if dataModel4.noNotif == noNotif then
			local getPropertyChangedSignal

			if dataModel4.notif then
				dataModel4.notif:Disconnect()
				dataModel4.notif = nil
				child.Enabled = true

				if not noNotif then
					return
				end
			elseif not noNotif then
				return
			end

			child.Enabled = false
			local v = dataModel4
			local flag = not v

			if not flag then
				str = child
				getPropertyChangedSignal = child.GetPropertyChangedSignal
				flag = getPropertyChangedSignal
			end

			getPropertyChangedSignal = flag(str, "Enabled")

			str = getPropertyChangedSignal:Connect(function(...)
				if not child.Enabled then
					return
				end

				child.Enabled = false
			end)

			v.notif = str

			return
		end
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Disable Skin Effect", Default = false }

dataModel7 = function(arg)
	local controllers = ReplicatedStorage.Controllers
	controllers = controllers.VFXController
	local v = fn134
	local v2 = v(controllers)
	local vfx = dataModel4.vfx

	if not vfx then
		vfx = {}
	end

	for controllers, v in pairs(vfx) do
		v2[controllers] = v
	end

	dataModel4.vfx = nil

	if not arg then
		return
	end

	local tbl = {}
	dataModel4.vfx = tbl
	controllers = { "Handle", "RenderAtPoint", "RenderInstance" }

	for arg, item in ipairs(controllers) do
		controllers = dataModel4.vfx
		v = v2[item]
		controllers[item] = v
		v2[item] = fn90
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
dataModel3 = _G
local v38 = v20
tbl5 = v20.AddToggle
dataModel2 = tbl5
local tbl6 = { Title = "Walk On Water", Default = false }

dataModel7 = function(fn192)
	local _key0, raycastParams
	local n = ipairs
	local n2 = dataModel4
	local water = n2.water
	local Workspace = water

	for cf, Workspace in ipairs(water) do
		Workspace:Disconnect()
	end

	Workspace = dataModel4.water
	table.clear(Workspace)
	local cf = dataModel4.platform

	if cf then
		raycastParams = dataModel4.platform
		raycastParams:Destroy()
		dataModel4.platform = nil

		if not fn192 then
			return
		end
	elseif not fn192 then
		return
	end

	local part = Instance.new("Part")
	part.Name = "WW_Part"
	part.Size = Vector3.new(20, 1, 20)
	part.Anchored = true
	part.CanQuery = false
	part.CanTouch = false
	part.Transparency = 1
	part.CastShadow = false
	water = CFrame.new
	Workspace = 0
	n = 0
	cf = CFrame.new(0, -10000, 0)
	part.CFrame = cf
	Workspace = workspace
	part.Parent = workspace
	dataModel4.platform = part
	raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Include
	cf = {}
	Workspace = workspace.Terrain
	cf[1] = Workspace
	raycastParams.FilterDescendantsInstances = cf
	raycastParams.IgnoreWater = false
	Workspace = nil
	n = nil
	water = nil
	n2 = 0
	local n3 = 68127245

	fn192 = function(arg)
		local humanoidRootPart = arg:WaitForChild("HumanoidRootPart", 5)
		local humanoid = arg:WaitForChild("Humanoid", 5)

		if localPlayer.Character ~= arg then
			return
		end

		Workspace = humanoidRootPart
		n = humanoid
		water = nil
	end

	local water2 = dataModel4.water
	cf = localPlayer.CharacterAdded
	n3 = 148611001
	local v = cf:Connect(fn192)
	water2[1] = v
	cf = RunService.Heartbeat
	local water3 = dataModel4.water
	local v5 = cf
	water2 = cf.Connect
	cf = water2
	local n4 = 297169542
	water2 = _key0
	water2 = bit32.bor(water2 + 613229800, 0)
	water2 = bit32.bxor(297169542, water2)

	local function fn193(...)
		if Workspace then
			if n then
				if Workspace.Parent then
					n2 = n2 + 1

					if not (10 > n2) then
						local y, v
						n2 = 0
						local rayResult = workspace:Raycast(Workspace.Position + Vector3.new(0, 40, 0), Vector3.new(0, -200, 0), raycastParams)

						if rayResult then
							if rayResult.Material == Enum.Material.Water then
								y = rayResult.Position.Y

								if not y then
									y = v
								end

								water = y
								local state = n:GetState()

								if water then
									if not Workspace.Anchored then
										if not flag2 then
											if state ~= Enum.HumanoidStateType.Swimming then
												local cf2

												if state == Enum.HumanoidStateType.Freefall then
													if not (Workspace.Position.Y >= water + 2) then
														if not (water - 40 >= Workspace.Position.Y) then
															local v2 = Workspace
															v2.CFrame = v2.CFrame + Vector3.new(0, water + 3.5 - Workspace.Position.Y, 0)
															Workspace.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
														end
													end
												end

												local v3 = part

												if water then
													cf2 = CFrame.new(Workspace.Position.X, water, Workspace.Position.Z)

													if not cf2 then
														cf2 = CFrame.new(0, -10000, 0)
													end
												else
													cf2 = CFrame.new(0, -10000, 0)
												end

												v3.CFrame = cf2

												return
											end
										end
									end
								end
							end

							y = v
						else
							y = v
						end
					end
				end
			end
		end

		part.CFrame = CFrame.new(0, -10000, 0)
	end

	n4 = water2
	water2 = cf(v5, fn193)
	water3[2] = water2
	cf = localPlayer.Character

	if not cf then
		return
	end

	cf = localPlayer.Character
	fn192(cf)
end

tbl6.Callback = dataModel7
tbl5 = tbl5(v38, tbl6)
dataModel3._wowToggleRef = tbl5
thread = { Title = "Auto Equip Diving Gear", Default = false }

dataModel7 = function(packed)
	local v10
	local n = 105
	local flag = dataModel4.diving ~= nil
	local v = fn135()

	if flag then
		dataModel4.diving:Disconnect()
		dataModel4.diving = nil
	end

	if not v then
		return
	elseif packed then
		local v2

		local function fn194(...)
			local v4 = v:Get("EquippedOxygenTankId")

			if v4 == n then
				return
			end

			local v2 = dataModel13.RF_EquipOxygenTank:InvokeServer(105)

			if v2 then
				return
			end

			local v3 = dataModel13.RF_PurchaseGear:InvokeServer(105)

			if not v3 then
				return
			end

			dataModel13.RF_EquipOxygenTank:InvokeServer(105)
		end

		local v7 = nil

		local function fn195(arg)
			if arg == n then
				return
			end

			if v7 then
				return
			end

			v7 = true
			task.wait(0.5)
			v7 = false

			if dataModel4.diving ~= v2 then
				return
			end

			fn194()
		end

		local v8 = dataModel17
		v10 = v
		local onChange = v.OnChange
		packed = table.pack(v8(fn195))
		onChange = onChange(v10, "EquippedOxygenTankId", table.unpack(packed, 1, packed.n))
		dataModel4.diving = onChange
		v2 = onChange
		fn194()

		return
	end

	v10 = v:Get("EquippedOxygenTankId")

	if v10 ~= 105 then
		return
	end

	dataModel13.RF_UnequipOxygenTank:InvokeServer()
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Hide Other Players", Default = false, NoSave = true }

dataModel7 = function(fn196)
	local _key0, hidden2, v9
	local hidden = dataModel4.hidden
	local flag = hidden ~= nil
	local players = dataModel4.players

	for hidden, hidden2 in ipairs(players) do
		hidden2:Disconnect()
	end

	hidden2 = dataModel4
	local players2 = hidden2.players
	table.clear(players2)
	local n = 1953265

	local function fn197(arg)
		local hidden = dataModel4
		hidden = hidden.hidden
		local v = hidden[arg]

		if not v then
			return
		end

		hidden = dataModel4.hidden
		hidden[arg] = nil

		for hidden, value in pairs(v) do
			arg[hidden] = value
		end
	end

	hidden2 = dataModel4.hidden
	players2 = _key0
	players2 = bit32.bxor(1953265, players2 + 27717930)
	n = players2

	if not hidden2 then
		hidden2 = {}
	end

	players = hidden2

	for tbl in pairs(hidden2) do
		fn197(tbl)
	end

	dataModel4.hidden = nil

	if fn196 then
		local tbl = {}
		hidden2 = { Transparency = 1, LocalTransparencyModifier = 1 }
		tbl.BasePart = hidden2
		hidden2 = { Transparency = 1 }
		tbl.Decal = hidden2
		hidden2 = { Scale = Vector3.new(0, 0, 0) }
		tbl.SpecialMesh = hidden2
		hidden2 = { Enabled = false }
		tbl.ParticleEmitter = hidden2
		hidden2 = { Enabled = false }
		tbl.Trail = hidden2
		hidden2 = { Enabled = false }
		tbl.Beam = hidden2
		hidden2 = { Enabled = false }
		tbl.BillboardGui = hidden2
		hidden2 = { Enabled = false }
		tbl.SurfaceGui = hidden2
		players2 = {}
		dataModel4.hidden = players2
		players = 108978018

		fn196 = function(arg)
			local isMatch
			local character = localPlayer.Character

			if dataModel4.hidden[arg] then
				return
			end

			if character then
				isMatch = arg:IsDescendantOf(character)

				if isMatch then
					return
				end
			end

			for k, _ in pairs(tbl) do
				isMatch = arg:IsA(k)

				if isMatch then
					break
				end
			end
		end

		players = 499107200
		v9 = workspace.Characters
		hidden = table.pack(v9:GetDescendants())

		for _, item in ipairs(table.unpack(hidden, 1, hidden.n)) do
			fn196(item)
		end

		hidden2 = dataModel4.players
		hidden = workspace.Characters
		hidden = hidden.DescendantAdded
		local v = hidden:Connect(fn196)
		hidden2[1] = v
		hidden2 = dataModel4.players
		hidden = workspace.Characters
		hidden = hidden.DescendantRemoving
		local v2 = hidden:Connect(fn197)
		hidden2[2] = v2
		v9 = v12

		players2 = {
			Title = "Remove Players",
			Description = "Player lain disembunyikan.",
			Delay = 2,
		}

		v9:MakeNotify(players2)

		return
	elseif flag then
		v9 = v12

		v9:MakeNotify({
			Title = "Remove Players",
			Description = "Player lain ditampilkan kembali.",
			Delay = 2,
		})

		return
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
thread = { Title = "Disable Ability VFX", Default = false }

dataModel7 = function(arg)
	local ability2
	local ability = dataModel4.ability

	for childAdded, ability2 in ipairs(ability) do
		ability2:Disconnect()
	end

	ability2 = dataModel4.ability
	table.clear(ability2)

	if not arg then
		return
	end

	local ability3 = dataModel4.ability
	local childAdded = workspace.ChildAdded
	local conn = childAdded:Connect(fn91)
	ability3[1] = conn
	ability3 = dataModel4.ability
	childAdded = workspace.Characters
	childAdded = childAdded.DescendantAdded
	conn = childAdded:Connect(fn91)
	ability3[2] = conn
	childAdded = not ability2
	childAdded = not childAdded

	if childAdded then
		childAdded = table.pack(workspace:GetChildren())
	end

	for characters, ability in ipairs(table.unpack(childAdded, 1, childAdded.n)) do
		fn91(ability)
	end

	local characters = workspace.Characters
	childAdded = table.pack(characters:GetDescendants())

	for _, item in ipairs(table.unpack(childAdded, 1, childAdded.n)) do
		fn91(item)
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
thread.Callback = dataModel7
dataModel2(dataModel3, thread)
dataModel4 = { enabled = false, conn = nil }
dataModel2 = tbl5
tbl5 = v19:AddSection("Stable Result Good/Perfection")
dataModel5 = { Title = "Stable Result Good/Perfection", Default = false }

thread = function(enabled)
	if enabled == dataModel4.enabled then
		return
	end

	dataModel4.enabled = enabled

	if dataModel4.conn then
		dataModel4.conn:Disconnect()
		dataModel4.conn = nil

		if enabled then
			task.spawn(function(...)
				local v3
				local n = 1
				local n2 = 20
				local v = v3

				for n = n, n2 do
					n = fn135
					v = n()

					if v then
						break
					end

					task.wait(0.5)
				end

				if not v then
					return
				end

				n = dataModel4.enabled

				if not n then
					return
				end

				v3 = dataModel4

				n = fn141(true, v, function(...)
					return dataModel4.enabled
				end)

				v3.conn = n
				n = dataModel4.conn

				if not n then
					return
				end

				n2 = function(...)
					local v1
					localPlayer:SetAttribute("Loading", v1)
				end

				pcall(n2)
			end)

			return
		end
	elseif enabled then
		task.spawn(function(...)
			local v3
			local n = 1
			local n2 = 20
			local v = v3

			for n = n, n2 do
				n = fn135
				v = n()

				if v then
					break
				end

				task.wait(0.5)
			end

			if not v then
				return
			end

			n = dataModel4.enabled

			if not n then
				return
			end

			v3 = dataModel4

			n = fn141(true, v, function(...)
				return dataModel4.enabled
			end)

			v3.conn = n
			n = dataModel4.conn

			if not n then
				return
			end

			n2 = function(...)
				local v1
				localPlayer:SetAttribute("Loading", v1)
			end

			pcall(n2)
		end)

		return
	end

	enabled = fn141
	enabled(false)

	pcall(function(...)
		localPlayer:SetAttribute("Loading", false)
	end)
end

dataModel3 = tbl5
dataModel2 = tbl5.AddToggle
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel2 = v20
v20 = v19:AddSection("Skip Rarity", false)
dataModel10 = { enabled = false, targetRarity = "None", connection = nil }
dataModel2 = getgenv
dataModel2 = dataModel2()

dataModel4 = function(selectedRarity)
	local v5
	local typeName = dataModel10.enabled

	if not typeName then
		return false
	end

	if not selectedRarity then
		return false
	end

	typeName = type(selectedRarity)

	if typeName ~= "table" then
		return false
	end

	typeName = selectedRarity.SelectedRarity

	if not typeName then
		return false
	end

	typeName = ReplicatedStorage.Shared
	typeName = typeName.TierUtility
	local tier = fn134
	typeName = tier(typeName)

	if not typeName then
		return false
	end

	selectedRarity = selectedRarity.SelectedRarity
	local tierFromRarity = typeName:GetTierFromRarity(selectedRarity)

	if not tierFromRarity then
		return false
	end

	typeName = tierFromRarity.Tier

	if not typeName then
		return false
	end

	typeName = {
		"Common",
		"Uncommon",
		"Rare",
		"Epic",
		"Legendary",
		"Mythic",
		"Secret",
		"Forgotten",
	}

	tier = tierFromRarity.Tier
	local v = typeName[tier]

	if not v then
		return false
	end

	local targetRarity = dataModel10.targetRarity
	typeName = type(targetRarity)

	if typeName ~= "table" then
		typeName = type(targetRarity)

		if typeName == "string" then
			typeName = targetRarity:lower()

			if typeName == "none" then
				return false
			end

			v5 = targetRarity:lower()
			typeName = v:lower()

			if v5 ~= typeName then
				return true
			end

			return false
		end
	else
		typeName, tier, v5 = pairs(targetRarity)
		local n = 0
		local flag = false
		local flag2 = false

		for typeName, tier in typeName, tier, v5 do
			local typeName5

			if type(typeName) == "number" then
				typeName5 = tier

				if not tier then
					typeName5 = typeName
				end
			else
				typeName5 = typeName
			end

			if type(typeName) ~= "number" then
				if tier ~= true then
					continue
				end
			end

			if type(typeName5) == "string" then
				n = n + 1
				local v2 = typeName5:lower()
				local v3 = v:lower()

				if v2 == v3 then
					flag = true
				end

				local v4 = typeName5:lower()

				if v4 == "none" then
					flag2 = true
				end
			end
		end

		if not flag then
			if not flag2 then
				if not (0 >= n) then
					return true
				end
			end
		end
	end

	return false
end

dataModel2._shouldSkipRarity = dataModel4

dataModel4 = {
	Title = "Note",
	Content = "This Skip Rarity feature only works for the Legit Fishing, Instant Fishing, and Instant Fast Reel features.",
}

v20:AddParagraph(dataModel4)
dataModel11 = { Title = "Target Rarity" }
dataModel4 = {}
dataModel6 = "Common"
thread = "Uncommon"
str = "Rare"
dataModel7 = "Epic"
dataModel8 = "Legendary"
fn177 = "Mythic"
dataModel9 = "Secret"
v15 = "Forgotten"
dataModel4[1] = "None"
dataModel4[2] = "Common"
dataModel4[3] = "Uncommon"
dataModel4[4] = "Rare"
dataModel4[5] = "Epic"
dataModel4[6] = "Legendary"
dataModel4[7] = "Mythic"
dataModel4[8] = "Secret"
dataModel4[9] = "Forgotten"
dataModel3 = v20
dataModel2 = v20.AddDropdown
dataModel11.Options = dataModel4
dataModel11.Multi = true
dataModel11.Default = "None"

dataModel5 = function(targetRarity)
	dataModel10.targetRarity = targetRarity
end

dataModel11.Callback = dataModel5
dataModel2(dataModel3, dataModel11)
dataModel4 = { Title = "Enable Skip Rarity", Default = false }

dataModel6 = function(enabled)
	dataModel10.enabled = enabled

	if enabled then
		local genv = getgenv()

		if not genv._skipRarityHooked_V8 then
			local network
			local genv2 = getgenv()
			genv2._skipRarityHooked_V8 = true
			local fishingRuntime = ReplicatedStorage.Modules:FindFirstChild("FishingRuntime")

			if fishingRuntime then
				network = fishingRuntime:FindFirstChild("Network")

				if network then
					network = fn134(fishingRuntime.Network)
				end
			else
				network = fishingRuntime
			end

			if type(network) == "table" then
				if network.Cast then
					local cast = network.Cast

					network.Cast = function(...)
						local packed = table.pack(...)
						local v, v2 = cast(table.unpack(packed, 1, packed.n))

						if v then
							local genv = getgenv()
							local v3 = genv._shouldSkipRarity(v2)

							if v3 then
								local genv2 = getgenv()
								local now = os.clock()
								genv2._skipRarityAt = now

								return false
							end
						end

						return v, v2
					end

					local attributeChangedSignal = localPlayer:GetAttributeChangedSignal("FishingCooldownTime")

					attributeChangedSignal:Connect(function(...)
						local v4
						local now = os.clock()
						local genv = getgenv()
						local _skipRarityAt = genv._skipRarityAt

						if not _skipRarityAt then
							_skipRarityAt = 0
						end

						if now - _skipRarityAt >= 3 then
							return
						end

						local attr = localPlayer:GetAttribute("FishingCooldownTime")

						if attr == v4 then
							return
						end

						localPlayer:SetAttribute("FishingCooldownTime", v4)
					end)
				end
			end

			local v = fn134(ReplicatedStorage.Controllers.FishingController)

			if type(v) == "table" then
				if v.SendFishingRequestToServer then
					local sendFishingRequestToServer = v.SendFishingRequestToServer

					v.SendFishingRequestToServer = function(typeName, ...)
						local packed = table.pack(select(2, ...))
						local packed2 = table.pack(table.unpack(packed, 1, packed.n))
						packed = sendFishingRequestToServer(typeName, table.unpack(packed2, 1, packed2.n))
						typeName = type(packed)

						if typeName == "table" then
							typeName = packed.Success

							if typeName then
								typeName = getgenv
								typeName = typeName()
								typeName = typeName._shouldSkipRarity
								typeName = typeName(packed.State)

								if typeName then
									task.spawn(pcall, function(...)
										dataModel13.RF_CancelFishingInputs:InvokeServer()
									end)

									typeName = { Success = false, Message = "Canceled" }

									return typeName
								end
							end
						end

						return packed
					end

					return
				end
			end
		end
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { active = false, autoShaking = false }
dataModel3 = { clickWait = 0.05, shakeDelay = 0.05 }
dataModel4.settings = dataModel3
dataModel4.fishThread = nil
dataModel4.shakeThread = nil
dataModel4.watchConn = nil
dataModel4.respawnConn = nil
dataModel5 = nil
local n4 = bit32.bxor(n3, dataModel)

dataModel6 = function(...)
	if not v36 then
		local controllers = ReplicatedStorage:FindFirstChild("Controllers")

		if controllers then
			local fishingController = controllers:FindFirstChild("FishingController")

			if fishingController then
				local v = require(fishingController)
				v36 = v

				return v36
			end
		end

		return controllers
	end

	return v36
end

thread = function(...)
	if dataModel5 then
		return dataModel5
	end

	local v = fn135()
	dataModel5 = v

	return dataModel5
end

dataModel2 = v20
v20 = v19:AddSection("Legit Fishing", false)
str = { Title = "Shake Delay", Default = "0.05" }

dataModel8 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (0 > n) then
			dataModel4.settings.clickWait = n
			dataModel4.settings.shakeDelay = n

			return
		end
	end
end

dataModel3 = v20
dataModel2 = v20.AddInput
str.Callback = dataModel8
dataModel2(dataModel3, str)
str = { Title = "Enable Legit Fishing", Default = false }

dataModel8 = function(fn201)
	if fn201 then
		if dataModel4.active then
			return
		elseif flag then
			return
		end

		local v = dataModel6()
		local v2 = thread()

		if v then
			if v2 then
				local _key0
				local v3 = dataModel4
				local n = 513192494

				local function fn202(...)
					return dataModel4.active
				end

				local n2 = fn141
				n = bit32.bxor(513192494, bit32.bxor(_key0, 1389542715))
				local v7 = n2(true, v2, fn202)
				v3.watchConn = v7

				if not dataModel4.watchConn then
					return
				end

				flag = true
				dataModel4.active = true
				fn202 = 362198901
				local v8 = dataModel4
				local characterAdded = localPlayer.CharacterAdded

				fn201 = function(arg)
					if not dataModel4.active then
						return
					end

					local humanoid = arg:WaitForChild("Humanoid", 10)

					if humanoid then
						repeat
							task.wait(0.3)
						until not (0 >= humanoid.Health)
					end

					task.wait(1)

					if not dataModel4.active then
						return
					end

					fn139()
				end

				fn202 = 435855341
				local v9 = characterAdded:Connect(fn201)
				v8.respawnConn = v9
				n2 = 85564800
				local v10 = dataModel4

				local function fn203(...)
					fn139()

					while dataModel4.active do
						if not _G.AutoMineActive then
							if not _G.OrbThrowing then
								pcall(function(...)
									local currentGUID = v:GetCurrentGUID()

									if not currentGUID then
										return
									end

									v:RequestFishingMinigameClick()
								end)

								task.wait(dataModel4.settings.clickWait)
							end
						end

						task.wait(1)
					end
				end

				n2 = 341929042
				local thread2 = task.spawn(fn203)
				v10.fishThread = thread2

				return
			end
		end

		return
	elseif dataModel4.active then
		flag = false
		dataModel4.active = false

		if dataModel4.watchConn then
			dataModel4.watchConn:Disconnect()
			dataModel4.watchConn = nil
		end

		if dataModel4.respawnConn then
			dataModel4.respawnConn:Disconnect()
			dataModel4.respawnConn = nil
		end

		if dataModel4.fishThread then
			task.cancel(dataModel4.fishThread)
			dataModel4.fishThread = nil
		end

		fn141(false)

		return
	end
end

dataModel3 = v20
dataModel2 = v20.AddToggle
str.Callback = dataModel8
dataModel2(dataModel3, str)
str = { Title = "Auto Shake (klik terus)", Default = false }

dataModel8 = function(arg)
	if not arg then
		dataModel4.autoShaking = false

		if not dataModel4.shakeThread then
			return
		end

		task.cancel(dataModel4.shakeThread)
		dataModel4.shakeThread = nil

		return
	end

	local v = dataModel6()

	if not v then
		return
	end

	dataModel4.autoShaking = true
	local v2 = dataModel4

	local thread = task.spawn(function(...)
		while dataModel4.autoShaking do
			if not _G.AutoMineActive then
				if not _G.OrbThrowing then
					pcall(function(...)
						v:RequestFishingMinigameClick()
					end)

					task.wait(dataModel4.settings.shakeDelay)
				end
			end

			task.wait(1)
		end
	end)

	v2.shakeThread = thread
end

dataModel3 = v20
dataModel2 = v20.AddToggle
str.Callback = dataModel8
dataModel2(dataModel3, str)
thread = 2.5

str = function(sharedVal, sharedVal2, fishCaughtVisual, fn204, arg)
	local fishingRuntime = ReplicatedStorage.Modules.FishingRuntime
	local fishingController = ReplicatedStorage.Controllers.FishingController
	local core = fishingRuntime.Core
	fishCaughtVisual = require(core)
	local snapshot = fishCaughtVisual:GetSnapshot()
	core = snapshot.Phase

	if core ~= "Idle" then
		return
	elseif sharedVal then
		if arg then
			if arg.origin then
				local delayTime = arg.delayTime

				if not delayTime then
					delayTime = 0
				end

				fishCaughtVisual = fishingController.FishCaughtVisual
				local v = require(fishCaughtVisual)
				task.delay(delayTime, v.playCaughtFishVisual, localPlayer, arg.origin, sharedVal, sharedVal2)
			end
		end

		sharedVal2 = ReplicatedStorage.Shared
		sharedVal2 = sharedVal2.ItemUtility
		local v4 = require(sharedVal2)
		local itemData = v4:GetItemData(sharedVal)

		if itemData then
			local forcedProbability
			local probability = itemData.Probability

			if probability then
				forcedProbability = probability
			else
				local humanoid
				forcedProbability = itemData.ForcedProbability

				if forcedProbability then
					sharedVal = ReplicatedStorage.Shared
					sharedVal = sharedVal.Soundbook
					local v5 = require(sharedVal)
					local sounds = v5.Sounds
					sharedVal = forcedProbability.Chance

					if sharedVal > 0.0005 then
						sharedVal = forcedProbability.Chance

						if sharedVal > 0.004 then
							core = "Catch"
						else
							core = "RareCatch"
						end
					else
						core = "SuperRareCatch"
					end

					local v6 = sounds[core]

					if v6 then
						v6:Play()
					end
				end

				core = ReplicatedStorage.Controllers
				core = core.AnimationController
				sharedVal = require(core)
				sharedVal2 = localPlayer.Character

				if sharedVal2 then
					humanoid = sharedVal2:FindFirstChildOfClass("Humanoid")
				else
					humanoid = sharedVal2
				end

				sharedVal:DestroyActiveAnimationTracks()
				local v7 = sharedVal:IsDisabled("FishCaught")

				if not v7 then
					if humanoid then
						local _key0
						local state = humanoid:GetState()
						core = Enum.HumanoidStateType.Swimming

						if state ~= Enum.HumanoidStateType.Swimming then
							local v8 = sharedVal:PlayAnimation("FishCaught")
							fishCaughtVisual = v8

							if v8 then
								core = 132436882

								fn204 = function(...)
									fishCaughtVisual:AdjustSpeed(2.5)
								end

								core = 115187299
								pcall(fn204)
								fishingController = fishingController.RodEffectCallbacks
								local v9 = require(fishingController)
								fishingController = _key0
								fishingController = fishingController ~= 121235447
								v9.FireAndReplicate("FishCaught", sharedVal2)
							end
						end

						fishingController = 102786806

						sharedVal2 = function(...)
							local tbl = {}
							local v = sharedVal
							tbl[1] = "EquipIdle"
							v:DestroyActiveAnimationTracks(tbl)
							local v2 = require(fishingRuntime.Equipment)
							v2.RefreshIdle()
						end

						fishingController = bit32.bxor(102786806, bit32.bor(_key0 + 3854904083, 0))
						sharedVal2()

						return
					end
				end
			end
		end
	end
end

dataModel7 = function(...)
	local rE_FishCaught = dataModel13.RE_FishCaught

	if not rE_FishCaught then
		local v

		return v
	end

	rE_FishCaught = dataModel13.RE_FishCaught

	return rE_FishCaught.OnClientEvent:Connect(function(...)
		local packed = table.pack(...)
		local packed2 = table.pack(table.unpack(packed, 1, packed.n))
		pcall(str, table.unpack(packed2, 1, packed2.n))
	end)
end

dataModel8 = {
	active = false,
	castMode = "normal",
	completeDelay = 0.04,
	loopThread = nil,
	respawnConn = nil,
	caughtConn = nil,
}

dataModel2 = tbl5
tbl5 = v19:AddSection("Instant Fishing")
fn177 = { Title = "Mode Cast" }
dataModel4 = {}
dataModel6 = "Perfect"
dataModel4[1] = "Normal"
dataModel4[2] = "Perfect"
dataModel3 = tbl5
dataModel2 = tbl5.AddDropdown
fn177.Options = dataModel4
fn177.Default = "Normal"

dataModel5 = function(arg)
	local v = dataModel8
	local v2 = arg:lower()
	v.castMode = v2
end

fn177.Callback = dataModel5
dataModel2(dataModel3, fn177)
dataModel4 = { Title = "Instant Delay", Default = "0.04" }

dataModel6 = function(arg)
	local n = tonumber(arg)

	if not n then
		return
	end

	dataModel8.completeDelay = n
end

dataModel3 = tbl5
dataModel2 = tbl5.AddInput
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Enable Instant", Default = false }

dataModel6 = function(fn205)
	local _key0, v1
	if not fn205 then
		dataModel8.active = false
		v1 = dataModel8.loopThread

		if v1 then
			v1 = task.cancel
			task.cancel(dataModel8.loopThread)
			v1 = dataModel8
			v1.loopThread = nil
		end

		v1 = dataModel8.respawnConn

		if v1 then
			dataModel8.respawnConn:Disconnect()
			dataModel8.respawnConn = nil
		end

		v1 = dataModel8.caughtConn

		if v1 then
			dataModel8.caughtConn:Disconnect()
			dataModel8.caughtConn = nil
		end

		v1 = 81333462

		local function fn206(...)
			dataModel13.RF_CancelFishingInputs:InvokeServer()
		end

		v1 = 322800953
		v20(fn206)

		return
	end

	v1 = dataModel8.active

	if v1 then
		return
	end

	v1 = dataModel13.IsInitialized

	if not v1 then
		return
	end

	dataModel8.active = true
	v1 = dataModel8.respawnConn

	if v1 then
		dataModel8.respawnConn:Disconnect()
		dataModel8.respawnConn = nil
	end

	v1 = dataModel8.caughtConn

	if v1 then
		dataModel8.caughtConn:Disconnect()
	end

	v1 = dataModel8
	local v = dataModel7()
	v1.caughtConn = v
	v1 = localPlayer
	v1 = v1.CharacterAdded
	local v2 = dataModel8
	local v3 = v1
	local connect = v1.Connect
	v1 = connect
	local n = 485910709

	fn205 = function(arg)
		if not dataModel8.active then
			return
		end

		local humanoid = arg:WaitForChild("Humanoid", 10)

		if humanoid then
			repeat
				task.wait(0.3)
			until not (0 >= humanoid.Health)
		end

		task.wait(1)

		if not dataModel8.active then
			return
		end

		fn139()
	end

	local n2 = _key0
	n2 = bit32.bxor(485910709, n2 - 104414836)
	n = n2
	connect = connect(v3, fn205)
	v2.respawnConn = connect
	v1 = dataModel8
	n2 = 212579523

	local function fn207(...)
		local ok = fn139
		ok()
		ok = dataModel8.active

		if not ok then
			return
		end

		while true do
			ok = dataModel8.active

			if not ok then
				break
			end

			ok = _G.AutoMineActive

			if not ok then
				ok = _G.OrbThrowing

				if not ok then
					ok = dataModel13.IsInitialized

					if ok then
						local n, v
						ok = os.clock
						local now = os.clock()
						ok = task.spawn
						local n22 = 112865553

						local function result(...)
							local v1
							dataModel13.RF_ChargeFishingRod:InvokeServer(v1, v1, now, v1)
						end

						n22 = 363285779
						task.spawn(result)
						ok = dataModel8.castMode
						ok = ok == "perfect"

						if ok then
							n = 0.95
						else
							n = 0
						end

						v35 = n
						local n3 = 528715634

						local function fn225(...)
							local v = dataModel13

							return v.RF_RequestMinigame:InvokeServer(-1.2, n, now)
						end

						local v5 = v20
						ok = v5
						result = fn225
						n3 = 430459529
						ok, result, v = v5(fn225)

						if ok then
							if result then
								ok = getgenv
								ok = ok()
								ok = ok._shouldSkipRarity

								if ok then
									ok = getgenv
									ok = ok()
									local _shouldSkipRarity = ok._shouldSkipRarity
									ok = pcall
									result = _shouldSkipRarity
									ok, result = pcall(_shouldSkipRarity, v)

									if ok then
										if result then
											local _key0
											ok = 232293063

											result = function(...)
												local v = dataModel13

												return v.RF_CancelFishingInputs:InvokeServer()
											end

											ok = bit32.bxor(232293063, bit32.bor(_key0 + 1848731260, 0))
											v20(result)
										end
									end
								end
							end
						end

						ok = dataModel8.completeDelay

						if not (0 >= ok) then
							ok = task.wait
							result = dataModel8.completeDelay
							task.wait(result)
						end

						ok = task.spawn
						result = 115719287

						local function fn226(...)
							dataModel13.RE_FishingCompleted:FireServer()
						end

						result = 286350078
						task.spawn(fn226)
						ok = task.wait
						task.wait(0.1)
					else
						ok = task.wait
						task.wait(1)
					end
				end
			end

			ok = task.wait
			task.wait(1)
		end
	end

	n2 = 336492886
	local thread = task.spawn(fn207)
	v1.loopThread = thread
end

dataModel3 = tbl5
dataModel2 = tbl5.AddToggle
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel8 = { active = false, castMode = "normal" }
dataModel3 = { completeDelay = 0.02, baitSpeed = 99999, notifMult = 1.3 }
dataModel8.settings = dataModel3
dataModel8.loopThread = nil
dataModel8.animThread = nil
dataModel8.respawnConn = nil
dataModel3 = {}
dataModel8.connections = dataModel3
dataModel8.curveUtil = nil
dataModel8.origCurve = nil
dataModel8.notifCtrl = nil
dataModel8.origDeliver = nil
dataModel8.notifHooked = false
dataModel2 = v20
v20 = v19:AddSection("Instant Fast Reel [BETA]", false)
fn177 = { Title = "Mode", Default = "normal" }
dataModel4 = {}
dataModel6 = "perfect"
dataModel4[1] = "normal"
dataModel4[2] = "perfect"
dataModel3 = v20
dataModel2 = v20.AddDropdown
fn177.Options = dataModel4

dataModel5 = function(castMode)
	dataModel8.castMode = castMode
end

fn177.Callback = dataModel5
dataModel2(dataModel3, fn177)
dataModel4 = { Title = "Complete Delay", Default = "0.02" }

dataModel6 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (0 > n) then
			dataModel8.settings.completeDelay = n

			return
		end
	end
end

dataModel3 = v20
dataModel2 = v20.AddInput
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Instant Fast Reel", Default = false }

dataModel6 = function(fn208)
	local _key0, _key1, childAdded, childAdded2, childAdded3, thread, thread2, loopThread, tbl, v4
	local n = 441968165

	if not fn208 then
		flag = false
		dataModel8.active = false
		childAdded = dataModel8.loopThread

		if childAdded then
			loopThread = dataModel8.loopThread
			task.cancel(loopThread)
			dataModel8.loopThread = nil
		end

		thread = dataModel8
		childAdded = thread.animThread

		if childAdded then
			loopThread = dataModel8.animThread
			task.cancel(loopThread)
			dataModel8.animThread = nil
		end

		childAdded = dataModel8.respawnConn

		if childAdded then
			childAdded2 = dataModel8.respawnConn
			childAdded2:Disconnect()
			dataModel8.respawnConn = nil
		end

		childAdded = dataModel8.curveUtil

		if childAdded then
			childAdded = dataModel8.origCurve

			if childAdded then
				loopThread = function(...)
					dataModel8.curveUtil.GetCurveBetween = dataModel8.origCurve
				end

				pcall(loopThread)
				dataModel8.curveUtil = nil
				childAdded = dataModel8
				childAdded2 = _key1
				local n2 = 441968165 + childAdded2
				childAdded2 = n2
				childAdded.origCurve = nil
				n = bit32.bor(bit32.bor(n2, 0) + 2339321646, 0)
			end
		end

		childAdded = dataModel8.notifHooked

		if childAdded then
			childAdded = dataModel8.notifCtrl

			if childAdded then
				childAdded = dataModel8
				childAdded2 = n == 642544
				childAdded = childAdded.origDeliver

				if childAdded then
					loopThread = function(...)
						dataModel8.notifCtrl.DeliverNotification = dataModel8.origDeliver
					end

					pcall(loopThread)
					dataModel8.notifHooked = false
					dataModel8.origDeliver = nil
				end
			end
		end

		loopThread = dataModel8.connections
		thread2 = ipairs

		for thread2, tbl in ipairs(loopThread) do
			tbl:Disconnect()
		end

		thread = {}
		dataModel8.connections = thread
		thread = 73749009

		loopThread = function(...)
			dataModel13.RF_CancelFishingInputs:InvokeServer()
		end

		childAdded2 = _key0
		childAdded2 = bit32.bor(childAdded2 + 488908759, 0)
		childAdded2 = bit32.bxor(73749009, childAdded2)
		thread = childAdded2
		pcall(loopThread)
		childAdded3 = v12
		childAdded2 = { Title = "Instant Fast Reel", Description = "Dimatikan.", Delay = 2 }
		childAdded3:MakeNotify(childAdded2)

		return
	end

	childAdded = dataModel13.IsInitialized

	if not childAdded then
		v4 = v12
		v4:MakeNotify({ Title = "IFR", Description = "NetEvents belum siap.", Delay = 2 })

		return
	end

	childAdded = flag

	if childAdded then
		return
	end

	childAdded2 = ipairs
	childAdded = dataModel8
	childAdded3 = childAdded.connections

	for childAdded, loopThread in ipairs(childAdded3) do
		loopThread:Disconnect()
	end

	thread = {}
	dataModel8.connections = thread
	flag = true
	dataModel8.active = true

	loopThread = function(...)
		local v = require(ReplicatedStorage.Modules.Util.CurveUtil)
		dataModel8.curveUtil = v
		dataModel8.origCurve = v.GetCurveBetween

		v.GetCurveBetween = function(arg)
			if dataModel8.active then
				if dataModel8.origCurve then
					local cf
					local finish = arg.finish

					if not finish then
						finish = arg.finish
					end

					local baitSpeed = dataModel8.settings.baitSpeed

					if baitSpeed then
						if 99 > baitSpeed then
							local v = dataModel8.origCurve(arg)
							local length = #v
							cf = dataModel8.settings
							cf = cf.baitSpeed
							cf = length / cf
							finish = table.pack(math.floor(cf))
							local n = math.max(2, table.unpack(finish, 1, finish.n))
							local tbl = {}
							cf = 1
							finish = n

							for cf = cf, finish do
								cf = (cf - 1) / (n - 1)
								cf = cf * (length - 1)
								cf = math.round(cf)
								cf = math.clamp(cf + 1, 1, length)
								cf = v[cf]
								table.insert(tbl, cf)
							end

							return tbl
						end
					end

					local tbl2 = {}
					cf = CFrame.new(finish)
					finish = table.pack(CFrame.new(finish))
					tbl2[1] = cf
					table.move(finish, 1, finish.n, 2, tbl2)

					return tbl2
				end
			end

			if dataModel8.origCurve then
				local v2 = dataModel8.origCurve(arg)

				if v2 then
					return v2
				end
			end

			return {}
		end
	end

	pcall(loopThread)
	thread2 = 373040157

	loopThread = function(...)
		local v = require(ReplicatedStorage.Controllers.TextNotificationController)
		dataModel8.notifCtrl = v
		dataModel8.origDeliver = v.DeliverNotification
		dataModel8.notifHooked = true

		v.DeliverNotification = function(arg, arg2)
			local tbl = table.clone(arg2)

			if tbl.CustomDuration then
				tbl.CustomDuration = tbl.CustomDuration * dataModel8.settings.notifMult
			else
				local n

				if tbl.Type ~= "Location" then
					n = 3

					if tbl.Type == "Event" then
						n = 5
					end
				else
					n = 4
				end

				tbl.CustomDuration = n * dataModel8.settings.notifMult
			end

			return dataModel8.origDeliver(arg, tbl)
		end
	end

	thread = _key0
	thread = bit32.bxor(373040157, thread - 3616613009)
	thread2 = thread
	pcall(loopThread)
	tbl = { ["Bait Dive"] = true, ["Water Impact"] = true }
	local cosmeticFolder = workspace:WaitForChild("CosmeticFolder", 10)

	if cosmeticFolder then
		local isMatch = cosmeticFolder:IsA("Folder")

		if isMatch then
			thread = ipairs
			childAdded = table.pack(cosmeticFolder:GetChildren())
			childAdded3 = childAdded

			for childAdded2, childAdded3 in ipairs(table.unpack(childAdded, 1, childAdded.n)) do
				childAdded = childAdded3.Name
				childAdded = tbl[childAdded]

				if childAdded then
					childAdded3.Parent = nil
				end
			end

			childAdded = dataModel8
			childAdded2 = _key1
			childAdded2 = bit32.bor(childAdded2, 2052580901)
			thread = childAdded.connections
			childAdded = cosmeticFolder.ChildAdded

			fn208 = function(child)
				if dataModel8.active then
					if tbl[child.Name] then
						child.Parent = nil

						return
					end
				end
			end

			table.insert(thread, childAdded:Connect(fn208))
		end
	end

	loopThread = _key1
	local n3 = bit32.bor(441968165 + loopThread, 0)
	loopThread = dataModel8.connections
	thread = dataModel7
	thread = table.pack(thread())
	table.insert(loopThread, table.unpack(thread, 1, thread.n))
	childAdded = dataModel8.respawnConn

	if childAdded then
		thread = dataModel8.respawnConn
		thread:Disconnect()
		dataModel8.respawnConn = nil
	end

	loopThread = dataModel8
	childAdded = localPlayer.CharacterAdded
	childAdded2 = 121599335

	fn208 = function(child)
		if not dataModel8.active then
			return
		end

		local humanoid = child:WaitForChild("Humanoid", 10)

		if humanoid then
			repeat
				task.wait(0.3)
			until not (0 >= humanoid.Health)
		end

		task.wait(1)

		if not dataModel8.active then
			return
		end

		fn139()
	end

	childAdded3 = bit32.bxor(n3, 2661215853)
	childAdded3 = bit32.bxor(121599335, childAdded3)
	childAdded2 = childAdded3
	local conn = childAdded:Connect(fn208)
	loopThread.respawnConn = conn
	childAdded = dataModel8
	thread = task.spawn

	childAdded3 = function(...)
		while true do
			local humanoid = dataModel8.active

			if not humanoid then
				break
			end

			humanoid = _G.AutoMineActive

			if not humanoid then
				humanoid = _G.OrbThrowing
				local animator = not humanoid

				if animator then
					local character = localPlayer.Character

					if character then
						humanoid = character:FindFirstChildOfClass("Humanoid")

						if humanoid then
							animator = humanoid:FindFirstChildOfClass("Animator")

							if animator then
								for humanoid, animator in pairs(animator:GetPlayingAnimationTracks()) do
									local v = animator.Name:find("Reel")

									if v then
										animator:Stop(0)
									else
										local v2 = animator.Name:find("Fish")

										if v2 then
											if animator.Name ~= "FishCaught" then
												animator:Stop(0)
											end
										end
									end
								end
							end
						end
					end
				end
			end

			task.wait(0.3)
		end
	end

	thread = task.spawn(childAdded3)
	childAdded.animThread = thread
	childAdded = dataModel8
	thread = task.spawn
	childAdded3 = 233534456

	v4 = function(...)
		local ok = fn139
		ok()
		ok = dataModel8
		ok = ok.active

		if not ok then
			return
		end

		while true do
			ok = dataModel8.active

			if not ok then
				break
			end

			ok = _G.AutoMineActive

			if not ok then
				ok = _G.OrbThrowing

				if not ok then
					ok = dataModel13.IsInitialized

					if ok then
						local _key1, n, v, v5
						ok = os.clock
						local now = os.clock()
						local n2 = 404327242

						ok = function(...)
							local v1
							dataModel13.RF_ChargeFishingRod:InvokeServer(v1, v1, now, v1)
						end

						n2 = bit32.bxor(404327242, bit32.bxor(_key1, 132413056))
						v20(ok)
						ok = dataModel8.castMode
						ok = ok == "perfect"

						if ok then
							n = 0.95
						else
							n = 0
						end

						v35 = n
						local n3 = 395217015

						local function fn227(...)
							local packed = table.pack(dataModel13.RF_RequestMinigame:InvokeServer(-1.2, n, now))

							return packed
						end

						local v6 = v20
						ok = v6
						n3 = 397219479
						ok, v, v5 = v6(fn227)

						if ok then
							if v then
								ok = getgenv
								ok = ok()
								ok = ok._shouldSkipRarity

								if ok then
									local result
									ok = getgenv
									ok = ok()
									local _shouldSkipRarity = ok._shouldSkipRarity
									ok = pcall
									ok, result = pcall(_shouldSkipRarity, v5)

									if ok then
										if result then
											ok = 61484364

											local function fn228(...)
												local packed = table.pack(dataModel13.RF_CancelFishingInputs:InvokeServer())

												return packed
											end

											ok = 107414918
											v20(fn228)
										end
									end
								end
							end
						end

						ok = task.wait
						task.wait(dataModel8.settings.completeDelay)
						ok = 443962238

						local function fn229(...)
							dataModel13.RE_FishingCompleted:FireServer()
						end

						ok = 164082515
						v20(fn229)
						task.wait(0.1)
					else
						ok = task.wait
						task.wait(1)
					end
				end
			end

			ok = task.wait
			task.wait(1)
		end
	end

	local n4 = _key1
	n4 = bit32.bor(n4 + 2814618123, 0)
	n4 = bit32.bxor(233534456, n4)
	childAdded3 = n4
	thread = task.spawn(v4)
	childAdded.loopThread = thread
	v4 = v12
	thread = { Title = "Instant Fast Reel" }
	n4 = "Mode: " .. dataModel8.castMode
	loopThread = v4
	childAdded = v4.MakeNotify
	thread.Description = n4
	thread.Delay = 2
	childAdded(loopThread, thread)
end

dataModel3 = v20
dataModel2 = v20.AddToggle
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)

dataModel8 = {
	active = false,
	completeDelay = 0.04,
	spamDelay = 0.1,
	loopThread = nil,
	fishConn = nil,
	playFXConn = nil,
	onChangeConn = nil,
	notifConn = nil,
	origSet = nil,
	hooksReady = false,
}

fn177 = nil
dataModel9 = nil
v15 = nil
dataModel10 = nil

dataModel11 = function(...)
	if not fn177 then
		pcall(function(...)
			local v = fn134(ReplicatedStorage.Areas)
			fn177 = v
		end)
	end

	return fn177
end

fn178 = function(...)
	if not dataModel9 then
		pcall(function(...)
			local v = fn134(ReplicatedStorage.Tiers)
			dataModel9 = v
		end)
	end

	return dataModel9
end

v17 = function(...)
	if not v15 then
		pcall(function(...)
			local v = fn134(ReplicatedStorage.Items)
			v15 = v
		end)
	end

	return v15
end

dataModel12 = function(...)
	if not dataModel10 then
		local v = fn135()
		dataModel10 = v
	end

	return dataModel10
end

local n5 = 2
local flag3 = false
n20 = false
local dataModel14 = 0
packed = 0
local n6 = 0
local dataModel15 = false
local dataModel16 = false
dataModel4 = {}
_G._lynxVisualUUIDs = dataModel4
local tbl7 = { [559] = true, [257] = true, [948] = true }
dataModel3 = _key0
local n7 = bit32.bxor(n4, dataModel3)
tbl7[978] = true
tbl7[979] = true
tbl7[1281] = true
tbl7[1282] = true
tbl7[1283] = true
local tbl8 = {}
dataModel3 = ColorSequence.new
dataModel3 = ColorSequence.new(Color3.new(1, 0.9803921580314636, 0.9647058844566345))
tbl8[1] = dataModel3
dataModel3 = ColorSequence.new
dataModel4 = _key0
dataModel4 = bit32.rshift(dataModel4, 15)
dataModel3 = ColorSequence.new(Color3.new(0.7647058963775635, 1, 0.3333333432674408))
tbl8[2] = dataModel3
dataModel3 = ColorSequence.new
dataModel3 = ColorSequence.new(Color3.new(0.3333333432674408, 0.6352941393852234, 1))
tbl8[3] = dataModel3
dataModel3 = ColorSequence.new
dataModel3 = ColorSequence.new(Color3.new(0.6980392336845398, 0.4470588266849518, 0.9686274528503418))
tbl8[4] = dataModel3
dataModel4 = ColorSequence.new
v20 = {}
dataModel2 = ColorSequenceKeypoint.new
tbl5 = ColorSequenceKeypoint.new(0, Color3.new(1, 0.7215686440467834, 0.16470588743686676))
dataModel2 = ColorSequenceKeypoint.new
v38 = ColorSequenceKeypoint.new(0.6, Color3.new(1, 0.7215686440467834, 0.16470588743686676))
dataModel2 = ColorSequenceKeypoint.new
tbl6 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(1, 0.9098039269447327, 0.5568627715110779)))
v20[1] = tbl5
v20[2] = v38
table.move(tbl6, 1, tbl6.n, 3, v20)
dataModel2 = dataModel4(v20)
tbl8[5] = dataModel2
dataModel4 = ColorSequence.new
tbl5 = {}
dataModel2 = ColorSequenceKeypoint.new
v38 = ColorSequenceKeypoint.new(0, Color3.new(1, 0.0941176488995552, 0.0941176488995552))
dataModel2 = ColorSequenceKeypoint.new
tbl6 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(0.4000000059604645, 0, 0)))
tbl5[1] = v38
table.move(tbl6, 1, tbl6.n, 2, tbl5)
dataModel2 = dataModel4(tbl5)
tbl8[6] = dataModel2
dataModel4 = ColorSequence.new
tbl5 = {}
dataModel2 = ColorSequenceKeypoint.new
v38 = ColorSequenceKeypoint.new(0, Color3.new(0.09019608050584793, 1, 0.5921568870544434))
dataModel2 = ColorSequenceKeypoint.new
tbl6 = table.pack(ColorSequenceKeypoint.new(1, Color3.new(0.04313725605607033, 0.5843137502670288, 1)))
tbl5[1] = v38
table.move(tbl6, 1, tbl6.n, 2, tbl5)
dataModel2 = dataModel4(tbl5)
tbl8[7] = dataModel2

local function fn143(...)
	local playFXConn = dataModel8.playFXConn

	if playFXConn then
		return
	end

	playFXConn = dataModel13.RE_PlayFishEffect

	if not playFXConn then
		return
	end

	local v = dataModel8
	local onClientEvent = playFXConn.OnClientEvent

	playFXConn = onClientEvent:Connect(function(arg, arg2, arg3)
		if arg == localPlayer then
			if not flag3 then
				if type(arg3) == "number" then
					if not (0 >= arg3) then
						n5 = arg3

						return
					end
				end
			end
		end
	end)

	v.playFXConn = playFXConn
end

local function fn144(arg)
	if dataModel15 then
		return
	end

	dataModel15 = true
	dataModel14 = dataModel14 + arg
	packed = packed + arg
	n6 = n6 + arg

	if not (10 >= dataModel14) then
		dataModel14 = 1
	end

	if not (40 >= packed) then
		packed = 1
	end

	local v = dataModel12()

	if v then
		dataModel16 = true

		pcall(function(...)
			v:_set("Modifiers.Golden", dataModel14)
		end)

		pcall(function(...)
			v:_set("Modifiers.Rainbow", packed)
		end)

		pcall(function(...)
			v:_set("InventoryNotifications.Fish", n6)
		end)

		dataModel16 = false
	end

	dataModel15 = false
end

local tbl9 = { name = nil, count = 0, left = 0 }
dataModel3 = {}
tbl9.real = dataModel3
dataModel3 = ReplicatedStorage.Abilities
dataModel3 = fn134(dataModel3)

if not dataModel3 then
	dataModel3 = {}
end

tbl9.list = dataModel3

dataModel2 = function(...)
	local v5, v7
	local v = dataModel12
	v = v()
	local real = tbl9.real
	local equipped = real.Equipped

	if v then
		local tbl = { "Abilities", "Inventory" }
		real = v:Get(tbl)
		v5 = real

		if not real then
			v5 = {}
		end
	else
		v5 = {}
	end

	for v, real in ipairs(v5) do
		if real.UUID == equipped then
			break
		end
	end

	v = tbl9
	local list = tbl9.list
	list = list[equipped]

	if list then
		if not equipped then
			equipped = v7
		end
	else
		equipped = v7
	end

	v.name = equipped
end

tbl9.resolve = dataModel2
dataModel2 = _key0
local n8 = bit32.bxor(n7, dataModel2)

dataModel2 = function(...)
	local equipped = tbl9.real.Equipped
	local tbl = { Equipped = equipped }
	tbl.CurrentRolls = tbl9.count

	if 0 >= tbl9.left then
		equipped = ""
	elseif not equipped then
		equipped = ""
	end

	tbl.Active = equipped
	tbl.ActiveRollsRemaining = tbl9.left

	return tbl
end

tbl9.fake = dataModel2

dataModel2 = function(list)
	local flag = dataModel12
	local v = flag()
	flag = not v

	if flag then
		return
	end

	dataModel16 = true

	for flag, value in pairs(list) do
		pcall(function(...)
			local tbl = {}
			local v2 = v
			tbl[1] = "Abilities"
			tbl[2] = flag
			v2:_set(tbl, value)
		end)
	end

	dataModel16 = false
end

tbl9.write = dataModel2

dataModel2 = function(arg)
	local tbl = table.clone(arg)
	local equipped = arg.Equipped

	if equipped ~= nil then
		equipped = arg.Equipped
		local real = tbl9.real
		real = real.Equipped

		if equipped ~= real then
			equipped = tbl9.left

			if not (0 >= equipped) then
				equipped = tbl9.aura
				equipped("")
			end

			equipped = tbl9.real
			local equipped2 = arg.Equipped
			equipped.Equipped = equipped2
			equipped2 = tbl9
			tbl9.count = 0
			equipped2.left = 0
			equipped = tbl9.resolve
			equipped()
		end
	end

	local name = tbl9.name

	if name then
		equipped = tbl9.fake
		name = equipped()
	end

	for equipped in pairs(tbl9.real) do
		if arg[equipped] ~= nil then
			tbl9.real[equipped] = arg[equipped]

			if name then
				tbl[equipped] = name[equipped]
			end
		end
	end

	return tbl
end

tbl9.swap = dataModel2

dataModel2 = function(arg)
	pcall(function(...)
		firesignal(dataModel13.RE_SetAbilityAura.OnClientEvent, localPlayer, arg)
	end)
end

tbl9.aura = dataModel2

dataModel2 = function(...)
	local v = tbl9.list[tbl9.name]
	local v2 = tbl9
	local v3 = tbl9
	local numOfRollsEffectStays = v.NumOfRollsEffectStays

	if not numOfRollsEffectStays then
		numOfRollsEffectStays = 0
	end

	v2.count = 0
	v3.left = numOfRollsEffectStays
	local write = tbl9.write
	write(tbl9.fake())

	if v.Aura then
		if v.Aura.Persistent then
			tbl9.aura(tbl9.name)

			return
		end
	end
end

tbl9.activate = dataModel2

dataModel2 = function(arg)
	if not tbl9.name then
		return
	end

	local flag = tbl9.left > 0

	local ok, result = pcall(function(...)
		local v = fn134(ReplicatedStorage.Shared.ClassAssetUtility)

		return v.shouldPlayCatchEffect(tbl9.name, flag)
	end)

	if ok then
		if not result then
			return
		end
	elseif not flag then
		return
	end

	if tbl9.vfx then
		task.spawn(pcall, tbl9.vfx, tbl9.name, localPlayer, arg)

		return
	end

	pcall(function(...)
		firesignal(dataModel13.RE_PlayAbilityVFX.OnClientEvent, tbl9.name, localPlayer, arg)
	end)
end

tbl9.effect = dataModel2

dataModel2 = function(...)
	if not tbl9.name then
		tbl9.resolve()
	end

	if tbl9.name then
		local v = tbl9.list[tbl9.name]

		if v then
			local castNumberTrigger = v.CastNumberTrigger

			if castNumberTrigger then
				if not (castNumberTrigger > 0) then
					return
				end

				if 0 >= tbl9.left then
					local v2 = tbl9
					v2.count = v2.count + 1

					if not (castNumberTrigger > tbl9.count) then
						tbl9.activate()

						return
					end
				else
					local v3 = tbl9
					v3.left = v3.left - 1

					if tbl9.left == 0 then
						tbl9.aura("")
					end
				end

				local write = tbl9.write
				write(tbl9.fake())

				return
			end
		end
	end
end

tbl9.step = dataModel2

dataModel2 = function(arg)
	local tbl = arg:Get("Abilities")

	if not tbl then
		tbl = {}
	end

	local vfx = tbl9
	local tbl2 = {}
	local result = tbl.Equipped

	if not result then
		result = ""
	end

	tbl2.Equipped = result
	result = tbl.CurrentRolls

	if not result then
		result = 0
	end

	tbl2.CurrentRolls = result
	result = tbl.Active

	if not result then
		result = ""
	end

	tbl2.Active = result
	result = tbl.ActiveRollsRemaining

	if not result then
		result = 0
	end

	tbl2.ActiveRollsRemaining = result
	vfx.real = tbl2
	vfx = tbl9
	tbl2 = arg._update
	vfx.origUpdate = tbl2
	local n = 285973215

	local function fn209(arg, tbl, arg2)
		if type(arg2) ~= "table" then
			if arg2 == nil then
				if type(tbl) == "table" then
					if type(tbl.Abilities) == "table" then
						tbl = table.clone(tbl)
						local v = tbl9.swap(tbl.Abilities)
						tbl.Abilities = v
					end
				end
			end
		else
			if type(tbl) ~= "table" then
				if tbl == "Abilities" then
					arg2 = tbl9.swap(arg2)
				end

				return tbl9.origUpdate(arg, tbl, arg2)
			elseif #tbl ~= 1 then
				if tbl ~= "Abilities" then
					return tbl9.origUpdate(arg, tbl, arg2)
				end
			else
				local v2 = tbl[1]

				if v2 then
					if v2 ~= "Abilities" then
						return tbl9.origUpdate(arg, tbl, arg2)
					end
				elseif tbl ~= "Abilities" then
					return tbl9.origUpdate(arg, tbl, arg2)
				end
			end

			arg2 = tbl9.swap(arg2)
		end

		return tbl9.origUpdate(arg, tbl, arg2)
	end

	arg._update = fn209
	local rE_PlayAbilityVFX = dataModel13.RE_PlayAbilityVFX
	local ok = ipairs
	n = 61584530

	if rE_PlayAbilityVFX then
		vfx = getconnections

		if vfx then
			local _key0
			vfx = getconnections
			fn209 = rE_PlayAbilityVFX.OnClientEvent
			result = vfx(fn209)

			if not result then
				result = {}
			end

			vfx, fn209, tbl2 = ipairs(result)
			ok = _key0
			ok = ok + 99031003 == 59357451

			for vfx, fn209 in vfx, fn209, tbl2 do
				local n2 = 194510643

				local function fn210(...)
					return debug.info(fn209.Function, "s")
				end

				ok = pcall
				result = fn210
				n2 = 525845638
				ok, result = pcall(fn210)

				if ok then
					ok = type
					ok = type(result)

					if ok == "string" then
						ok = tbl
						tbl = result:find("AbilityVFXController$")

						if tbl then
							ok = pcall
							result = 523360225

							local function fn211(...)
								fn209:Disable()
							end

							result = bit32.bxor(523360225, _key0 - 573503899)
							ok = pcall(fn211)

							if ok then
								break
							end
						end
					end
				end
			end

			vfx = tbl9.vfx

			if vfx then
				fn209 = tbl9
				vfx = rE_PlayAbilityVFX.OnClientEvent
				ok = 381736983

				local function fn212(arg, arg2, arg3)
					if arg2 == localPlayer then
						if tbl9.name then
							return
						end
					end

					if not tbl9.vfx then
						return
					end

					tbl9.vfx(arg, arg2, arg3)
				end

				ok = 382262973
				local v = vfx:Connect(fn212)
				fn209.relay = v
			end

			vfx = tbl9.resolve
			vfx()
			vfx = tbl9
			tbl2 = tbl9.real
			tbl2 = tbl2.CurrentRolls
			vfx.count = tbl2
			vfx = tbl9
			tbl2 = tbl9.real
			tbl2 = tbl2.Active
			ok = tbl9.real
			result = _key0
			result = result ~= 508191107
			ok = ok.Equipped

			if tbl2 ~= ok then
				tbl2 = 0
			else
				tbl2 = tbl9.real
				tbl2 = tbl2.ActiveRollsRemaining

				if not tbl2 then
					tbl2 = 0
				end
			end

			vfx.left = tbl2

			return
		end

		result = {}
	else
		result = {}
	end
end

tbl9.start = dataModel2

dataModel2 = function(arg)
	local _key1
	local flag = _key1
	flag = flag + 72502017 ~= 33475510

	if tbl9.relay then
		tbl9.relay:Disconnect()
		tbl9.relay = nil
	end

	if tbl9.conn then
		flag = 338207682

		local function fn213(...)
			tbl9.conn:Enable()
		end

		flag = bit32.bxor(338207682, _key1 - 889690182)
		pcall(fn213)
	end

	tbl9.conn = nil
	tbl9.vfx = nil

	if arg then
		if tbl9.origUpdate then
			flag = tbl9.origUpdate
			arg._update = flag
		end
	end

	tbl9.origUpdate = nil

	if tbl9.name then
		tbl9.aura("")
		flag = tbl9.real
		tbl9.write(flag)
	end

	tbl9.name = nil
	tbl9.count = 0
	tbl9.left = 0
end

tbl9.stop = dataModel2

local function fn145(arg)
	local v3, v4
	local v = fn178
	local v2 = v()

	if not v2 then
		return 1
	end

	v, v3, v4 = pairs(v2)
	local n = 1

	for v, v3 in v, v3, v4 do
		if type(v3) == "table" then
			if v3.Rarity then
				if v3.Tier then
					if not (arg > v3.Rarity) then
						if not (n >= v3.Tier) then
							if not (v3.Tier > 7) then
								n = v3.Tier
							end
						end
					end
				end
			end
		end
	end

	return n
end

local function fn146(arg)
	local v = v17
	local v2 = v()

	if not v2 then
		return 0
	end

	for v, value in pairs(v2) do
		if value.Data then
			if value.Data.Name == arg then
				if value.Data.Type == "Fish" then
					break
				end
			end
		end
	end

	return 0
end

local function fn147(arg)
	local v = v17
	local v2 = v()

	if not v2 then
		v = tbl8[1]

		return v
	end

	for v, value in pairs(v2) do
		if value.Data then
			if value.Data.Name == arg then
				if value.Data.Type == "Fish" then
					break
				end
			end
		end
	end

	v = tbl8[1]

	return v
end

local function fn148(...)
	local v = dataModel12
	local uUID = v()

	if not uUID then
		v = n5

		return v
	end

	local v2 = uUID:Get("EquippedId")

	if not v2 then
		v = n5

		return v
	end

	if v2 == "" then
		v = n5

		return v
	end

	local v3 = uUID:Get("Inventory.Fishing Rods")
	local tbl = v3

	if not v3 then
		tbl = {}
	end

	for v, v3 in ipairs(tbl) do
		uUID = v3.UUID

		if uUID == v2 then
			uUID = v17
			local tbl2 = uUID()

			if not tbl2 then
				tbl2 = {}
			end

			for uUID, tbl in pairs(tbl2) do
				if tbl.Data then
					if tostring(tbl.Data.Id) == tostring(v3.Id) then
						if tbl.Data.Type == "Fishing Rods" then
							break
						end
					end
				end
			end
		end
	end

	v = n5

	return v
end

local function fn149(...)
	local tbl = dataModel12
	local v = tbl()

	if not v then
		return false
	end

	local v2 = v:Get("EquippedId")

	if not v2 then
		return false
	end

	if v2 == "" then
		return false
	end

	local v3 = v:Get("Inventory.Fishing Rods")
	tbl = v3

	if not v3 then
		tbl = {}
	end

	local v4, v5, v6 = ipairs(tbl)
	tbl = v4
	v = v5
	local v7 = v6

	for tbl, v in tbl, v, v7 do
		if v.UUID == v2 then
			break
		end
	end

	return false
end

local function fn150(...)
	local ok, result = pcall(function(...)
		return localPlayer.LocationName
	end)

	if ok then
		if result then
			if tostring(result) ~= "" then
				return tostring(result)
			end
		end
	end

	local character = localPlayer.Character

	if character then
		local attr = character:GetAttribute("LocationName")

		if attr then
			if tostring(attr) ~= "" then
				return tostring(attr)
			end
		end
	end

	local attr2 = localPlayer:GetAttribute("LocationName")

	if attr2 then
		if tostring(attr2) ~= "" then
			return tostring(attr2)
		end
	end
end

local function fn151(...)
	local v5
	local character = localPlayer.Character

	if not character then
		return Vector3.new(0, 0, 0), Vector3.new(0, 6, 0)
	end

	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	if not humanoidRootPart then
		return Vector3.new(0, 0, 0), Vector3.new(0, 6, 0)
	end

	local lookVector = humanoidRootPart.CFrame.LookVector
	local n = humanoidRootPart.Position + lookVector * 10
	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local tbl = { character }
	raycastParams.FilterDescendantsInstances = tbl
	local rayResult = Workspace:Raycast(n + Vector3.new(0, 50, 0), Vector3.new(0, -150, 0), raycastParams)

	if rayResult then
		v5 = rayResult.Position + Vector3.new(0, 0.10000000149011612, 0)
	else
		v5 = n + Vector3.new(0, -5, 0)
	end

	return v5, humanoidRootPart.Position + lookVector * 5 + Vector3.new(0, 6.5, 0)
end

local function fn152(arg)
	local tbl = v17
	local v = tbl()
	tbl = dataModel11
	tbl = tbl()

	if not v then
		tbl = {}

		return tbl
	end

	if not tbl then
		tbl = {}

		return tbl
	end

	local v2 = fn150
	v2 = v2()

	if v2 then
		v2 = tbl[v2]

		if v2 then
			tbl = v2.Items

			if not tbl then
				tbl = {}

				return tbl
			end

			local tbl2 = {}
			local items = v2.Items

			for tbl, v2 in ipairs(items) do
				for _, items in pairs(v) do
					local data = items.Data

					if data then
						local data2 = items.Data
						data2 = data2.Name
						data = data2 == v2

						if data then
							data2 = items.Data
							data2 = data2.Type
							data = data2 == "Fish"

							if data then
								break
							end
						end
					end
				end
			end

			return tbl2
		end
	end

	v2 = tbl["Fisherman Island"]

	if not v2 then
		tbl = {}

		return tbl
	end
end

local v43 = fn92

local function fn153(...)
	local ok, result = pcall(function(...)
		return localPlayer.FishingRod
	end)

	if ok then
		if result then
			if tostring(result) ~= "" then
				return tostring(result)
			end
		end
	end

	return ""
end

local function fn154(...)
	local ok, result = pcall(function(...)
		return localPlayer.FishingRodSkin
	end)

	if ok then
		if result then
			if tostring(result) ~= "" then
				return tostring(result)
			end
		end
	end

	return ""
end

local n9 = 0
dataModel5 = pairs
dataModel6 = _G._lynxVisualUUIDs
dataModel2 = pairs
dataModel3 = dataModel6

for dataModel2 in pairs(dataModel6) do
	n9 = n9 + 1
end

dataModel4 = function(arg)
	local _key0, head2
	if flag3 then
		return
	end

	flag3 = true
	local v = v43()
	_G._lynxVisualUUIDs[v] = true
	n9 = n9 + 1

	if not (200 >= n9) then
		_G._lynxVisualUUIDs = {}
		_G._lynxVisualUUIDs[v] = true
		n9 = 1
	end

	local id = arg.Id
	local name = arg.Name
	local n = math.random(100, 2500) / 700
	local v8, v10 = fn151()

	if localPlayer.Character then
		local head = localPlayer.Character:FindFirstChild("Head")

		if head then
			head2 = head
		else
			head2 = localPlayer.Character
		end
	else
		head2 = localPlayer.Character
	end

	local n2 = 216291345

	local function fn214(...)
		local v5, v6
		local v = firesignal
		local onClientEvent = dataModel13.RE_BaitCastVisual.OnClientEvent
		local tbl = { CastPosition = v8, Power = 0.86895783044309 }
		local v2 = fn153()
		tbl.RodName = v2
		tbl.CosmeticTemplateId = -1

		if localPlayer.Character then
			v5 = localPlayer.Character:FindFirstChild("!!!EQUIPPED_TOOL!!!")

			if not v5 then
				v5 = v6
			end
		else
			v5 = v6
		end

		tbl.EquippedToolModel = v5
		tbl.ConnectingJoint = 0
		tbl.NoFishingZone = false
		tbl.BaitIdentifier = 3
		tbl.Origin = v10
		tbl.CustomModel = false
		v(onClientEvent, localPlayer, tbl)
	end

	n2 = 475758772
	pcall(fn214)
	local n3 = 170227986

	local function fn215(...)
		local v = firesignal
		local onClientEvent = dataModel13.RE_PlayFishEffect.OnClientEvent
		v(onClientEvent, localPlayer, head2, fn148())
	end

	n3 = bit32.bxor(170227986, bit32.bor(_key0 + 3900288901, 0))
	pcall(fn215)
	local n4 = 504841099

	local function fn216(...)
		local v = firesignal
		local onClientEvent = dataModel13.RE_BaitSpawned.OnClientEvent
		local v2 = fn154()
		v(onClientEvent, localPlayer, v2, Vector3.new(v8.X, v8.Y + 0.1, v8.Z))
	end

	n4 = 440214110
	pcall(fn216)
	tbl9.effect(v8)
	flag3 = false
	task.wait(0.05)

	pcall(function(...)
		local tbl = { Channel = "All" }
		local tbl2 = {}
		local onClientEvent = dataModel13.RE_TextEffect.OnClientEvent
		tbl2.AttachTo = head2
		tbl2.Text = "!"
		local v = firesignal
		local v2 = fn147(name)
		tbl2.TextColor = v2
		tbl2.EffectType = "Exclaim"
		tbl.TextData = tbl2
		tbl.Duration = 0.5
		tbl.Container = head2
		v(onClientEvent, tbl)
	end)

	pcall(function(...)
		local v2 = dataModel12()

		if not v2 then
			return
		end

		local tbl = v2:Get("Inventory.Items")

		if not tbl then
			tbl = {}
		end

		local tbl2 = { Id = id, Favorited = false, UUID = v }
		local tbl3 = { Weight = n }
		tbl2.Metadata = tbl3
		table.insert(tbl, tbl2)
		v2:_set("Inventory.Items", tbl)
	end)

	n20 = true
	local n5 = 164529210

	local function fn217(...)
		local tbl = {}
		local onClientEvent = dataModel13.RE_ObtainedNewFishNotification.OnClientEvent
		tbl.Weight = n
		local tbl2 = { CustomDuration = 5 }
		local tbl3 = { Id = id, Favorited = false, UUID = v }
		local tbl4 = { Weight = n }
		tbl3.Metadata = tbl4
		tbl2.InventoryItem = tbl3
		tbl2.ItemType = "Fish"
		tbl2._newlyIndexed = false
		tbl2.Type = "Item"
		tbl2.ItemId = id
		firesignal(onClientEvent, id, tbl, tbl2, false)
	end

	n5 = 504485563
	pcall(fn217)
	fn144(1)
	tbl9.step()
	n20 = false
	flag3 = true

	pcall(function(...)
		local tbl = {}
		local onClientEvent = dataModel13.RE_FishCaught.OnClientEvent
		tbl.Weight = n
		firesignal(onClientEvent, name, tbl, 0, 0)
	end)

	task.wait(0.1)
	flag3 = false
	local tbl = { Weight = n }
	local tbl2 = { origin = v8 }
	pcall(str, name, tbl, nil, nil, tbl2)
end

dataModel5 = function(...)
	if dataModel8.hooksReady then
		return
	end

	local v = dataModel12()

	if not v then
		return
	end

	dataModel8.hooksReady = true
	local v2 = v:Get("Modifiers")

	if v2 then
		local golden = v2.Golden

		if not golden then
			golden = 0
		end

		dataModel14 = golden
		local rainbow = v2.Rainbow

		if not rainbow then
			rainbow = 0
		end

		packed = rainbow
	end

	local v3 = v:Get("InventoryNotifications")

	if v3 then
		local fish = v3.Fish

		if not fish then
			fish = 0
		end

		n6 = fish
	end

	pcall(function(...)
		local v4 = dataModel8
		local v2 = v

		local v3 = v2:OnChange("InventoryNotifications.Fish", function(arg)
			if arg ~= 0 then
				return
			end

			n6 = 0
		end)

		v4.onChangeConn = v3
	end)

	dataModel8.origSet = v._set

	v._set = function(arg, arg2, arg3)
		if dataModel16 then
			return dataModel8.origSet(arg, arg2, arg3)
		elseif arg2 ~= "Modifiers.Golden" then
			local v

			if arg2 == "Modifiers.Rainbow" then
				return dataModel8.origSet(arg, arg2, packed)
			end

			if arg2 == "InventoryNotifications.Fish" then
				return dataModel8.origSet(arg, arg2, n6)
			end

			if type(arg2) ~= "table" then
				if type(arg2) ~= "string" then
					if arg2 == "Abilities" then
						if type(arg3) == "table" then
							arg3 = tbl9.swap(arg3)
						end
					end

					return dataModel8.origSet(arg, arg2, arg3)
				end

				local v2, v3 = arg2:match("^([^%.]+)%.?([^%.]*)$")
				v = v3

				if v2 ~= "Abilities" then
					return dataModel8.origSet(arg, arg2, arg3)
				elseif v3 ~= nil then
					if v ~= "" then
						local tbl = { [v] = arg3 }
						local v4 = tbl9.swap(tbl)
						arg3 = v4[v]

						return dataModel8.origSet(arg, arg2, arg3)
					end
				end
			else
				v = arg2[2]
			end

			return dataModel8.origSet(arg, arg2, arg3)
		end

		return dataModel8.origSet(arg, arg2, dataModel14)
	end

	if dataModel13.RE_ObtainedNewFishNotification then
		local v4 = dataModel8
		local onClientEvent = dataModel13.RE_ObtainedNewFishNotification.OnClientEvent

		local v5 = onClientEvent:Connect(function(...)
			if n20 then
				return
			end

			fn144(1)
			tbl9.step()
		end)

		v4.notifConn = v5
	end

	tbl9.start(v)
end

dataModel6 = function(...)
	local v2
	if dataModel8.hooksReady then
		local stop = tbl9.stop
		stop(dataModel12())
	end

	if dataModel8.playFXConn then
		dataModel8.playFXConn:Disconnect()
		dataModel8.playFXConn = v2
	end

	if dataModel8.onChangeConn then
		pcall(function(...)
			dataModel8.onChangeConn:Disconnect()
		end)

		dataModel8.onChangeConn = v2
	end

	if dataModel8.notifConn then
		dataModel8.notifConn:Disconnect()
		dataModel8.notifConn = v2
	end

	if dataModel8.origSet then
		local v = dataModel12()

		if v then
			v._set = dataModel8.origSet
		end

		dataModel8.origSet = v2
	end

	dataModel8.hooksReady = false
end

dataModel2 = v38
v38 = v19:AddSection("Blatant [Visual]", false)
local tbl10 = { Title = "Fishing Complete Delay", Default = "0.3" }

tbl5 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (0 > n) then
			dataModel8.completeDelay = n

			return
		end
	end
end

dataModel3 = v38
dataModel2 = v38.AddInput
tbl10.Callback = tbl5
dataModel2(dataModel3, tbl10)
local tbl11 = { Title = "Enable Ultra Blatant", Default = false, NoSave = true }

tbl5 = function(arg)
	local _key1, v1
	if not arg then
		flag = false
		dataModel8.active = false

		if dataModel8.loopThread then
			v1 = dataModel8.loopThread
			task.cancel(v1)
			dataModel8.loopThread = nil
		end

		if dataModel8.fishConn then
			dataModel8.fishConn:Disconnect()
			dataModel8.fishConn = nil
		end

		dataModel6()
		v1 = 256078491

		local function fn218(...)
			dataModel13.RF_CancelFishingInputs:InvokeServer()
		end

		v1 = 225137356
		pcall(fn218)

		return
	end

	if not dataModel13.IsInitialized then
		return
	end

	if flag then
		local _key0
		v1 = _key0
		v1 = v1 + 97901943 ~= 253781399
		warn("[Module] Fishing lain sudah aktif!")

		return
	end

	flag = true
	dataModel8.active = true
	fn143()
	dataModel5()
	local v = dataModel8

	local thread = task.spawn(function(...)
		while dataModel8.active do
			if not _G.AutoMineActive then
				if not _G.OrbThrowing then
					local now = tick()
					v35 = 0

					pcall(function(...)
						local tbl = {}
						local v = now
						local rF_ChargeFishingRod = dataModel13.RF_ChargeFishingRod
						local invokeServer = dataModel13.RF_ChargeFishingRod.InvokeServer
						tbl[1] = v
						invokeServer(rF_ChargeFishingRod, tbl)
					end)

					pcall(function(...)
						dataModel13.RF_RequestMinigame:InvokeServer(1, 0, now)
					end)

					task.wait(dataModel8.completeDelay)

					pcall(function(...)
						dataModel13.RE_FishingCompleted:FireServer()
					end)

					task.wait(dataModel8.spamDelay)
				end
			end

			task.wait(1)
		end
	end)

	v.loopThread = thread
	v1 = 43415674

	local function fn219(...)
		local n = 0

		while not dataModel13.RE_FishCaught do
			task.wait(0.5)
			n = n + 0.5
		end

		n = dataModel13.RE_FishCaught

		if not n then
			return
		end

		n = dataModel13.RE_FishCaught
		local v = dataModel8
		local onClientEvent = n.OnClientEvent

		n = onClientEvent:Connect(function(arg, ...)
			local packed = table.pack(select(2, ...))

			if not dataModel8.active then
				return
			end

			if flag3 then
				return
			end

			local v = fn149()

			if v then
				task.spawn(function(...)
					local v2, completeDelay
					if not (0 >= dataModel8.completeDelay) then
						completeDelay = dataModel8.completeDelay
						task.wait(completeDelay)
					end

					local n = arg
					local tbl = v2

					if n then
						local data
						n = arg
						tbl = data

						if n ~= "" then
							n = v17
							data = n()
							local n2 = 1

							if data then
								local length

								for n, completeDelay in pairs(data) do
									local data2 = completeDelay.Data

									if data2 then
										data = completeDelay.Data
										data = data.Name
										data2 = data == arg

										if data2 then
											data = completeDelay.Data
											data = data.Type
											data2 = data == "Fish"

											if data2 then
												break
											end
										end
									end
								end

								if 4 > n2 then
									n = math.random(1, 10)

									if n > 7 then
										n = { n2 }
										completeDelay = fn152
										completeDelay = completeDelay(n)
										local tbl2 = {}

										for data2, data in ipairs(completeDelay) do
											n = data.Name
											completeDelay = arg

											if n ~= completeDelay then
												table.insert(tbl2, data)
											end
										end

										n = #tbl2

										if not (0 >= n) then
											length = #tbl2
											n = math.random(1, length)
											tbl = tbl2[n]

											if not tbl then
												tbl = {}
												completeDelay = arg
												tbl.Name = completeDelay
												completeDelay = fn146
												length = arg
												completeDelay = completeDelay(length)
												tbl.Id = completeDelay
											end

											if not tbl then
												return
											end

											n = dataModel4
											n(tbl)

											return
										end
									else
										tbl = {}
										length = arg
										tbl.Name = length
										completeDelay = fn146
										length = arg
										completeDelay = completeDelay(length)
										tbl.Id = completeDelay
									end
								else
									n = { 3 }
									completeDelay = fn152
									data = completeDelay(n)
									n = { 2 }
									completeDelay = fn152
									local v = completeDelay(n)
									n = math.random(1, 10)
									n = n <= 8

									if n then
										completeDelay = #data
										n = completeDelay > 0
									end

									if n then
										length = #data
										n = math.random(1, length)
										tbl = data[n]
									else
										n = #v

										if 0 >= n then
											local v2
											n = #data
											tbl = v2

											if not (0 >= n) then
												length = #data
												n = math.random(1, length)
												tbl = data[n]
											end
										else
											length = #v
											n = math.random(1, length)
											tbl = v[n]
										end
									end
								end
							end
						end
					elseif v2 then
						n = dataModel4
						n(tbl)

						return
					end
				end)

				return
			end

			local effect = tbl9.effect
			local v2 = fn151()
			effect(v2)
			packed = table.pack(table.unpack(packed, 1, packed.n))
			pcall(str, arg, table.unpack(packed, 1, packed.n))
		end)

		v.fishConn = n
	end

	v1 = bit32.bxor(43415674, bit32.bxor(_key1, 75965105))
	task.spawn(fn219)
end

dataModel3 = v38
dataModel2 = v38.AddToggle
tbl11.Callback = tbl5
dataModel2(dataModel3, tbl11)
dataModel4 = { active = false }
dataModel3 = { completeDelay = 0.01, spamDelay = 0.05, chargeSpam = 1 }
dataModel4.settings = dataModel3
dataModel4.thread = nil
dataModel4.minConn = nil
dataModel4.respawnConn = nil
dataModel4.caughtConn = nil
dataModel5 = fn93
dataModel2 = tbl6
tbl6 = v19:AddSection("Blatant V2 [BETA]")
dataModel6 = { Title = "Enable Blatant V2", Default = false }

fn177 = function(fn220)
	local _key1, thread, thread2, v1
	if not fn220 then
		local _key0
		flag = false
		dataModel4.active = false

		if dataModel4.thread then
			v1 = dataModel4.thread
			task.cancel(v1)
			dataModel4.thread = nil
		end

		if dataModel4.minConn then
			thread = dataModel4.minConn
			thread:Disconnect()
			dataModel4.minConn = nil
		end

		v1 = _key0
		thread = _key1
		v1 = bit32.band(thread * v1, 4294967295)

		if dataModel4.respawnConn then
			thread = dataModel4.respawnConn
			thread:Disconnect()
			dataModel4.respawnConn = nil
		end

		if dataModel4.caughtConn then
			thread = dataModel4.caughtConn
			thread:Disconnect()
			dataModel4.caughtConn = nil
		end

		v1 = 320488789

		thread = function(...)
			dataModel13.RF_CancelFishingInputs:InvokeServer()
		end

		v1 = 129468561
		pcall(thread)

		return
	end

	v1 = _key1
	v1 = bit32.bor(v1 + 384716963, 0)
	v1 = v1 == 32743387

	if not dataModel13.IsInitialized then
		warn("[BlatantV2] EventResolver belum siap!")

		return
	end

	if flag then
		warn("[Module] Fishing lain sudah aktif!")

		return
	end

	flag = true
	dataModel4.active = true

	if dataModel13.RE_MinigameChanged then
		v1 = dataModel4
		thread2 = 391508834
		local onClientEvent = dataModel13.RE_MinigameChanged.OnClientEvent

		fn220 = function(...)
			if not dataModel4.active then
				return
			end

			pcall(function(...)
				dataModel13.RE_FishingCompleted:FireServer()
			end)
		end

		thread = _key1
		thread = bit32.bor(thread + 556046584, 0)
		thread = bit32.bxor(391508834, thread)
		thread2 = thread
		thread = onClientEvent:Connect(fn220)
		v1.minConn = thread
	end

	thread = dataModel7
	local v = dataModel4
	thread = thread()
	v.caughtConn = thread
	v1 = dataModel4
	thread2 = 462203327
	local characterAdded = localPlayer.CharacterAdded

	fn220 = function(arg)
		if not dataModel4.active then
			return
		end

		local humanoid = arg:WaitForChild("Humanoid", 10)

		if humanoid then
			repeat
				task.wait(0.3)
			until not (0 >= humanoid.Health)
		end

		task.wait(1)

		if not dataModel4.active then
			return
		end

		fn139()
	end

	thread2 = 311375118
	thread = characterAdded:Connect(fn220)
	v1.respawnConn = thread
	local v2 = dataModel4
	local n = 85509136

	fn220 = function(...)
		local _key1
		local active = fn139
		active()
		active = dataModel4
		local flag = _key1
		flag = flag + 67737437 == 110937017
		active = active.active

		if not active then
			return
		end

		while true do
			active = dataModel4.active

			if not active then
				break
			end

			active = _G.AutoMineActive

			if not active then
				active = _G.OrbThrowing

				if not active then
					active = dataModel13.IsInitialized

					if not active then
						continue
					end

					active = os.clock
					local now = os.clock()
					v35 = 0
					active = dataModel4.settings
					local chargeSpam = active.chargeSpam
					active = 1
					flag = 1

					for active = active, chargeSpam, flag do
						chargeSpam = 412742527

						flag = function(...)
							local invokeServer = dataModel13
							local tbl = {}
							local v = now
							local rF_ChargeFishingRod = invokeServer.RF_ChargeFishingRod
							invokeServer = invokeServer.RF_ChargeFishingRod.InvokeServer
							tbl[1] = v
							invokeServer(rF_ChargeFishingRod, tbl)
						end

						chargeSpam = 241732702
						dataModel5(flag)
						flag = 45923981

						local function fn230(...)
							dataModel13.RF_RequestMinigame:InvokeServer(1, 0, now)
						end

						flag = 239218879
						dataModel5(fn230)

						if not (active >= dataModel4.settings.chargeSpam) then
							active = task.wait
							task.wait(0.05)
						end
					end

					active = task.wait
					chargeSpam = dataModel4.settings
					chargeSpam = chargeSpam.completeDelay
					task.wait(chargeSpam)
					active = 329282276

					chargeSpam = function(...)
						dataModel13.RE_FishingCompleted:FireServer()
					end

					flag = _key1
					flag = bit32.bor(flag + 3392248689, 0)
					flag = bit32.bxor(329282276, flag)
					active = flag
					flag = dataModel5
					flag(chargeSpam)
					chargeSpam = task.wait
					flag = dataModel4.settings
					flag = flag.spamDelay
					task.wait(flag)
				end
			end

			active = task.wait
			task.wait(1)
		end
	end

	n = 295651315
	thread = task.spawn(fn220)
	v2.thread = thread
end

dataModel3 = tbl6
dataModel2 = tbl6.AddToggle
dataModel6.Callback = fn177
dataModel2(dataModel3, dataModel6)
dataModel6 = { Title = "Spam Cast Delay v2", Default = "0.05" }

fn177 = function(arg)
	local n = tonumber(arg)

	if not n then
		return
	end

	dataModel4.settings.spamDelay = n
end

dataModel3 = tbl6
dataModel2 = tbl6.AddInput
dataModel6.Callback = fn177
dataModel2(dataModel3, dataModel6)
dataModel6 = { Title = "Complete Delay v2", Default = "0.01" }

fn177 = function(arg)
	local n = tonumber(arg)

	if not n then
		return
	end

	dataModel4.settings.completeDelay = n
end

dataModel3 = tbl6
dataModel2 = tbl6.AddInput
dataModel6.Callback = fn177
dataModel2(dataModel3, dataModel6)
dataModel2 = v38
v38 = v19:AddSection("Perfect Rod/Bait Crafting", false)
dataModel4 = { enabled = false, thread = nil, eventConn = nil }

dataModel5 = {
	Title = "Info",
	Content = "Otomatis klik di zona Perfect untuk setiap bar saat minigame crafting berlangsung.\nBisa dipakai untuk crafting Withering Core / Tribunal Withering Core.\nAktifkan lalu klik Craft secara manual di UI crafting.\n\226\154\160\239\184\143Diwajibkan untuk menyalakan fitur ini dulu sebelum memulai crafting, dan ketika crafting nya sudah di mulai tinggal tunggu saja sampai notif mendapatkan Perfect Forgotten nya muncul.",
}

v38:AddParagraph(dataModel5)
dataModel2 = ReplicatedStorage.Shared
dataModel3 = _key1
dataModel3 = bit32.bxor(dataModel3, n8)
local v48 = dataModel2
tbl6 = dataModel2.FindFirstChild
dataModel2 = tbl6
tbl6 = table.pack(tbl6(v48, "RodCraftingMinigame"))
dataModel2 = fn134(table.unpack(tbl6, 1, tbl6.n))

if dataModel2 then
	dataModel5 = dataModel2
else
	dataModel2 = {
		MinimumClickInterval = 0.08,
		StartDelaySeconds = 0.35,
		DurationSeconds = 25,
	}

	dataModel5 = dataModel2
end

dataModel6 = fn94

dataModel8 = function(arg)
	local n = 0.016666666666666666

	while true do
		local n2 = arg - n / 2
		local serverTimeNow = workspace:GetServerTimeNow()

		if 0 >= n2 - serverTimeNow then
			break
		end

		local v = RunService.Heartbeat:Wait()
		n = math.clamp(v, 0.001, 0.2)
	end
end

fn177 = function(...)
	local tbl = {}
	local networkPing = localPlayer:GetNetworkPing()
	local packed = table.pack(math.clamp(networkPing / 2, 0.02, 0.3))
	table.move(packed, 1, packed.n, 1, tbl)
	local tbl2 = {}

	tbl2.add = function(arg)
		tbl[#tbl + 1] = math.clamp(arg, 0.01, 0.4)

		if 5 >= #tbl then
			return
		end

		table.remove(tbl, 1)
	end

	tbl2.get = function(...)
		local tbl2 = table.clone(tbl)
		table.sort(tbl2)

		return tbl2[math.ceil(#tbl2 / 2)]
	end

	return tbl2
end

dataModel9 = function(arg)
	local rF_RodCraftingMinigameClick = dataModel13.RF_RodCraftingMinigameClick
	local Workspace = dataModel13
	local rF_FinishRodCraftingMinigame = Workspace.RF_FinishRodCraftingMinigame

	if not rF_RodCraftingMinigameClick then
		warn("[AutoCraft] RF_RodCraftingMinigameClick not found")

		return
	end

	local startedAt = arg.StartedAt

	if not startedAt then
		startedAt = workspace:GetServerTimeNow()
	end

	local bars = arg.Bars
	local barCount = arg.BarCount

	if not barCount then
		local tbl

		if bars then
			tbl = bars
		else
			tbl = {}
		end

		barCount = #tbl
	end

	if type(bars) ~= "table" then
		warn("[AutoCraft] data minigame tidak berisi Bars")

		return
	elseif barCount >= 1 then
		Workspace = workspace
		local serverTimeNow = workspace:GetServerTimeNow()
		local durationSeconds = arg.DurationSeconds

		if not durationSeconds then
			durationSeconds = dataModel5.DurationSeconds

			if not durationSeconds then
				durationSeconds = 25
			end
		end

		local n = serverTimeNow + durationSeconds
		local n2 = 1
		local v = fn177()
		local n3 = -math.huge

		while dataModel4.enabled do
			Workspace = workspace
			local serverTimeNow2 = workspace:GetServerTimeNow()

			if serverTimeNow2 >= n then
				break
			end

			local v2 = bars[n2]

			if v2 then
				if tonumber(v2.Speed) then
					Workspace = v2.Phase

					if tonumber(Workspace) then
						local n4 = v.get()
						Workspace = workspace
						local serverTimeNow3 = workspace:GetServerTimeNow()
						local n5 = serverTimeNow3 + 0.03
						local minimumClickInterval = dataModel5.MinimumClickInterval

						if not minimumClickInterval then
							minimumClickInterval = 0.08
						end

						local n6 = n3 + minimumClickInterval + 0.02
						Workspace = n6
						Workspace = startedAt
						local v3 = dataModel6(v2, startedAt, math.max(n5, n6) + n4)
						dataModel8(v3 - n4)

						if not dataModel4.enabled then
							break
						end

						Workspace = workspace
						n3 = workspace:GetServerTimeNow()
						local now = os.clock()
						v2 = nil
						Workspace = pcall
						n4 = 410557403

						local function fn221(...)
							local v = rF_RodCraftingMinigameClick:InvokeServer(n2)
							v2 = v
						end

						n4 = 145539116
						local ok, result = pcall(fn221)

						if not ok then
							warn("[AutoCraft] Click error:", result)

							return
						end

						if not v2 then
							return
						end

						Workspace = os.clock
						local add = v.add
						Workspace = os.clock()
						Workspace = (Workspace - now) / 2
						add(Workspace)

						if v2.Complete then
							break
						elseif v2.Accepted then
							startedAt = v2.NextStartedAt

							if not startedAt then
								startedAt = workspace:GetServerTimeNow()
							end

							local nextBarIndex = v2.NextBarIndex

							if nextBarIndex then
								n2 = nextBarIndex
							else
								n2 = n2 + 1
							end
						else
							continue
						end
					end
				end
			end

			task.wait(0.1)
			local n7 = n2 + 1
			n2 = n7

			if n7 > barCount then
				break
			end
		end

		return
	end

	warn("[AutoCraft] data minigame tidak berisi Bars")
end

v15 = function(...)
	local eventConn = dataModel4.eventConn

	if eventConn then
		local v

		pcall(function(...)
			dataModel4.eventConn:Disconnect()
		end)

		dataModel4.eventConn = v
	end

	eventConn = dataModel13.RE_PlayRodCraftingMinigame

	if not eventConn then
		warn("[AutoCraft] RE_PlayRodCraftingMinigame not found")

		return
	end

	local v2 = dataModel4
	local onClientEvent = eventConn.OnClientEvent

	eventConn = onClientEvent:Connect(function(arg)
		if not dataModel4.enabled then
			return
		end

		if not arg then
			return
		end

		if dataModel4.thread then
			pcall(task.cancel, dataModel4.thread)
			dataModel4.thread = nil
		end

		local v = dataModel4

		local thread = task.spawn(function(...)
			local v1
			_G.SetOrbThrowing(true)
			local ok, result = pcall(dataModel9, arg)

			if not ok then
				warn("[AutoCraft] error:", result)
			end

			_G.SetOrbThrowing(false)
			dataModel4.thread = v1
		end)

		v.thread = thread
	end)

	v2.eventConn = eventConn
end

dataModel10 = { Title = "Enable Auto Perfect Crafting", Default = false, NoSave = true }

fn178 = function(enabled)
	dataModel4.enabled = enabled
	local eventConn = dataModel4
	local thread = eventConn.thread

	if thread then
		pcall(task.cancel, dataModel4.thread)
		dataModel4.thread = nil
		thread = _G.SetOrbThrowing
		thread(false)

		if enabled then
			thread = v15
			thread()

			v12:MakeNotify({
				Title = "Auto Craft",
				Description = "Aktif \226\128\148 akan auto perfect saat minigame crafting rod dimulai.",
				Delay = 3,
			})

			return
		end
	end

	eventConn = dataModel4.eventConn

	if eventConn then
		thread = function(...)
			dataModel4.eventConn:Disconnect()
		end

		pcall(thread)
		dataModel4.eventConn = nil
	end

	v12:MakeNotify({ Title = "Auto Craft", Description = "Dinonaktifkan.", Delay = 2 })
end

dataModel3 = v38
dataModel2 = v38.AddToggle
dataModel10.Callback = fn178
dataModel2(dataModel3, dataModel10)

dataModel10 = function(arg, arg2)
	local character = localPlayer.Character

	if character then
		local character2 = localPlayer.Character
		local humanoidRootPart = character2:FindFirstChild("HumanoidRootPart")

		if humanoidRootPart then
			humanoidRootPart.CFrame = CFrame.lookAt(arg, arg2)
			humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			humanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

			return
		end
	end

	v12:MakeNotify({ Title = "Teleport", Description = "Character not found!", Delay = 2 })
end

dataModel11 = { Title = "Teleport to Crafting Tribunal" }

v17 = function(...)
	dataModel10(Vector3.new(-1465.2340087890625, -838.0120239257813, 5628.9951171875), Vector3.new(-1475.0689697265625, -838.0120239257813, 5630.798828125))
end

dataModel3 = v38
dataModel2 = v38.AddButton
dataModel11.Callback = v17
dataModel2(dataModel3, dataModel11)
dataModel11 = { Title = "Teleport to Crafting Withering Core" }

v17 = function(...)
	dataModel10(Vector3.new(-4046.37109375, -549.875, 468.3599853515625), Vector3.new(-4036.701904296875, -549.875, 465.8059997558594))
end

dataModel3 = v38
dataModel2 = v38.AddButton
dataModel11.Callback = v17
dataModel2(dataModel3, dataModel11)
v48 = ReplicatedStorage2
tbl6 = ReplicatedStorage2.AddTab
dataModel2 = tbl6
local tbl12 = { Name = "Favorite", Icon = "star" }
tbl6 = tbl6(v48, tbl12)

n5 = {
	"Common",
	"Uncommon",
	"Rare",
	"Epic",
	"Legendary",
	"Mythic",
	"SECRET",
	"FORGOTTEN",
	[90] = "Trophy",
}

dataModel2 = {}
thread = "Common"
str = "Uncommon"
dataModel7 = "Rare"
dataModel8 = "Epic"
fn177 = "Legendary"
dataModel9 = "Mythic"
v15 = "SECRET"
dataModel10 = "FORGOTTEN"
dataModel2[1] = "Common"
dataModel2[2] = "Uncommon"
dataModel2[3] = "Rare"
dataModel2[4] = "Epic"
dataModel2[5] = "Legendary"
dataModel2[6] = "Mythic"
dataModel2[7] = "SECRET"
dataModel2[8] = "FORGOTTEN"
flag3 = {}
dataModel3 = ipairs
dataModel5 = ipairs
dataModel6 = dataModel2

for dataModel5, dataModel6 in ipairs(dataModel2) do
	flag3[dataModel6] = true
end

n20 = {
	Gears = true,
	["Enchant Stones"] = true,
	Trophies = true,
	Equipment = true,
}

dataModel3 = {}
dataModel8 = "Common"
dataModel9 = "Rare"
v15 = "Epic"
dataModel10 = "Legendary"
dataModel11 = "Mythic"
dataModel12 = "Trophy"
dataModel3[1] = "Common"
dataModel3[2] = "Uncommon"
dataModel3[3] = "Rare"
dataModel3[4] = "Epic"
dataModel3[5] = "Legendary"
dataModel3[6] = "Mythic"
dataModel3[7] = "SECRET"
dataModel3[8] = "FORGOTTEN"
dataModel3[9] = "Trophy"
fn177 = {}
dataModel4 = ipairs
str = ipairs
dataModel7 = dataModel3

for str, dataModel7 in ipairs(dataModel3) do
	fn177[dataModel7] = true
end

dataModel9 = { itemUtility = nil, replion = nil }
dataModel5 = {}
dataModel9.fishList = dataModel5
dataModel5 = {}
dataModel9.equipList = dataModel5
dataModel5 = {}
dataModel9.variantList = dataModel5
dataModel9.watchConn = nil
dataModel5 = {}
dataModel9.watchers = dataModel5
dataModel9.pending = false
v15 = fn95
dataModel10 = fn96

dataModel11 = function(title, description, delayVal)
	local tbl = { Title = title, Description = description }
	local v = v12
	local makeNotify = v12.MakeNotify

	if not delayVal then
		delayVal = 3
	end

	tbl.Delay = delayVal
	makeNotify(v, tbl)
end

fn178 = function(...)
	local v1
	if not dataModel9.itemUtility then
		pcall(function(...)
			local v = dataModel9
			local v2 = fn134(ReplicatedStorage.Shared.ItemUtility)
			v.itemUtility = v2
		end)
	end

	if not dataModel9.replion then
		local v = dataModel9
		local v2 = fn135()
		v.replion = v2
	end

	local flag = dataModel9.replion ~= v1

	if flag then
		return dataModel9.itemUtility ~= v1
	end

	return flag
end

v17 = function(...)
	dataModel9.fishList = {}
	dataModel9.equipList = {}
	dataModel9.variantList = {}

	pcall(function(...)
		local typeName = table.pack(ReplicatedStorage:FindFirstChild("Items"))
		local fishList = fn134
		local v = fishList(table.unpack(typeName, 1, typeName.n))
		typeName = type(v)
		typeName = typeName ~= "table"

		if typeName then
			return
		end

		local tbl = {}
		local tbl2 = {}

		for typeName, fishList in pairs(v) do
			local data = fishList.Data

			if data then
				if data.Type then
					local displayName = data.DisplayName

					if not displayName then
						displayName = data.Name

						if not displayName then
							continue
						end
					end

					if data.Type == "Fish" then
						if not tbl[displayName] then
							tbl[displayName] = true
							dataModel9.fishList[#dataModel9.fishList + 1] = displayName
						end
					elseif n20[data.Type] then
						if not tbl2[displayName] then
							tbl2[displayName] = true
							dataModel9.equipList[#dataModel9.equipList + 1] = displayName
						end
					end
				end
			end
		end

		fishList = dataModel9.fishList
		table.sort(fishList)
		fishList = dataModel9.equipList
		table.sort(fishList)
	end)

	pcall(function(...)
		local variantList
		local variants = ReplicatedStorage:FindFirstChild("Variants")

		if not variants then
			return
		end

		for variants, variantList in ipairs(variants:GetChildren()) do
			local isMatch = variantList:IsA("ModuleScript")

			if isMatch then
				if variantList.Name ~= "1x1x1x1" then
					dataModel9.variantList[#dataModel9.variantList + 1] = variantList.Name
				end
			end
		end

		variantList = dataModel9.variantList
		table.sort(variantList)
	end)
end

dataModel12 = fn97

dataModel14 = function(arg, arg2, arg3)
	if arg3.tier then
		if arg2.Tier ~= arg3.tier then
			return false
		end
	end

	if arg3.names then
		local v = next(arg3.names)

		if v then
			local displayName = arg2.DisplayName

			if not displayName then
				displayName = arg2.Name

				if not displayName then
					return false
				end
			end

			if not arg3.names[displayName] then
				return false
			end
		end
	end

	if arg3.rarities then
		local v2 = next(arg3.rarities)

		if v2 then
			local v3 = n5[arg2.Tier]

			if not v3 then
				return false
			end

			if not arg3.rarities[v3] then
				return false
			end
		end
	end

	if arg3.variants then
		local v4 = next(arg3.variants)

		if v4 then
			local v5 = dataModel12(arg)

			if not v5 then
				return false
			end

			if not arg3.variants[v5] then
				return false
			end
		end
	end

	return true
end

packed = fn98

n6 = function(arg)
	local typeName = dataModel9.replion
	local tbl = { "Inventory", "Items" }
	local v = typeName:Get(tbl)
	typeName = type(v)

	if typeName ~= "table" then
		return nil
	end

	for typeName, v in ipairs(v) do
		if v.UUID == arg then
			typeName = v.Favorited
			typeName = typeName == true

			return typeName
		end
	end

	return nil
end

dataModel15 = function(arg, arg2)
	local v4
	local v = n6(arg)

	if v == nil then
		return false
	end

	if v == arg2 then
		return true
	end

	pcall(function(...)
		dataModel13.RE_FavoriteItem:FireServer(arg)
	end)

	local now = os.clock()
	local n = now + 2

	while true do
		task.wait(0.05)
		v4 = n6(arg)

		if v4 == arg2 then
			break
		end

		if v4 == nil then
			break
		end

		local now2 = os.clock()

		if not (n >= now2) then
			break
		end
	end

	return v4 == arg2
end

dataModel4 = bit32.bxor(dataModel, 311684989)
dataModel16 = dataModel4

local function fn155(arg, arg4, arg5)
	local busy = arg.busy

	if busy then
		return
	end

	busy = arg.enabled

	if not busy then
		return
	end

	busy = fn178
	busy = busy()

	if not busy then
		return
	end

	busy = packed
	busy = busy(arg4)

	if not busy then
		return
	end

	arg.busy = true
	busy = 0
	local n = 0

	pcall(function(...)
		local typeName = dataModel9.replion
		local tbl = { "Inventory", "Items" }
		local v = typeName:Get(tbl)
		typeName = type(v)

		if typeName ~= "table" then
			return
		end

		for typeName, v in ipairs(v) do
			if not arg.enabled then
				break
			end

			if v.Favorited == true ~= arg5 then
				local itemData = dataModel9.itemUtility:GetItemData(v.Id)

				if itemData then
					local data = itemData.Data

					if data then
						if arg4.types then
							if arg4.types[data.Type] == true then
								local v2 = dataModel14(v, data, arg4)

								if not v2 then
									continue
								end

								busy = busy + 1
								local v3 = dataModel15(v.UUID, arg5)

								if not v3 then
									continue
								end

								n = n + 1
							end
						end
					end
				end
			end
		end
	end)

	arg.busy = false

	return busy, n
end

dataModel4 = bit32.bxor(n8, 498187841)
dataModel4 = bit32.bxor(dataModel16, dataModel4)
dataModel16 = dataModel4

local function fn156(...)
	local fn222, v5
	for watchConn, fn222 in ipairs(dataModel9.watchers) do
		if fn222.state.enabled then
			break
		end
	end

	local watchConn = dataModel9.watchConn

	if not watchConn then
		return
	end

	fn222 = function(...)
		dataModel9.watchConn:Disconnect()
	end

	pcall(fn222)
	dataModel9.watchConn = v5
end

local function fn157(state, filter, arg)
	local tbl = { state = state, filter = filter }
	dataModel9.watchers[#dataModel9.watchers + 1] = tbl

	return bit32.bxor(arg, 31998765)
end

dataModel6 = game
dataModel4 = game:IsLoaded()

if not dataModel4 then
	dataModel6 = game.Loaded
	dataModel6:Wait()
end

v17()
dataModel5 = _key1
dataModel5 = bit32.band(dataModel5 * n8, 4294967295)
dataModel4 = dataModel9.fishList
dataModel4 = #dataModel4
dataModel4 = dataModel4 > 0

if dataModel4 then
	dataModel4 = dataModel9.variantList
	dataModel4 = #dataModel4
	dataModel4 = dataModel4 > 0

	if dataModel4 then
		dataModel4 = dataModel9.equipList
		dataModel4 = #dataModel4
		dataModel4 = dataModel4 > 0
		dataModel18 = dataModel4
	else
		dataModel18 = dataModel4
	end
else
	dataModel18 = dataModel4
end

dataModel6 = fn99
dataModel4 = v48
v48 = tbl6:AddSection("Auto Favorite")
dataModel4 = { enabled = false, busy = false }
thread = {}
dataModel4.names = thread
thread = {}
dataModel4.rarities = thread
thread = {}
dataModel4.variants = thread

dataModel5 = function(...)
	local tbl = {
		names = dataModel4.names,
		rarities = dataModel4.rarities,
		variants = dataModel4.variants,
	}

	return tbl
end

thread = _key1
local n10 = thread + 824104451
thread = n10
fn157(dataModel4, dataModel5, bit32.bor(n10, 0))

dataModel7 = {
	Title = "Filter Logic (AND)",
	Content = "Semua filter aktif bekerja sebagai AND.\n\n\226\128\162 Name saja    \226\134\146 ikan cocok name\n\226\128\162 Rarity saja  \226\134\146 ikan cocok rarity\n\226\128\162 Variant saja \226\134\146 ikan cocok variant\n\226\128\162 Gabungan     \226\134\146 harus cocok semuanya\n\nFilter kosong diabaikan.\nContoh: Mythic + Corrupt \226\134\146 hanya ikan Mythic ber-variant Corrupt.",
}

v48:AddParagraph(dataModel7)

local function fn158(...)
	if not dataModel4.enabled then
		return
	end

	task.spawn(function(...)
		local v = dataModel5()
		fn155(dataModel4, v, true)
	end)
end

str = v48
thread = v48.AddDropdown
dataModel7 = thread
dataModel8 = { Title = "Name", Multi = true }
thread = bit32.bxor(dataModel, 300812557)
local v61, v62 = fn99(thread, dataModel9.fishList)
local v63 = v61
dataModel8.Options = v62
dataModel8.Default = {}

dataModel8.Callback = function(arg)
	local v = dataModel4
	local v2 = v15(arg)
	v.names = v2
	fn158()
end

dataModel7(str, dataModel8)
str = v48
thread = v48.AddDropdown
dataModel7 = thread
dataModel8 = { Title = "Variant", Multi = true }
thread = bit32.bxor(v61, 341620373)
local v64, v68 = fn99(thread, dataModel9.variantList)
dataModel8.Options = v68
dataModel8.Default = {}

dataModel8.Callback = function(arg)
	local v = dataModel4
	local v2 = v15(arg)
	v.variants = v2
	fn158()
end

dataModel7(str, dataModel8)
dataModel7 = { Title = "Rarity", Multi = true, Options = dataModel2 }
local tbl13 = {}
str = v48
thread = v48.AddDropdown
dataModel7.Default = tbl13

dataModel7.Callback = function(arg)
	local v = dataModel4
	local v2 = v15(dataModel10(arg, flag3))
	v.rarities = v2
	fn158()
end

thread(str, dataModel7)
str = nil
local v70 = v48
local addToggle = v48.AddToggle
thread = addToggle
local tbl14 = { Title = "Auto Favorite", Default = false }

dataModel8 = function(enabled)
	if enabled then
		local v = fn178()

		if not v then
			dataModel11("Auto Favorite", "Gagal inisialisasi data.", 3)

			pcall(function(...)
				str:SetValue(false)
			end)

			return
		end
	end

	dataModel4.enabled = enabled
	fn156()
	dataModel11("Auto Favorite", "Stopped", 2)
end

tbl14.Callback = dataModel8
addToggle = addToggle(v70, tbl14)
str = addToggle
thread = addToggle
addToggle = tbl6:AddSection("Un-Favorite")
local tbl15 = {}
local n11 = bit32.bxor(n8, v63)
tbl15.enabled = false
tbl15.busy = false
dataModel7 = {}
tbl15.names = dataModel7
dataModel7 = {}
tbl15.rarities = dataModel7
dataModel7 = {}
tbl15.variants = dataModel7

thread = {
	Title = "Info",
	Content = "Un-favorite ikan yang cocok dengan filter.\nSemua filter aktif bekerja sebagai AND.\nFilter kosong diabaikan.\n\nContoh: Mythic + Corrupt \226\134\146 hanya un-favorite\nikan Mythic ber-variant Corrupt.",
}

addToggle:AddParagraph(thread)
local tbl16 = { Title = "Unfav Name", Multi = true }
thread = bit32.bxor(v64, 341620373)
local fishList = dataModel9.fishList
dataModel8 = addToggle
dataModel7 = addToggle.AddDropdown
local v71, v72 = fn99(thread, fishList)
tbl16.Options = v72
fn146 = {}
tbl16.Default = fn146
tbl16.NoSave = true

fn146 = function(arg)
	local v = tbl15
	local v2 = v15(arg)
	v.names = v2
end

tbl16.Callback = fn146
dataModel7(dataModel8, tbl16)
local tbl17 = { Title = "Unfav Variant", Multi = true }
thread = bit32.bxor(v71, 341620373)
local variantList = dataModel9.variantList
dataModel8 = addToggle
dataModel7 = addToggle.AddDropdown
local v73, v74 = fn99(thread, variantList)
tbl17.Options = v74
fn146 = {}
tbl17.Default = fn146
tbl17.NoSave = true

fn146 = function(arg)
	local v = tbl15
	local v2 = v15(arg)
	v.variants = v2
end

tbl17.Callback = fn146
dataModel7(dataModel8, tbl17)
thread = { Title = "Unfav Rarity", Multi = true, Options = dataModel2 }
local tbl18 = {}
dataModel8 = addToggle
dataModel7 = addToggle.AddDropdown
thread.Default = tbl18

thread.Callback = function(arg)
	local v = tbl15
	local v2 = v15(dataModel10(arg, flag3))
	v.rarities = v2
end

dataModel7(dataModel8, thread)
dataModel2 = { Title = "Un-Favorite Selected" }

local function fn159(...)
	if tbl15.busy then
		dataModel11("Un-Favorite", "Masih berjalan...", 2)

		return
	end

	local v = fn178()

	if not v then
		dataModel11("Un-Favorite", "Gagal inisialisasi data.", 3)

		return
	end

	local tbl = {
		names = tbl15.names,
		rarities = tbl15.rarities,
		variants = tbl15.variants,
	}

	local v3 = packed(tbl)

	if v3 then
		task.spawn(function(...)
			tbl15.enabled = true
			dataModel11("Un-Favorite", "Scanning...", 2)
			local n, n2 = fn155(tbl15, tbl, false)
			tbl15.enabled = false
			local str = "Cocok: %d | Berhasil: %d"
			local format = ("Cocok: %d | Berhasil: %d").format

			if n then
				if not n2 then
					n2 = 0
				end
			else
				n = 0

				if not n2 then
					n2 = 0
				end
			end

			format = format(str, n, n2)
			dataModel11("Un-Favorite", format, 4)
		end)

		return
	end

	dataModel11("Un-Favorite", "Pilih minimal satu filter dulu.", 3)
end

dataModel8 = addToggle
dataModel7 = addToggle.AddButton
dataModel2.Callback = fn159
dataModel7(dataModel8, dataModel2)

local function fn160(arg, arg2, title, arg5)
	local v = tbl6:AddSection(arg)
	local tbl = { enabled = false, busy = false }
	local n = 39025179

	local function fn223(...)
		return arg5
	end

	n = bit32.bxor(39025179, bit32.bxor(arg2, 229838673))
	local v4 = fn157(tbl, fn223, 284764591)
	local tbl2 = { Title = title, Default = false }
	local v5 = v4
	local n2 = 335726326

	local function fn224(enabled)
		if enabled then
			local v = fn178()

			if not v then
				dataModel11(title, "Gagal inisialisasi data.", 3)

				return
			end
		end

		tbl.enabled = enabled
		fn156()
		dataModel11(title, "Stopped", 2)
	end

	n2 = bit32.bxor(335726326, bit32.bxor(v5, 522119136))
	local v6 = v
	fn223 = v.AddToggle
	tbl2.Callback = fn224
	fn223(v6, tbl2)
end

local tbl19 = {}
thread = { Ruby = true }
tbl19.names = thread
thread = { Gemstone = true }
tbl19.variants = thread
dataModel2 = _key0
local n12 = dataModel2 + 1944521263
dataModel2 = n12
local HttpService = bit32.bor(n12, 0)
fn160("Auto Favorite Ruby (Gemstone)", HttpService, "Auto Favorite Ruby (Gemstone)", tbl19)
tbl19 = { tier = 5 }
thread = { Crystalized = true }
tbl19.variants = thread
HttpService = bit32.bxor(dataModel, 282024799)
fn160("Auto Favorite Legendary (Crystalized)", HttpService, "Auto Favorite Legendary (Crystalized)", tbl19)
dataModel2 = "Auto Favorite Legendary (Crystalized)"
local v75 = tbl6:AddSection("Auto Favorite Equipment", false)
local tbl20 = { enabled = false, busy = false }
thread = {}
tbl20.names = thread
thread = {}
tbl20.rarities = thread
thread = {}
tbl20.variants = thread

local function fn161(...)
	local tbl = {
		names = tbl20.names,
		rarities = tbl20.rarities,
		variants = tbl20.variants,
		types = n20,
	}

	return tbl
end

dataModel2 = _key0
fn157(tbl20, fn161, bit32.bxor(dataModel2, 2399589968))

dataModel2 = {
	Title = "Info",
	Content = "Auto favorite untuk barang NON-ikan di tab Items: <b>Gears</b> (Withering Core, Diamond Key, Diving Gear, ...), <b>Enchant Stones</b> (Enchant Stone, Transcended Stone, ...), <b>Trophies</b>, dan <b>Equipment</b>.\nRod tidak termasuk -- rod disimpan di bucket terpisah, bukan di Items.\n\nSemua filter bekerja sebagai AND, dan filter yang kosong diabaikan.\n<i>Kebanyakan equipment tidak punya variant, jadi mengisi filter Variant biasanya justru membuat tidak ada yang cocok.</i>",
}

v75:AddParagraph(dataModel2)

local function fn162(...)
	if not tbl20.enabled then
		return
	end

	task.spawn(function(...)
		local v = fn161()
		fn155(tbl20, v, true)
	end)
end

thread = { Title = "Equip Name", Multi = true }
dataModel2 = bit32.bxor(n11, 280017617)
local equipList = dataModel9.equipList
dataModel8 = v75
dataModel7 = v75.AddDropdown
local v76, v77 = fn99(dataModel2, equipList)
thread.Options = v77
fn146 = {}
thread.Default = fn146

fn146 = function(arg)
	local v = tbl20
	local v2 = v15(arg)
	v.names = v2
	fn162()
end

thread.Callback = fn146
dataModel7(dataModel8, thread)
thread = { Title = "Equip Variant", Multi = true }
dataModel2 = _key1
dataModel2 = bit32.bxor(dataModel2, 3441207185)
local variantList2 = dataModel9.variantList
dataModel8 = v75
dataModel7 = v75.AddDropdown
local v78, v80 = fn99(dataModel2, variantList2)
thread.Options = v80
dataModel6 = {}
thread.Default = dataModel6

dataModel6 = function(arg)
	local v = tbl20
	local v2 = v15(arg)
	v.variants = v2
	fn162()
end

thread.Callback = dataModel6
dataModel7(dataModel8, thread)
dataModel2 = { Title = "Equip Rarity", Multi = true, Options = dataModel3 }
dataModel7 = {}
thread = v75
dataModel6 = v75.AddDropdown
dataModel2.Default = dataModel7

dataModel7 = function(arg)
	local v = tbl20
	local v2 = v15(dataModel10(arg, fn177))
	v.rarities = v2
	fn162()
end

dataModel2.Callback = dataModel7
dataModel6(thread, dataModel2)
dataModel3 = nil
local addTab = v75
HttpService = v75.AddToggle
dataModel2 = HttpService
tbl19 = { Title = "Auto Favorite Equipment", Default = false }

thread = function(enabled)
	if enabled then
		local v = fn178()

		if not v then
			dataModel11("Auto Favorite Equipment", "Gagal inisialisasi data.", 3)

			pcall(function(...)
				dataModel3:SetValue(false)
			end)

			return
		end
	end

	tbl20.enabled = enabled
	fn156()
	dataModel11("Auto Favorite Equipment", "Stopped", 2)
end

tbl19.Callback = thread
HttpService = HttpService(addTab, tbl19)
dataModel3 = HttpService
dataModel2 = "Name"
dataModel7 = "Variant"
dataModel8 = "Equip_Name"
fn146 = "Equip_Variant"

local function fn163(arg, arg4, arg5)
	if v12.flags then
		local v = v12.flags[arg]

		if v then
			if v.SetValues then
				pcall(function(...)
					local tbl = arg5
					local v2 = v
					local setValues = v.SetValues

					if not arg5 then
						tbl = {}
					end

					setValues(v2, arg4, tbl)
				end)

				return
			end
		end
	end
end

local v81 = fn103

local function fn164(list, arg)
	local tbl = {}
	local v = v15
	local v2 = v(arg)
	v = next(v2)
	local flag = v ~= nil

	if not list then
		list = {}
	end

	local v3, v4, v5 = pairs(list)
	v = v3
	list = v4
	arg = v5

	for v in v, list, arg do
		if v2[v] then
			tbl[#tbl + 1] = v
		elseif not flag then
			tbl[#tbl + 1] = v
		end
	end

	table.sort(tbl)

	return tbl
end

local function fn165(arg, arg2)
	local v = v12.ConfigSystem.Get("MultiDropdowns." .. arg, {})

	return dataModel10(v, v15(arg2))
end

local function fn166(arg, arg2, arg3, arg4, arg5, arg6)
	local v1, v2, v3, v4
	if arg then
		v1 = fn165(arg3, arg4)
		v2 = v1
		v3 = fn165(arg6, dataModel9.variantList)
		v4 = v3
		local v = v15(v1)
		local v2 = v15(v3)
		arg2.names = v
		arg2.variants = v2
	else
		v1 = fn164(arg2.names, arg4)
		v2 = v1
		v3 = fn164(arg2.variants, dataModel9.variantList)
		v4 = v3
	end

	local v3 = v81(arg4, v1, arg5)
	fn163(arg3, v3, v2)
	local v4 = v81(dataModel9.variantList, v3, "No Variants Found")
	fn163(arg6, v4, v4)
end

local function fn167(arg)
	fn166(arg, dataModel4, "Name", dataModel9.fishList, "No Fish Found", "Variant")
	fn166(arg, tbl20, "Equip_Name", dataModel9.equipList, "No Equipment Found", "Equip_Variant")
	local v = v81(dataModel9.fishList, {}, "No Fish Found")
	arg = fn163
	arg("Unfav_Name", v, {})
	local v2 = v81(dataModel9.variantList, {}, "No Variants Found")
	arg = fn163
	arg("Unfav_Variant", v2, {})
end

dataModel6 = _key1
local n13 = dataModel6 - 3520265242
n9 = n13

local function fn168(...)
	local flag = #dataModel9.fishList > 0

	if flag then
		flag = #dataModel9.variantList > 0

		if flag then
			return #dataModel9.equipList > 0
		end
	end

	return flag
end

local function fn169(arg)
	v17()
	fn167(arg)

	return #dataModel9.fishList, #dataModel9.variantList, #dataModel9.equipList
end

v19 = { Title = "Refresh Lists" }
tbl5 = bit32.bxor(v63, 215908450)
tbl5 = bit32.bxor(n13, tbl5)
n9 = tbl5

tbl5 = function(...)
	local v, v2, v3 = fn169(false)
	local str = ("Fish: %d | Variant: %d | Equipment: %d"):format(v, v2, v3)
	dataModel11("Refresh", str, 3)
end

thread = v48
dataModel6 = v48.AddButton
v19.Callback = tbl5
dataModel6(thread, v19)
v19 = { Title = "Refresh List Items" }

tbl5 = function(...)
	local v, v2 = fn169(false)
	local str = ("Fish: %d | Variant: %d"):format(v, v2)
	dataModel11("Refresh", str, 3)
end

thread = addToggle
dataModel6 = addToggle.AddButton
v19.Callback = tbl5
dataModel6(thread, v19)
dataModel6 = task.spawn
thread = _key1
local n14 = thread - 3602911255
thread = n14

v19 = function(...)
	local loaded
	local n = game:IsLoaded()

	if not n then
		loaded = game.Loaded
		loaded:Wait()
	end

	task.wait(1)
	n = fn178
	n = n()

	if not n then
		task.wait(2)
		n = fn178
		n()
	end

	n = dataModel18

	if not n then
		n = v17
		n()
		n = 1
		local n2 = 30
		loaded = 1

		for n = n, n2, loaded do
			n2 = fn168
			n2 = n2()

			if n2 then
				break
			end

			task.wait(2)
			n = v17
			n()
		end

		n = fn167
		n(true)
	end

	n = dataModel9.fishList
	local length = #n
	n = dataModel9.variantList
	local length2 = #n
	n = dataModel9.equipList
	local length3 = #n

	if 0 >= length then
		if 0 >= length2 then
			if 0 >= length3 then
				return
			end
		end
	end

	loaded = ("Loaded: %d fish | %d variants | %d equipment"):format(length, length2, length3)
	n = dataModel11
	n("Auto Favorite", loaded, 3)
end

v20 = _key0
v20 = bit32.bxor(v20, 2586393638)
v20 = bit32.bxor(n14, v20)
thread = v20
task.spawn(v19)
dataModel2 = nil

dataModel3 = function(...)
	local v1, v2, n, v5
	local typeName = dataModel2

	if typeName then
		typeName = dataModel2

		return typeName
	end

	if getfenv then
		v1 = getfenv(0)

		if not v1 then
			v1 = _G
		end
	else
		v1 = _G
	end

	typeName = getgenv

	if typeName then
		typeName = getgenv
		v2 = typeName()

		if not v2 then
			v2 = {}
		end
	else
		v2 = {}
	end

	typeName = { "request", "http_request" }

	for typeName2, n in ipairs(typeName) do
		v5 = rawget(v1, n)

		if not v5 then
			v5 = rawget(v2, n)
		end

		typeName = type(v5)

		if typeName == "function" then
			dataModel2 = v5

			return v5
		end
	end

	local tbl = {}
	local v = syn
	local v2 = fluxus
	local v3 = solara
	tbl[1] = v
	tbl[2] = v2
	tbl[3] = v3
	local packed = table.pack(rawget(_G, "http"))
	table.move(packed, 1, packed.n, 4, tbl)
	typeName = 1
	local typeName2 = 4
	n = 1

	for typeName = typeName, typeName2, n do
		typeName = tbl[typeName]
		typeName2 = type(typeName)

		if typeName2 == "table" then
			n = typeName.request
			typeName2 = type(n)

			if typeName2 == "function" then
				typeName2 = typeName.request
				dataModel2 = typeName2
				typeName = typeName.request

				return typeName
			end
		end
	end

	return v5
end

dataModel4 = nil
dataModel5 = false
dataModel6 = _key0
dataModel6 = dataModel6 - 2576276550

thread = function(...)
	local ok2, v2
	local ok = dataModel4

	if ok then
		ok = dataModel4

		return ok
	end

	while true do
		ok = dataModel5

		if not ok then
			break
		end

		task.wait(0.1)
	end

	ok = dataModel4

	if ok then
		ok = dataModel4

		return ok
	end

	dataModel5 = true
	local str = "https://raw.githubusercontent.com/4LynxX/Coords/refs/heads/main/coords.json"
	local result2 = v2
	ok = 1
	local result = 3
	local n = 1

	for n = ok, result, n do
		local _key1
		ok2 = 237027349

		local function fn231(...)
			local body = dataModel3
			body = body()

			if not body then
				return game:HttpGet("https://raw.githubusercontent.com/4LynxX/Coords/refs/heads/main/coords.json")
			end

			local tbl = { Url = str, Method = "GET" }
			body = body(tbl)

			if not body then
				return body
			end

			body = body.Body

			return body
		end

		ok = _key1
		ok = bit32.bor(ok - 3956054800, 0)
		ok = bit32.bxor(237027349, ok)
		ok2 = ok
		result = fn231
		ok, result = pcall(fn231)
		local result3 = result

		if ok then
			result = type
			result = type(result3)
			ok = result == "string"

			if ok then
				result = #result3
				ok = result > 10

				if ok then
					break
				end
			end
		end

		ok = table.pack(("[IslandCoords] gagal ambil coords (%d/3): %s"):format(n, tostring(result3)))
		warn(table.unpack(ok, 1, ok.n))

		if not (n >= 3) then
			task.wait(2)
		end
	end

	if result2 then
		result = 324816314

		n = function(...)
			if isfolder then
				if makefolder then
					local lynxGUIConfigs = isfolder("LynxGUI_Configs")

					if not lynxGUIConfigs then
						makefolder("LynxGUI_Configs")
					end
				end
			end

			if not writefile then
				return
			end

			writefile("LynxGUI_Configs/island_coords.json", result2)
		end

		result = 362961258
		pcall(n)
	else
		ok = isfile

		if ok then
			ok = readfile

			if ok then
				ok = isfile
				ok = ok("LynxGUI_Configs/island_coords.json")

				if ok then
					local v = readfile
					result = v
					ok, result = pcall(v, "LynxGUI_Configs/island_coords.json")

					if ok then
						result2 = result
					end
				end
			end
		end
	end

	local n2 = 240625063

	local function fn232(...)
		local HttpService = game:GetService("HttpService")

		return HttpService:JSONDecode(result2)
	end

	result = fn232
	n2 = 468426612
	ok, result = pcall(fn232)
	local tbl = v2

	if ok then
		ok = type(result)
		tbl = v2

		if ok == "table" then
			tbl = {}

			for ok, result in pairs(result) do
				if type(result) == "table" then
					if result.pos then
						if result.look then
							local tbl2 = {}
							ok2 = result.pos[2]
							tbl2.pos = Vector3.new(result.pos[1], ok2, result.pos[3])
							ok2 = result.look[2]
							tbl2.look = Vector3.new(result.look[1], ok2, result.look[3])
							tbl[ok] = tbl2
						end
					end
				end
			end
		end
	end

	dataModel4 = tbl
	dataModel5 = false

	return tbl
end

dataModel2 = HttpService
local thread2 = thread
HttpService = game:GetService("HttpService")
dataModel7 = "LynxGUI_Configs"
dataModel8 = "LynxGUI_Configs/LynxSavedLocationn.json"

n5 = {
	SelectedIsland = nil,
	SelectedPlayer = nil,
	SelectedPlayerLabel = nil,
	AutoTeleportEnabled = false,
	AutoTeleportConn = nil,
	ForceTeleportCancel = false,
}

flag3 = function(character)
	if not character then
		character = localPlayer.Character

		if not character then
			return character
		end
	end

	local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

	return humanoidRootPart
end

n20 = function(arg)
	local character = localPlayer.Character
	local v = flag3(character)

	if not v then
		return false
	end

	local ok = pcall(function(...)
		if character.PrimaryPart then
			character:PivotTo(arg)

			return
		end

		v.CFrame = arg
	end)

	return ok
end

dataModel14 = function(title, description)
	v12:MakeNotify({ Title = title, Description = description, Delay = 3 })
end

packed = function(arg)
	n5.ForceTeleportCancel = false

	task.spawn(function(...)
		local n = 1
		local n2 = 10
		local n3 = 1

		for n = n, n2, n3 do
			n = n5.ForceTeleportCancel

			if n then
				break
			end

			n = flag2

			if n then
				task.wait(0.5)
			else
				n = flag3
				n = n()

				if n then
					n2 = n.Parent

					if n2 then
						n3 = arg
						n.CFrame = n3
					end
				end

				task.wait(0.1)
			end
		end
	end)
end

n6 = function(...)
	local result, v2
	local function fn233(...)
		local v = readfile
		local v2 = HttpService
		local jSONDecode = HttpService.JSONDecode

		return jSONDecode(v2, v("LynxGUI_Configs/LynxSavedLocationn.json"))
	end

	local ok = pcall
	ok, result = pcall(fn233)

	if not ok then
		return v2
	end

	ok = type
	ok = type(result)

	if ok ~= "table" then
		return fn233
	end

	ok = #result

	if ok ~= 12 then
		return fn233
	end

	ok = v2

	local ok2 = pcall(function(...)
		ok = CFrame.new(table.unpack(result))
	end)

	if ok2 then
		return ok
	end

	return fn233
end

tbl19 = ReplicatedStorage2
addTab = ReplicatedStorage2.AddTab
dataModel2 = addTab
local tbl21 = { Name = "Teleport", Icon = "gps" }
addTab = addTab(tbl19, tbl21)
dataModel6 = {}
thread = {}
str = false
dataModel3 = nil

fn177 = function(...)
	local v1, v11, v2, v3, v4
	if not dataModel3 then
		return
	end

	if 0 >= #thread then
		local v, v3, v4

		local _state_0 = 2
		while true do
			if _state_0 == 2 then
				v1 = { "(Gagal load)" }
				v2 = v1
				_state_0 = 3
			elseif _state_0 == 3 then
				v3 = thread
				v4 = #v3

				if v3 then
					break
				end

				_state_0 = 22
			elseif _state_0 == 22 then
				v11 = thread

				if thread then
					_state_0 = 23
				else
					_state_0 = 2
				end
			elseif _state_0 == 23 then
				v2 = v11
				_state_0 = 3
			else
				break
			end
		end

		if 0 >= v4 then
			v3 = v
		else
			local v5

			local ok, result = pcall(function(...)
				local v1
				return v12.ConfigSystem.Get("Dropdowns.Select_Island", v1)
			end)

			v3 = v5

			if ok then
				if type(result) ~= "string" then
					v3 = v5
				else
					v3 = v

					if dataModel6[result] then
						v3 = result
					end
				end
			end
		end

		local v7 = v12

		if v12 then
			if v12.flags then
				local select_Island = v12.flags.Select_Island
				v4 = select_Island

				if select_Island then
					if v4.SetValues then
						pcall(function(...)
							v4:SetValues(v2, v3)
						end)

						if not v3 then
							return
						end

						n5.SelectedIsland = v3

						return
					end
				end
			end

			if dataModel3.SetOptions then
				dataModel3:SetOptions(v2)

				if not v3 then
					return
				end

				n5.SelectedIsland = v3

				return
			elseif v3 then
				n5.SelectedIsland = v3

				return
			end

			return
		end

		v4 = v7
	else
		v11 = thread

		if thread then
			v2 = v11
		else
			v1 = { "(Gagal load)" }
			v2 = v1
		end
	end

	v3 = thread
	v4 = #v3
end

dataModel9 = function(arg)
	if not str then
		task.spawn(function(...)
			local v = thread2
			local v2 = v()

			if v2 then
				local v3 = dataModel6
				table.clear(v3)
				v3 = thread
				table.clear(v3)

				for v, v3 in pairs(v2) do
					dataModel6[v] = v3
					thread[#thread + 1] = v
				end

				v3 = thread
				table.sort(v3)
				str = true
			else
				warn("[Teleport] Gagal load island coords.")
			end

			v = fn177
			v()
			v = str

			if v then
				v = arg

				if v then
					v = arg
					v()

					return
				end
			end
		end)

		return
	end

	if not arg then
		return
	end

	arg()
end

dataModel9()
dataModel2 = tbl19
tbl19 = addTab:AddSection("Teleport to Island")
v15 = fn104
local v82 = tbl19
local addDropdown = tbl19.AddDropdown
dataModel2 = addDropdown
local tbl22 = { Title = "Select Island", Multi = false }
dataModel4 = { "Loading..." }
tbl22.Options = dataModel4
tbl22.Default = nil

dataModel5 = function(arg)
	local str = v15(arg)

	if str ~= "Loading..." then
		if str == "(Gagal load)" then
			str = ""
		end
	else
		str = ""
	end

	n5.SelectedIsland = str
end

tbl22.Callback = dataModel5
addDropdown = addDropdown(v82, tbl22)
dataModel3 = addDropdown
dataModel2 = { Title = "Teleport" }

dataModel11 = function(...)
	if not str then
		dataModel9(function(...)
			dataModel14("Teleport", "Island list dimuat, pilih island lalu tekan Teleport lagi.")
		end)

		return
	end

	if n5.SelectedIsland ~= "" then
		local v = dataModel6[n5.SelectedIsland]

		if v then
			local v2 = n20(CFrame.new(v.pos + Vector3.new(0, 5, 0), v.look + Vector3.new(0, 5, 0)))

			if v2 then
				dataModel14("Teleport", "Teleported to " .. n5.SelectedIsland)

				return
			end

			dataModel14("Teleport", "Karakter belum siap!")

			return
		end
	end

	dataModel14("Teleport", "Pilih island dulu dari dropdown!")
end

dataModel5 = tbl19
dataModel4 = tbl19.AddButton
dataModel2.Callback = dataModel11
dataModel4(dataModel5, dataModel2)
dataModel2 = os.clock
dataModel2 = os.clock()
dataModel10 = false
dataModel11 = { Title = "Auto Teleport on Execute", Default = false }

v17 = function(arg)
	if not arg then
		return
	end

	if dataModel10 then
		return
	end

	local now = os.clock()

	if not (60 >= now - dataModel2) then
		return
	end

	dataModel10 = true

	task.spawn(function(...)
		local now = os.clock()

		while true do
			local now2 = os.clock()

			if now2 - now >= 30 then
				break
			end

			local v = str

			if str then
				if not n5.SelectedIsland then
					task.wait(0.5)
				end
			end

			if dataModel6[n5.SelectedIsland] then
				local v2 = flag3()

				if v2 then
					break
				end

				task.wait(0.5)
			else
				task.wait(0.5)
			end
		end

		if n5.SelectedIsland then
			local v3 = dataModel6[n5.SelectedIsland]

			if v3 then
				task.wait(1)
				local v4 = n20(CFrame.new(v3.pos + Vector3.new(0, 5, 0), v3.look + Vector3.new(0, 5, 0)))

				if not v4 then
					return
				end

				dataModel14("Auto Teleport", "Teleported to " .. n5.SelectedIsland)

				return
			end
		end

		dataModel14("Auto Teleport", "Pilih island dulu di Select Island.")
	end)
end

dataModel5 = tbl19
dataModel4 = tbl19.AddToggle
dataModel11.Callback = v17
dataModel4(dataModel5, dataModel11)
dataModel2 = "Teleport to Island"
local v83 = addTab:AddSection("Teleport to Player", false)
dataModel4 = {}
dataModel5 = {}
dataModel2 = _key0
dataModel2 = bit32.bor(dataModel2, dataModel)

dataModel6 = function(...)
	local v = dataModel4
	table.clear(v)
	v = dataModel5
	table.clear(v)

	for _, v in ipairs(Players:GetPlayers()) do
		if v ~= localPlayer then
			local displayName = v.DisplayName

			if not displayName then
				displayName = v.Name
			end

			local str = displayName .. " (" .. v.Name .. ")"
			dataModel4[#dataModel4 + 1] = str
			dataModel5[str] = v
		end
	end

	v = dataModel4
	table.sort(v)
end

dataModel6()
dataModel2 = _key1
local n15 = bit32.bxor(n11, dataModel2)
v82 = v83
addDropdown = v83.AddDropdown
dataModel2 = addDropdown

local tbl23 = {
	Title = "Select Player",
	Multi = false,
	Options = dataModel4,
	Default = nil,
	NoSave = false,
}

thread = _key1
thread = bit32.bxor(thread, 3646480421)

str = function(selectedPlayerLabel)
	if type(selectedPlayerLabel) == "table" then
		local v, v2 = next(selectedPlayerLabel)
		selectedPlayerLabel = v2

		if type(v) == "number" then
			if not selectedPlayerLabel then
				type(selectedPlayerLabel)
				selectedPlayerLabel = v
			end

			if type(selectedPlayerLabel) ~= "string" then
				selectedPlayerLabel = ""
			elseif not selectedPlayerLabel then
				selectedPlayerLabel = ""
			end

			n5.SelectedPlayer = dataModel5[selectedPlayerLabel]
			n5.SelectedPlayerLabel = selectedPlayerLabel

			return
		end

		type(selectedPlayerLabel)
		selectedPlayerLabel = v
	end
end

fn177 = bit32.bxor(n15, 3411329053)
fn177 = bit32.bxor(thread, fn177)
thread = fn177
tbl23.Callback = str
addDropdown = addDropdown(v82, tbl23)
str = { Title = "Teleport to selected Player" }

dataModel9 = function(...)
	if not n5.SelectedPlayer then
		dataModel14("Teleport", "Pilih player dulu dari dropdown!")

		return
	end

	local v = flag3()

	if not v then
		dataModel14("Teleport", "Karakter kamu belum siap!")

		return
	end

	local characters2 = workspace:FindFirstChild("Characters")
	local characters = characters2

	if characters2 then
		local child = characters:FindFirstChild(n5.SelectedPlayer.Name)

		if child then
			local humanoidRootPart = child:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart then
				n20(humanoidRootPart.CFrame * CFrame.new(0, 3, 0))
				local selectedPlayerLabel = n5.SelectedPlayerLabel

				if not selectedPlayerLabel then
					selectedPlayerLabel = ""
				end

				dataModel14("Teleport", "Teleported to " .. selectedPlayerLabel)

				return
			end
		end
	end

	dataModel14("Teleport", "Karakter target tidak ditemukan!")
end

dataModel3 = v83
dataModel2 = v83.AddButton
str.Callback = dataModel9
dataModel2(dataModel3, str)
str = { Title = "Refresh Player List" }

dataModel9 = function(...)
	dataModel6()

	if addDropdown then
		if addDropdown.SetOptions then
			addDropdown:SetOptions(dataModel4)
		end
	end

	dataModel14("Teleport", "Player list diperbarui.")
end

dataModel3 = v83
dataModel2 = v83.AddButton
str.Callback = dataModel9
dataModel2(dataModel3, str)
dataModel2 = v83
local v84 = addTab:AddSection("Saved Location", false)
dataModel3 = nil
dataModel2 = { Title = "Save Current Location" }

thread = function(...)
	local v2, v3
	local v = flag3()

	if not v then
		dataModel14("Error", "Character tidak ditemukan!")

		return
	end

	pcall(fn115)

	local ok = pcall(function(...)
		local v4 = writefile
		local v2 = HttpService
		local jSONEncode = HttpService.JSONEncode
		local tbl = {}
		local v3 = jSONEncode
		jSONEncode = v.CFrame
		local packed = table.pack(jSONEncode:GetComponents())
		table.move(packed, 1, packed.n, 1, tbl)
		jSONEncode = table.pack(v3(v2, tbl))
		v4("LynxGUI_Configs/LynxSavedLocationn.json", table.unpack(jSONEncode, 1, jSONEncode.n))
	end)

	if ok then
		v2 = "Saved"
		v3 = "Lokasi berhasil disimpan!"
	else
		v2 = "Error"
		v3 = "Gagal menyimpan lokasi!"
	end

	dataModel14(v2, v3)
end

dataModel5 = v84
dataModel4 = v84.AddButton
dataModel2.Callback = thread
dataModel4(dataModel5, dataModel2)
dataModel2 = { Title = "Teleport to Saved" }

thread = function(...)
	local v = n6()

	if not v then
		dataModel14("Error", "Tidak ada lokasi tersimpan!")

		return
	end

	local v2 = flag3()

	if not v2 then
		dataModel14("Error", "Character tidak ditemukan!")

		return
	end

	packed(v)
	dataModel14("Teleported", "Teleport ke lokasi tersimpan berhasil!")
end

dataModel5 = v84
dataModel4 = v84.AddButton
dataModel2.Callback = thread
dataModel4(dataModel5, dataModel2)
dataModel2 = { Title = "Reset Saved Location" }

thread = function(...)
	n5.ForceTeleportCancel = true
	n5.AutoTeleportEnabled = false
	local autoTeleportConn = n5.AutoTeleportConn

	if autoTeleportConn then
		local v
		n5.AutoTeleportConn:Disconnect()
		n5.AutoTeleportConn = v
	end

	autoTeleportConn = dataModel3

	if autoTeleportConn then
		autoTeleportConn = pcall

		pcall(function(...)
			dataModel3:SetValue(false)
		end)
	end

	autoTeleportConn = false

	pcall(function(...)
		local lynxGUIConfigsLynxSavedLocationnJson = isfile("LynxGUI_Configs/LynxSavedLocationn.json")

		if not lynxGUIConfigsLynxSavedLocationnJson then
			autoTeleportConn = true

			return
		end

		delfile("LynxGUI_Configs/LynxSavedLocationn.json")
		local lynxGUIConfigsLynxSavedLocationnJson2 = isfile("LynxGUI_Configs/LynxSavedLocationn.json")
		autoTeleportConn = not lynxGUIConfigsLynxSavedLocationnJson2
	end)

	n5.ForceTeleportCancel = false
	dataModel14("Error", "Gagal menghapus file lokasi!")
end

dataModel5 = v84
dataModel4 = v84.AddButton
dataModel2.Callback = thread
dataModel4(dataModel5, dataModel2)
v82 = v84
addDropdown = v84.AddToggle
dataModel2 = addDropdown
local tbl24 = { Title = "Auto Teleport on Spawn", Default = false }

dataModel5 = function(fn234)
	if fn234 then
		if n5.AutoTeleportEnabled then
			return
		end

		n5.AutoTeleportEnabled = true

		fn234 = function(arg)
			task.spawn(function(...)
				local humanoidRootPart = arg:WaitForChild("HumanoidRootPart", 10)

				if not humanoidRootPart then
					return
				end

				task.wait(1.5)
				local n = 0

				while flag2 do
					task.wait(1)
					n = n + 1
				end

				local v = n6()

				if not v then
					return
				end

				packed(v)
				dataModel14("Auto Teleport", "Teleported ke lokasi tersimpan!")
			end)
		end

		local v = n5
		local v2 = localPlayer.CharacterAdded:Connect(fn234)
		v.AutoTeleportConn = v2

		if localPlayer.Character then
			fn234(localPlayer.Character)

			return
		end
	else
		n5.AutoTeleportEnabled = false

		if n5.AutoTeleportConn then
			n5.AutoTeleportConn:Disconnect()
			n5.AutoTeleportConn = nil

			return
		end
	end
end

tbl24.Callback = dataModel5
addDropdown = addDropdown(v82, tbl24)
local tbl25 = { active = false }
dataModel3 = {}
tbl25.selectedEvents = dataModel3
tbl25.priorityEvent = nil
tbl25.loopThread = nil
tbl25.origCF = nil
tbl25.curCF = nil
tbl25.curEventName = nil
tbl25.curIsGlacial = false
tbl25.charConn = nil
dataModel4 = _key1
dataModel4 = dataModel4 - n15
tbl25.refreshThread = nil
tbl25.wowAutoEnabled = false

dataModel2 = function(arg)
	local v = fn136()

	if not v then
		return nil
	end

	local n = 94607722

	local function fn235(...)
		local v2 = v

		return v2.Client:GetReplion("Events")
	end

	n = bit32.bxor(94607722, bit32.bxor(arg, 103815851))
	local ok, result = pcall(fn235)

	if ok then
		if result then
			return result
		end
	end

	local n2 = 123974058

	local function fn236(...)
		local v2 = v

		return v2.Client:WaitReplion("Events")
	end

	n2 = 347694545
	local ok2, result2 = pcall(fn236)

	if ok2 then
		if result2 then
			return result2
		end
	end

	return nil
end

dataModel3 = bit32.bxor(n15, 3697694712)
fn177 = dataModel2(dataModel3)
dataModel2 = addDropdown
addDropdown = table.pack(ReplicatedStorage:FindFirstChild("Events"))
dataModel9 = fn134(table.unpack(addDropdown, 1, addDropdown.n))

v15 = {
	Cloudy = true,
	Day = true,
	["Increased Luck"] = true,
	Mutated = true,
	Night = true,
	Snow = true,
	["Sparkling Cove"] = true,
	Storm = true,
	Wind = true,
	Radiant = true,
	["Present Rain"] = true,
	["Admin - Super Mutated"] = true,
	["Admin - Shocked"] = true,
	["Admin - MEGA Luck"] = true,
	["Admin - Super Luck"] = true,
	["Admin - Night Celebration"] = true,
	["Admin - Forgotten Tier"] = true,
	["Admin - Galaxy Storm"] = true,
}

dataModel5 = CFrame.new
dataModel3 = Vector3.new(877.625, 3.9189999103546143, 3692.85498046875)
dataModel4 = Vector3.new(872.989013671875, 3.9189999103546143, 3683.9951171875)
dataModel2 = CFrame.new
dataModel2 = CFrame.new(Vector3.new(877.625, 3.9189999103546143, 3692.85498046875), Vector3.new(872.989013671875, 3.9189999103546143, 3683.9951171875))
dataModel6 = dataModel2
flag2 = false
dataModel2 = bit32.bxor(dataModel, 45152878)
dataModel10 = dataModel2

dataModel11 = function(...)
	local typeName = fn177

	if not typeName then
		typeName = {}

		return typeName
	end

	local v = fn177:Get("Events")
	local tbl = {}
	typeName = type(v)

	if typeName ~= "table" then
		return tbl
	end

	for typeName, v in pairs(v) do
		if typeof(v) == "string" then
			tbl[v] = true
		end
	end

	return tbl
end

fn178 = function(...)
	local tbl = {}
	local glacialSerpent = dataModel9

	if glacialSerpent then
		local v = dataModel9

		for glacialSerpent, value in pairs(v) do
			local coordinates = value.Coordinates

			if coordinates then
				coordinates = v15[glacialSerpent]

				if not coordinates then
					coordinates = #tbl
					tbl[coordinates + 1] = glacialSerpent
				end
			end
		end
	end

	for coordinates, v in ipairs(tbl) do
		glacialSerpent = string.find(v, "Glacial Serpent")

		if glacialSerpent then
			table.sort(tbl)

			return tbl
		end
	end

	glacialSerpent = #tbl
	tbl[glacialSerpent + 1] = "Glacial Serpent"
	table.sort(tbl)

	return tbl
end

v17 = fn105
dataModel2 = bit32.bxor(n15, 3496124787)
dataModel12 = dataModel2

dataModel15 = function(arg, z)
	local hipHeight
	if not arg then
		return
	end

	if not z then
		z = flag3(arg)

		if not z then
			return
		end
	end

	local raycastParams = RaycastParams.new()
	raycastParams.FilterType = Enum.RaycastFilterType.Exclude
	local tbl = { arg }
	raycastParams.FilterDescendantsInstances = tbl
	raycastParams.IgnoreWater = false
	local rayResult = workspace:Raycast(z.Position + Vector3.new(0, 60, 0), Vector3.new(0, -220, 0), raycastParams)

	if not rayResult then
		return
	end

	local humanoid = arg:FindFirstChildOfClass("Humanoid")
	local y = rayResult.Position.Y

	if humanoid then
		hipHeight = humanoid.HipHeight

		if not hipHeight then
			hipHeight = 2
		end
	else
		hipHeight = 2
	end

	local n = y + hipHeight + 2.5
	local pivot = arg:GetPivot()
	z = pivot.Position.Z
	arg:PivotTo(pivot.Rotation + Vector3.new(pivot.Position.X, n, z))
end

dataModel16 = {}
dataModel2 = _key1
dataModel2 = bit32.bxor(dataModel2, 4207570128)
dataModel2 = bit32.bxor(dataModel10, dataModel2)
dataModel10 = dataModel2
local tbl26 = {}
local n16 = 3
dataModel2 = bit32.bxor(dataModel, 497565745)
dataModel2 = bit32.bxor(dataModel12, dataModel2)
dataModel12 = dataModel2

local function fn170(arg)
	local _key0, _key1, basePart, isMatch, part2, v10, parent, name
	local flag = not arg

	if flag then
		return nil
	end

	local glacialSerpent = string.find(arg, "Glacial Serpent")

	if glacialSerpent then
		return _key1, true
	end

	local now = tick()
	flag = dataModel16[arg]

	if flag then
		parent = flag.Parent

		if parent then
			parent = tbl26[arg]

			if parent then
				parent = tbl26[arg]
				glacialSerpent = n16

				if not (now - parent >= glacialSerpent) then
					flag = flag.CFrame

					return flag, false
				end
			end
		end
	end

	dataModel16[arg] = nil
	local tbl = {}
	local part = table.pack(workspace:GetChildren())

	for flag, parent in ipairs(table.unpack(part, 1, part.n)) do
		name = parent.Name

		if name == "Props" then
			name = #tbl
			tbl[name + 1] = parent
		end
	end

	flag = _key0
	local n = flag - 1184742350
	local v = n

	local function fn237(arg3, arg2)
		dataModel16[arg] = arg2
		tbl26[arg] = now

		return arg2.CFrame, false
	end

	flag = _key1
	flag = bit32.bxor(flag, 3862175116)
	flag = bit32.bxor(n, flag)
	v = flag

	for name, part in ipairs(tbl) do
		flag = table.pack(part:GetChildren())

		for _, item in ipairs(table.unpack(flag, 1, flag.n)) do
			flag = table.pack(item:GetDescendants())

			for _, item2 in ipairs(table.unpack(flag, 1, flag.n)) do
				isMatch = item2:IsA("TextLabel")

				if isMatch then
					flag = item2.Name

					if flag == "DisplayName" then
						flag = item2.ContentText
						glacialSerpent = flag ~= ""

						if glacialSerpent then
							glacialSerpent = item2.ContentText

							if not glacialSerpent then
								glacialSerpent = item2.Text
							end
						else
							glacialSerpent = item2.Text
						end

						glacialSerpent = glacialSerpent:lower()
						flag = arg:lower()

						if glacialSerpent == flag then
							basePart = item2:FindFirstAncestorWhichIsA("BasePart")

							if not basePart then
								part2 = item:FindFirstChild("Part")
								basePart = part2

								if not part2 then
									continue
								end
							end

							isMatch = basePart:IsA("BasePart")

							if isMatch then
								flag, parent = fn237(19709311, basePart)

								return flag, parent
							end
						end
					end
				end
			end
		end
	end

	name, part, v10 = ipairs(tbl)
	tbl = name
	basePart = part
	part2 = v10

	for tbl, basePart in tbl, basePart, part2 do
		name = basePart:FindFirstChild(arg)

		if name then
			part = name:FindFirstChild(arg, true)

			if part then
				isMatch = part:IsA("BasePart")

				if isMatch then
					flag, parent = fn237(19709311, part)

					return flag, parent
				end
			end

			part = name:FindFirstChild("Part")

			if part then
				isMatch = part:IsA("BasePart")

				if isMatch then
					flag, parent = fn237(19709311, part)

					return flag, parent
				end
			end

			flag = table.pack(name:GetDescendants())
			local v2, v4, v5 = ipairs(table.unpack(flag, 1, flag.n))
			parent = math.huge
			glacialSerpent = nil

			for v2, v4 in v2, v4, v5 do
				isMatch = v4:IsA("BasePart")

				if isMatch then
					flag = v4.Position
					flag = flag.Y

					if not (flag >= parent) then
						flag = v4.Position
						flag = flag.Y

						if not (-10 >= flag) then
							flag = v4.Position
							parent = flag.Y
							glacialSerpent = v4
						end
					end
				end
			end

			if glacialSerpent then
				flag, parent = fn237(19709311, glacialSerpent)

				return flag, parent
			end
		end
	end

	flag = dataModel9
	parent = dataModel9

	if flag then
		parent = dataModel9[arg]

		if not parent then
			return nil
		end
	elseif not parent then
		return nil
	end

	flag = parent.Coordinates

	if not flag then
		return nil
	end

	glacialSerpent = parent.Coordinates
	glacialSerpent = #glacialSerpent
	flag = glacialSerpent > 0

	if not flag then
		return nil
	end

	glacialSerpent = flag3
	glacialSerpent = glacialSerpent()
	name = parent.Coordinates
	name = name[1]
	part = parent.Coordinates
	part = #part
	part = part > 1

	if part then
		if glacialSerpent then
			local v6, v7
			parent = parent.Coordinates
			isMatch, v6, v7 = ipairs(parent)
			flag = math.huge

			for isMatch, v6 in isMatch, v6, v7 do
				parent = glacialSerpent.Position
				parent = (parent - v6).Magnitude

				if not (parent >= flag) then
					flag = parent
					name = v6
				end
			end
		end
	end

	CFrame.new(name)

	return _key1, false
end

local v85 = fn106

local function fn171(...)
	local v2, v5
	tbl25.active = false
	local loopThread = tbl25.loopThread

	if loopThread then
		local v
		v2 = task.cancel
		pcall(task.cancel, tbl25.loopThread)
		tbl25.loopThread = v
	end

	loopThread = tbl25.charConn

	if loopThread then
		v2 = 11152311

		local function fn238(...)
			tbl25.charConn:Disconnect()
		end

		v2 = 124387872
		pcall(fn238)
		loopThread = tbl25
		loopThread.charConn = v5
	end

	loopThread = tbl25.wowAutoEnabled

	if loopThread then
		loopThread = _G._wowToggleRef

		if loopThread then
			local _key1
			tbl25.wowAutoEnabled = false
			v2 = 129789479

			local function fn239(...)
				_G._wowToggleRef:SetValue(false)
			end

			v2 = bit32.bxor(129789479, bit32.bxor(_key1, 1785013207))
			pcall(fn239)
		end
	end

	local character = localPlayer.Character
	loopThread = v17
	loopThread(character, false)
	loopThread = tbl25.origCF

	if loopThread then
		if character then
			character:PivotTo(tbl25.origCF)
		end
	end

	loopThread = tbl25
	loopThread.origCF = v5
	tbl25.curCF = v5
	tbl25.curEventName = v5
	tbl25.curIsGlacial = false
end

local function fn172(...)
	local _key0, v3, v4, v5, v7
	local active = tbl25.active

	if active then
		active = fn171
		active()
	end

	active = tbl25.selectedEvents
	active = #active

	if active == 0 then
		v7 = tbl25.priorityEvent

		if not v7 then
			return false
		end
	end

	tbl25.active = true
	local n = tbl25
	tbl25.origCF = v3
	tbl25.curCF = v4
	n.curEventName = v5
	tbl25.curIsGlacial = false
	active = tbl25
	n = 126815553

	local function fn240(...)
		local ok, ok2, v3
		while true do
			ok = tbl25.active

			if not ok then
				break
			end

			ok = flag2

			if ok then
				task.wait(2)
			else
				ok = _G._treasureHuntBusy

				if ok then
					task.wait(1)
				else
					ok = tbl3.yields
					ok = ok("event")

					if ok then
						task.wait(1)
					else
						local _key0, result
						ok2 = 419757091
						ok = _key0
						ok = bit32.bor(ok + 2904062170, 0)
						ok = bit32.bxor(419757091, ok)

						local function fn280(...)
							local v10, priorityEvent2, v6, length, v8, v9
							local priorityEvent = dataModel11
							local v = priorityEvent()
							local tbl = {}
							priorityEvent = tbl25.priorityEvent

							if priorityEvent then
								priorityEvent = #tbl
								priorityEvent2 = tbl25.priorityEvent
								tbl[priorityEvent + 1] = priorityEvent2
							end

							local selectedEvents = tbl25.selectedEvents

							for priorityEvent, priorityEvent2 in ipairs(selectedEvents) do
								length = #tbl
								tbl[length + 1] = priorityEvent2
							end

							selectedEvents = tbl

							for length, selectedEvents in ipairs(tbl) do
								priorityEvent = v[selectedEvents]

								if priorityEvent then
									priorityEvent, priorityEvent2 = fn170(selectedEvents)
									v6 = priorityEvent
									v10 = priorityEvent2

									if priorityEvent then
										break
									end
								end
							end

							length = localPlayer.Character
							priorityEvent = flag3
							priorityEvent = priorityEvent(length)

							if v6 then
								if priorityEvent then
									local v2
									priorityEvent2 = tbl25.curEventName

									if priorityEvent2 ~= v2 then
										priorityEvent2 = v17
										priorityEvent2(length, false)
										priorityEvent2 = tbl25
										v8 = tbl25
										priorityEvent2.curCF = v9
										v8.curEventName = v2
										tbl25.curIsGlacial = v10
									end

									priorityEvent2 = tbl25.origCF

									if not priorityEvent2 then
										priorityEvent2 = tbl25
										v8 = priorityEvent.CFrame
										priorityEvent2.origCF = v8
									end

									priorityEvent2 = priorityEvent.Position
									selectedEvents = v6.Position
									priorityEvent2 = (priorityEvent2 - selectedEvents).Magnitude

									if not (40 >= priorityEvent2) then
										local _key1
										priorityEvent2 = v85
										priorityEvent2 = priorityEvent2(v6)
										tbl25.curCF = priorityEvent2
										priorityEvent.CFrame = priorityEvent2
										priorityEvent2 = v17
										priorityEvent2(length, true)
										selectedEvents = 44609277

										v8 = function(...)
											if length then
												if length.Parent then
													v17(length, false)

													return
												end
											end
										end

										selectedEvents = bit32.bxor(44609277, bit32.bxor(_key1, 4267191729))
										task.delay(3, v8)

										return
									end
								end
							else
								priorityEvent2 = tbl25.curCF

								if priorityEvent2 then
									if priorityEvent then
										priorityEvent = v17
										priorityEvent(length, false)
										priorityEvent = tbl25.origCF

										if priorityEvent then
											v6 = tbl25.origCF
											length:PivotTo(v6)
											tbl25.origCF = v9
										end

										priorityEvent = tbl25
										v6 = tbl25
										v8 = tbl25
										priorityEvent.curCF = v9
										v6.curEventName = v9
										v8.curIsGlacial = false

										return
									end
								end
							end
						end

						ok2 = ok
						ok, result = pcall(fn280)

						if not ok then
							result = tostring(result)
							result = "[Auto Event Teleport] " .. result
							warn(result)
						end

						task.wait(1)
					end
				end
			end
		end

		ok = localPlayer
		local character = ok.Character
		ok = v17
		ok(character, false)
		ok = tbl25
		ok = ok.origCF

		if ok then
			if character then
				character:PivotTo(tbl25.origCF)
			end
		end

		ok2 = tbl25
		tbl25.origCF = v3
		tbl25.curCF = v3
		ok2.curEventName = v3
		tbl25.curIsGlacial = false
	end

	n = bit32.bxor(126815553, bit32.bor(_key0 + 808192154, 0))
	local thread = task.spawn(fn240)
	active.loopThread = thread
	active = tbl25.charConn

	if active then
		v7 = 54328363

		local function fn241(...)
			tbl25.charConn:Disconnect()
		end

		v7 = 521634612
		pcall(fn241)
	end

	local v = tbl25
	local characterAdded = localPlayer.CharacterAdded
	local n2 = 399533748

	local function fn242(arg)
		if not tbl25.active then
			return
		end

		task.spawn(function(...)
			local humanoidRootPart = arg:WaitForChild("HumanoidRootPart", 5)
			task.wait(0.3)

			if not humanoidRootPart then
				return
			end

			if tbl25.curCF then
				if tbl25.curIsGlacial then
					humanoidRootPart.CFrame = tbl25.curCF

					return
				end

				arg:PivotTo(tbl25.curCF)
				dataModel15(arg, humanoidRootPart)

				return
			elseif tbl25.origCF then
				arg:PivotTo(tbl25.origCF)
				dataModel15(arg, humanoidRootPart)

				return
			end
		end)
	end

	n2 = 33402239
	active = characterAdded:Connect(fn242)
	v.charConn = active
	active = _G._wowToggleRef

	if active then
		active = _G._wowToggleRef:GetValue()

		if not active then
			tbl25.wowAutoEnabled = true
			v7 = 365741024

			local function fn243(...)
				_G._wowToggleRef:SetValue(true)
			end

			v7 = 74927281
			pcall(fn243)

			return true
		end
	end

	return true
end

tbl25.start = fn172
tbl25.stop = fn171
dataModel2 = tbl3.register

dataModel3 = function(...)
	local active = tbl25.active

	if not active then
		return false
	end

	active = dataModel11
	local v = active()
	active = tbl25.priorityEvent

	if active then
		active = tbl25.priorityEvent
		active = v[active]

		if active then
			return true
		end
	end

	for active, item in ipairs(tbl25.selectedEvents) do
		if v[item] then
			return true
		end
	end

	return false
end

dataModel2("event", dataModel3)
dataModel2 = v84
local v86 = addTab:AddSection("Event Teleport", false)
dataModel3 = nil
dataModel5 = nil
dataModel4 = nil
fn146 = false

local function fn173(arg)
	if not dataModel5 then
		return
	end

	fn146 = true

	pcall(function(...)
		dataModel5:SetValue(arg)
	end)

	fn146 = false
end

local function fn174(...)
	fn171()
	task.wait(0.1)
	fn172()
end

local function fn175(arg)
	local tbl, selectedEvents, fn244, v8
	local refresh = fn178
	local v = refresh()
	refresh = dataModel3

	if refresh then
		refresh = dataModel3.Refresh

		if refresh then
			tbl = {}
			selectedEvents = tbl25.selectedEvents
			fn244 = selectedEvents

			for refresh, fn244 in ipairs(selectedEvents) do
				for v2, selectedEvents in ipairs(v) do
					if selectedEvents == fn244 then
						break
					end
				end
			end

			fn244 = dataModel3
			refresh = #tbl
			v8 = refresh == 0
			fn244:Refresh(v, v8)
			refresh = #tbl

			if not (0 >= refresh) then
				fn244 = function(...)
					dataModel3:SetValue(tbl)
				end

				pcall(fn244)
			end
		end
	end

	refresh = dataModel4

	if refresh then
		refresh = dataModel4.Refresh

		if refresh then
			fn244 = nil
			refresh = tbl25.priorityEvent

			if refresh then
				local v2
				v2, selectedEvents, v8 = ipairs(v)
				local v4 = v2
				tbl = selectedEvents
				local v6 = v8

				for v4, tbl in v4, tbl, v6 do
					refresh = tbl25.priorityEvent

					if tbl == refresh then
						break
					end
				end
			end

			selectedEvents = dataModel4
			v8 = fn244 == nil
			selectedEvents:Refresh(v, v8)

			if fn244 then
				local function fn245(...)
					dataModel4:SetValue(fn244)
				end

				pcall(fn245)
			end

			if arg then
				return
			end

			fn244 = #v
			fn244 = fn244 .. " event."
			refresh = "Ditemukan " .. fn244
			fn244 = dataModel14
			fn244("Event Scan", refresh)

			return
		end
	end

	if arg then
		return
	end
end

v82 = v86
addDropdown = v86.AddDropdown
dataModel2 = addDropdown
local tbl27 = { Title = "Select Event" }
str = fn178()
tbl27.Options = str
tbl27.Default = nil
tbl27.Multi = true

str = function(selectedEvents)
	local v = tbl25

	if type(selectedEvents) ~= "table" then
		if selectedEvents then
			local tbl = { selectedEvents }
			selectedEvents = tbl
		else
			selectedEvents = {}
		end
	elseif not selectedEvents then
		selectedEvents = {}
	end

	v.selectedEvents = selectedEvents

	if dataModel5 then
		selectedEvents = dataModel5
		local value = selectedEvents:GetValue()

		if value then
			if 0 < #tbl25.selectedEvents then
				fn174()

				return
			end
		end
	end
end

tbl27.Callback = str
addDropdown = dataModel2(v82, tbl27)
dataModel3 = addDropdown
local v87 = v86
local addDropdown2 = v86.AddDropdown
dataModel2 = addDropdown2
local tbl28 = { Title = "Priority Event" }
str = fn178()
tbl28.Options = str
tbl28.Default = nil
tbl28.Multi = false

str = function(priorityEvent)
	local v = tbl25

	if priorityEvent then
		if priorityEvent == "" then
			priorityEvent = nil
		end
	else
		priorityEvent = nil
	end

	v.priorityEvent = priorityEvent

	if dataModel5 then
		local value = dataModel5:GetValue()

		if value then
			fn174()

			return
		end
	end
end

tbl28.Callback = str
addDropdown2 = dataModel2(v87, tbl28)
dataModel4 = addDropdown2
dataModel2 = { Title = "Refresh Event List" }

local function fn176(...)
	fn175(false)
end

str = v86
thread = v86.AddButton
dataModel2.Callback = fn176
thread(str, dataModel2)
local addDropdown3 = v86
local addToggle2 = v86.AddToggle
dataModel2 = addToggle2
local tbl29 = { Title = "Auto Event Teleport", Default = false }

str = function(arg)
	if fn146 then
		return
	elseif arg then
		if #tbl25.selectedEvents == 0 then
			dataModel14("Auto Teleport", "Pilih event terlebih dahulu!")
			fn173(false)

			return
		end

		local v = fn172()

		if v then
			dataModel14("Auto Teleport", "Monitoring " .. #tbl25.selectedEvents .. " event...")

			return
		end

		dataModel14("Auto Teleport", "Gagal start. Pilih event lagi.")
		fn173(false)

		return
	end

	fn171()
	dataModel14("Auto Teleport", "Auto teleport dimatikan.")
end

tbl29.Callback = str
addToggle2 = addToggle2(addDropdown3, tbl29)
dataModel5 = addToggle2

if fn177 then
	dataModel2 = function(...)
		if tbl25.active then
			return
		end

		fn175(true)
	end

	addToggle2 = fn177
	tbl28 = fn177.OnChange
	tbl29 = dataModel17(dataModel2)
	tbl28(addToggle2, "Events", tbl29)
end

thread = task.spawn

str = function(...)
	task.wait(3)
	fn175(true)

	while true do
		local v = task.wait(120)

		if not v then
			break
		end

		if not tbl25.active then
			fn175(true)
		end
	end
end

thread = task.spawn(str)
tbl25.refreshThread = thread
dataModel6 = {}
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-9112.3349609375, -91.7699966430664, -1639.6290283203125)
dataModel4 = Vector3.new(-9116.345703125, -91.7699966430664, -1648.7889404296875)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-9112.3349609375, -91.7699966430664, -1639.6290283203125), Vector3.new(-9116.345703125, -91.7699966430664, -1648.7889404296875))
dataModel6["Mutation Vents"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-9132.1982421875, -269.5400085449219, 813.3909912109375)
dataModel4 = Vector3.new(-9126.931640625, -269.5400085449219, 804.8900146484375)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-9132.1982421875, -269.5400085449219, 813.3909912109375), Vector3.new(-9126.931640625, -269.5400085449219, 804.8900146484375))
dataModel6["Lucky Abyss"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-9687.6123046875, -74.27899932861328, -1779.6429443359375)
dataModel4 = Vector3.new(-9685.837890625, -74.27899932861328, -1789.4840087890625)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-9687.6123046875, -74.27899932861328, -1779.6429443359375), Vector3.new(-9685.837890625, -74.27899932861328, -1789.4840087890625))
dataModel6["Rushing Current"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-9867.5341796875, -84.1050033569336, -1188.156005859375)
dataModel4 = Vector3.new(-9871.0068359375, -84.1050033569336, -1197.5340576171875)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-9867.5341796875, -84.1050033569336, -1188.156005859375), Vector3.new(-9871.0068359375, -84.1050033569336, -1197.5340576171875))
dataModel6["Titan Pressure"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-9729.0810546875, -269.5400085449219, 810.5059814453125)
dataModel4 = Vector3.new(-9725.212890625, -269.5400085449219, 819.72802734375)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-9729.0810546875, -269.5400085449219, 810.5059814453125), Vector3.new(-9725.212890625, -269.5400085449219, 819.72802734375))
dataModel6["Shiny Abyss"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-8569.072265625, -69.10399627685547, -424.6549987792969)
dataModel4 = Vector3.new(-8560.5751953125, -69.10399627685547, -429.927001953125)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-8569.072265625, -69.10399627685547, -424.6549987792969), Vector3.new(-8560.5751953125, -69.10399627685547, -429.927001953125))
dataModel6["Lucky Volcano"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-10021.3759765625, -72.10099792480469, 178.30499267578125)
dataModel4 = Vector3.new(-10017.6884765625, -72.10099792480469, 169.00900268554688)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-10021.3759765625, -72.10099792480469, 178.30499267578125), Vector3.new(-10017.6884765625, -72.10099792480469, 169.00900268554688))
dataModel6["Silent Reach"] = dataModel2
dataModel4 = { on = false, run = 0, at = nil }
local n17 = bit32.bxor(n15, 3569174244)

dataModel5 = function(...)
	local v = fn136()
	local replion = v.Client:GetReplion("MarianaTrench")
	local v2 = replion

	if replion then
		local v3 = replion:Get("State")

		if v3 == "Open" then
			local v4 = v2:Get("ActiveAreaChunkName")

			if v4 then
				local v5 = dataModel6[v4]

				if v5 then
					return v5
				end
			end
		end
	end

	return replion
end

dataModel2 = tbl3.register

dataModel3 = function(...)
	local on = dataModel4.on

	if on then
		on = tbl4.holds("trench")

		if not on then
			local v
			local v2 = dataModel5()

			return v2 ~= v
		end
	end

	return on
end

dataModel2("trench", dataModel3)
dataModel2 = tbl28
tbl28 = addTab:AddSection("Teleport Active Trench", false)

thread = {
	Title = "Enable Auto Teleport Active Trench",
	Default = false,
	NoSave = true,
}

fn177 = function(on)
	local v2
	local v = dataModel4
	v.run = v.run + 1
	dataModel4.on = on

	if on then
		v2 = "Aktif! Memantau Mariana Trench..."
	else
		v2 = "Dimatikan."
	end

	dataModel14("Trench Teleport", v2)
	local run = dataModel4.run

	while dataModel4.run == run do
		local v2 = flag3()

		if v2 then
			if not _G.OrbThrowing then
				local v3 = tbl4.holds("christmas")

				if not v3 then
					local v4 = tbl3.yields("trench")

					if not v4 then
						local v5 = dataModel5()

						if v5 then
							if dataModel4.at == v5 then
								if (v2.Position - v5.Position).Magnitude > 40 then
									dataModel4.at = v5
									tbl4.leave("trench")
									n20(v5)
								end

								task.wait(1)
							end
						else
							dataModel4.at = nil
							tbl4.done("trench")
						end
					end
				end
			end
		end

		task.wait(1)
	end
end

dataModel3 = tbl28
dataModel2 = tbl28.AddToggle
thread.Callback = fn177
dataModel2(dataModel3, thread)
thread = {}
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-864.1959838867188, 56.55699920654297, 5305.73291015625)
dataModel4 = Vector3.new(-874.166015625, 56.55699920654297, 5306.5029296875)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-864.1959838867188, 56.55699920654297, 5305.73291015625), Vector3.new(-874.166015625, 56.55699920654297, 5306.5029296875))
thread["Storm Elemental Event"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-820.989013671875, 59.86600112915039, 5286.72607421875)
dataModel4 = Vector3.new(-812.5659790039063, 59.86600112915039, 5292.1162109375)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-820.989013671875, 59.86600112915039, 5286.72607421875), Vector3.new(-812.5659790039063, 59.86600112915039, 5292.1162109375))
thread["Volcano Elemental Event"] = dataModel2
dataModel5 = CFrame.lookAt
dataModel3 = Vector3.new(-1051.93896484375, 124.59300231933594, 5532.0322265625)
dataModel4 = Vector3.new(-1048.0860595703125, 124.59300231933594, 5522.80419921875)
dataModel2 = CFrame.lookAt
dataModel2 = CFrame.lookAt(Vector3.new(-1051.93896484375, 124.59300231933594, 5532.0322265625), Vector3.new(-1048.0860595703125, 124.59300231933594, 5522.80419921875))
thread["Blizzard Elemental Event"] = dataModel2
dataModel6 = {}
dataModel5 = "Blizzard Elemental Event"
dataModel6[1] = "Storm Elemental Event"
dataModel6[2] = "Volcano Elemental Event"
dataModel6[3] = "Blizzard Elemental Event"
dataModel4 = { on = false, run = 0 }
dataModel3 = {}
dataModel4.selected = dataModel3
dataModel4.at = nil
dataModel2 = tbl28
tbl28 = addTab:AddSection("Teleport Elemental Zone", false)

dataModel5 = function(...)
	local v4
	local v = fn136()
	local client = v.Client
	local replion = client:GetReplion("Events")

	if replion then
		v4 = replion:Get("Events")

		if not v4 then
			v4 = {}
		end
	else
		v4 = {}
	end

	client = #v4
	local n = 1
	local n2 = -1

	for i = client, n, n2 do
		n = dataModel4.selected
		n2 = v4[i]
		client = table.find(n, n2)

		if client then
			return v4[i]
		end
	end
end

dataModel2 = tbl3.register

dataModel3 = function(...)
	local on = dataModel4.on

	if on then
		on = tbl4.holds("elemental")

		if not on then
			local v
			local v2 = dataModel5()

			return v2 ~= v
		end
	end

	return on
end

dataModel2("elemental", dataModel3)

str = {
	Title = "Pilih Elemental Event",
	Options = dataModel6,
	Default = dataModel6,
	Multi = true,
}

fn177 = function(selected)
	local v = dataModel4

	if not selected then
		selected = {}
	end

	v.selected = selected

	if dataModel4.on then
		if #dataModel4.selected == 0 then
			dataModel4.toggle:SetValue(false)

			return
		end
	end
end

dataModel3 = tbl28
dataModel2 = tbl28.AddDropdown
str.Callback = fn177
dataModel2(dataModel3, str)
addDropdown3 = tbl28
addToggle2 = tbl28.AddToggle
dataModel2 = addToggle2
tbl29 = { Title = "Enable Auto Teleport Elemental Zone", Default = false }

str = function(toggle)
	local v3
	local v = dataModel4
	v.run = v.run + 1
	local v2 = dataModel4

	if toggle then
		v3 = #dataModel4.selected > 0
	else
		v3 = toggle
	end

	v2.on = v3

	if not dataModel4.on then
		dataModel4.at = nil
		tbl4.done("elemental")
		dataModel14("Elemental Teleport", "Pilih minimal 1 Elemental Event dulu!")
		toggle = dataModel4.toggle
		toggle:SetValue(false)

		return
	end

	dataModel14("Elemental Teleport", "Aktif! Memantau " .. #dataModel4.selected .. " Elemental Event...")
	local run = dataModel4.run

	while dataModel4.run == run do
		local v3 = flag3()

		if v3 then
			if not _G.OrbThrowing then
				local v4 = tbl3.yields("elemental")

				if not v4 then
					local v5 = dataModel5()

					if v5 then
						if dataModel4.at == v5 then
							if (v3.Position - thread[v5].Position).Magnitude > 40 then
								dataModel4.at = v5
								tbl4.leave("elemental")
								n20(thread[v5])
							end

							task.wait(1)
						end
					else
						dataModel4.at = nil
						tbl4.done("elemental")
					end
				end
			end
		end

		task.wait(1)
	end
end

tbl29.Callback = str
addToggle2 = addToggle2(addDropdown3, tbl29)
dataModel4.toggle = addToggle2
dataModel4 = {}
dataModel3 = table.clone
dataModel5 = tbl3.order
dataModel3 = table.clone(dataModel5)
dataModel4.default = dataModel3
dataModel3 = {}
dataModel4.options = dataModel3
dataModel3 = {}
dataModel4.keys = dataModel3
dataModel3 = {}
dataModel4.drops = dataModel3
dataModel2 = _key1
local n18 = bit32.bxor(n17, dataModel2)
dataModel3 = {}
dataModel4.saved = dataModel3
dataModel4.loads = 0
dataModel4.syncing = false
dataModel2 = ipairs
dataModel3 = dataModel4.default
fn177 = ipairs
dataModel9 = dataModel3

for fn177, dataModel9 in ipairs(dataModel3) do
	dataModel2 = tbl3.labels
	dataModel2 = dataModel2[dataModel9]
	dataModel3 = dataModel4.options
	dataModel5 = dataModel4.keys
	dataModel3[fn177] = dataModel2
	dataModel5[dataModel2] = dataModel9
end

dataModel2 = tbl28
tbl28 = addTab:AddSection("Priority Settings", false)

dataModel5 = {
	Title = "How It Works",
	Content = "Priority order for the teleport/event features. When several are active at the same time, the <b>highest one</b> runs. The others <b>stay where they are</b> (no teleport, no going home) and continue on their own once the one above them is done.\nPick a feature in any slot to change the order: the picked feature swaps places with the old one.\n<i>Example: you're at Megalodon Hunt (Event Teleport), then the Elemental Event starts \226\134\146 moves to Elemental. Once Elemental is over \226\134\146 goes back to Megalodon Hunt.</i>",
}

tbl28:AddParagraph(dataModel5)
addDropdown3 = tbl28
addToggle2 = tbl28.AddParagraph
dataModel2 = addToggle2
tbl29 = { Title = "Status", Content = "Click Refresh Status to see what is running." }
addToggle2 = addToggle2(addDropdown3, tbl29)
dataModel5 = { Title = "Refresh Status" }

thread = function(...)
	local v10, v6, v7
	local tbl = {}
	local order = tbl3
	order = order.order
	local enabled, v, v2 = ipairs(order)
	order = v6

	for enabled, v in enabled, v, v2 do
		local str
		v7 = tbl3.live
		v7 = v7(v)
		local str2 = "\226\128\148"

		if v7 then
			v7 = tbl3.enabled

			if v7 then
				if order then
					str2 = "waiting"
				else
					str2 = "<b>running</b>"
					order = v
				end

				str = ("%d. %s: %s"):format(enabled, tbl3.labels[v], str2)
				tbl[enabled] = str
			else
				str2 = "active"
			end

			order = v
		end

		str = ("%d. %s: %s"):format(enabled, tbl3.labels[v], str2)
		tbl[enabled] = str
	end

	v = addToggle2
	enabled = tbl3.enabled
	order = v
	v7 = v.SetContent

	if enabled then
		v10 = ""
	else
		v10 = "Priority is off: every feature runs on its own.\n"
	end

	enabled = table.concat(tbl, "\n")
	enabled = v10 .. enabled
	v7(order, enabled)
end

dataModel3 = tbl28
dataModel2 = tbl28.AddButton
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Enable Teleport Priority", Default = true }

thread = function(enabled)
	tbl3.enabled = enabled
end

dataModel3 = tbl28
dataModel2 = tbl28.AddToggle
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel2 = ipairs
dataModel3 = dataModel4.options

for fn178 in ipairs(dataModel3) do
	dataModel5 = dataModel4.drops
	tbl29 = tbl28
	addDropdown3 = tbl28.AddDropdown
	dataModel2 = addDropdown3
	v145 = {}
	thread = "Priority %d"
	dataModel3 = v15
	dataModel11 = fn178
	v15 = ("Priority %d"):format(fn178)
	v145.Title = v15
	dataModel6 = dataModel4.options
	v145.Options = dataModel6
	dataModel6 = dataModel4.options
	dataModel6 = dataModel6[fn178]
	v145.Default = dataModel6

	dataModel6 = function(loads)
		local _key1, n2
		local syncing = dataModel4.syncing

		if syncing then
			return
		end

		syncing = dataModel4.keys
		local v = syncing[loads]
		local order = tbl3.order
		syncing = dataModel4.loads
		local default = dataModel4.default
		default = #default

		if syncing >= default then
			if not v then
				return
			end

			syncing = fn178
			syncing = order[syncing]

			if syncing == v then
				return
			end

			default = order
			syncing = table.find(order, v)
			default = fn178
			loads = fn178
			loads = order[loads]
			order[syncing] = loads
			order[default] = v
		else
			syncing = dataModel4.saved
			default = fn178
			syncing[default] = v
			syncing = dataModel4
			loads = syncing.loads
			syncing.loads = loads + 1
			syncing = dataModel4.loads
			default = dataModel4.default
			default = #default

			if not (syncing >= default) then
				return
			end

			local tbl = {}
			syncing = dataModel4
			syncing = syncing.default
			default = #syncing
			syncing = 1
			loads = 1

			for syncing = syncing, default, loads do
				default = dataModel4.saved
				local v2 = default[syncing]

				if v2 then
					syncing = table.find
					local v3 = table.find(tbl, v2)

					if not v3 then
						syncing = #tbl
						local n = syncing + 1
						syncing = n
						tbl[n] = v2
					end
				end
			end

			default = dataModel4.default

			for loads, n2 in ipairs(default) do
				local v5 = table.find(tbl, n2)

				if not v5 then
					default = table.insert
					local n3 = table.find(tbl, dataModel4.default[loads - 1])

					if not n3 then
						n3 = 0
					end

					table.insert(tbl, n3 + 1, n2)
				end
			end

			tbl3.order = tbl
		end

		default = 212157173

		loads = function(...)
			local v = dataModel4
			v.syncing = true

			for v, item in ipairs(dataModel4.drops) do
				local v2 = tbl3.labels[tbl3.order[v]]
				local value = item:GetValue()

				if value ~= v2 then
					item:SetValue(v2)
				end
			end

			dataModel4.syncing = false
		end

		n2 = _key1
		n2 = bit32.bxor(212157173, n2 - 1045387518)
		default = n2
		task.defer(loads)
	end

	v145.Callback = dataModel6
	addDropdown3 = dataModel2(tbl29, v145)
	dataModel5[fn178] = addDropdown3
end

dataModel2 = addToggle2
addToggle2 = addTab:AddSection("Plaza Teleport", false)
dataModel4 = { Title = "Teleport ke Trade Plaza" }

dataModel6 = function(...)
	dataModel13.RE_TradePlazaTeleport:FireServer(79378095465365)
end

dataModel3 = addToggle2
dataModel2 = addToggle2.AddButton
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Teleport ke Trade Plaza (Alt)" }

dataModel6 = function(...)
	dataModel13.RE_TradePlazaTeleport:FireServer(82602826017494)
end

dataModel3 = addToggle2
dataModel2 = addToggle2.AddButton
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel2 = addToggle2
addToggle2 = addTab:AddSection("Teleport to NPC", false)
dataModel4 = nil
dataModel5 = fn107
tbl29 = addToggle2
addDropdown3 = addToggle2.AddDropdown
dataModel2 = addDropdown3
v145 = { Title = "Pilih NPC" }
dataModel6 = {}
v145.Options = dataModel6
v145.Default = ""

dataModel6 = function(arg)
	dataModel4 = arg
end

v145.Callback = dataModel6
addDropdown3 = addDropdown3(tbl29, v145)
dataModel6 = { Title = "Teleport to NPC" }

str = function(...)
	local v1
	v1, v1 = dataModel5()
	local v = v1[dataModel4]

	if not v then
		dataModel14("NPC TP", "Klik Refresh List lalu pilih NPC dulu!")

		return
	end

	local pivot = v:GetPivot()
	n20(pivot * CFrame.new(0, 0, 3))
end

dataModel3 = addToggle2
dataModel2 = addToggle2.AddButton
dataModel6.Callback = str
dataModel2(dataModel3, dataModel6)
dataModel6 = { Title = "Refresh List" }

str = function(...)
	local v = dataModel5()
	addDropdown3:SetOptions(v)
	dataModel14("NPC TP", ("Ditemukan %d NPC"):format(#v))
end

dataModel3 = addToggle2
dataModel2 = addToggle2.AddButton
dataModel6.Callback = str
dataModel2(dataModel3, dataModel6)
thread = nil

str = function(...)
	if not thread then
		pcall(function(...)
			local v = fn134(ReplicatedStorage.Shared.ItemUtility)
			thread = v
		end)
	end

	return thread
end

dataModel2 = setmetatable
dataModel3 = {}
dataModel4 = {}

dataModel6 = function(arg, arg2)
	local v = str()

	if v then
		return v[arg2]
	end

	return v
end

dataModel4.__index = dataModel6
setmetatable(dataModel3, dataModel4)
tbl29 = ReplicatedStorage2
addDropdown3 = ReplicatedStorage2.AddTab
dataModel2 = addDropdown3
v145 = { Name = "Shop", Icon = "cart" }
addDropdown3 = addDropdown3(tbl29, v145)
dataModel2 = tbl29
tbl29 = addDropdown3:AddSection("Auto Sell")

dataModel7 = {
	enabled = false,
	mode = "Timer",
	interval = 5,
	target = 235,
	lastSell = 0,
	timerTask = nil,
	countTask = nil,
	countConn = nil,
}

dataModel8 = function(...)
	return dataModel13.RF_SellAllItems
end

fn177 = fn108

dataModel9 = function(...)
	local v1
	local isMatch = localPlayer
	local playerGui = isMatch:FindFirstChild("PlayerGui")

	if not playerGui then
		return v1
	end

	local inventory = playerGui:FindFirstChild("Inventory")

	if not inventory then
		return v1
	end

	local main2 = inventory:FindFirstChild("Main")

	if main2 then
		main2 = inventory.Main:FindFirstChild("Top")

		if main2 then
			main2 = inventory.Main
			v1 = main2.Top
			main2 = v1:FindFirstChild("Options")

			if main2 then
				main2 = inventory.Main
				main2 = main2.Top
				main2 = main2.Options:FindFirstChild("Fish")

				if main2 then
					main2 = inventory.Main
					main2 = main2.Top
					main2 = main2.Options
					main2 = main2.Fish:FindFirstChild("Label")

					if main2 then
						main2 = inventory.Main
						main2 = main2.Top
						main2 = main2.Options
						main2 = main2.Fish
						main2 = main2.Label:FindFirstChild("BagSize")

						if main2 then
							isMatch = main2:IsA("TextLabel")

							if isMatch then
								return main2
							end
						end
					end
				end
			end
		end
	end

	return inventory:FindFirstChild("BagSize", true)
end

v15 = function(...)
	local v = dataModel8()

	if not v then
		return
	end

	local now = tick()

	if not (now - dataModel7.lastSell >= 0.5) then
		return
	end

	pcall(function(...)
		v:InvokeServer()
	end)

	local v2 = dataModel7
	local now2 = tick()
	v2.lastSell = now2
end

dataModel2 = _key0
local n19 = dataModel2 - 2054019345
dataModel10 = n19

dataModel11 = function(...)
	local v1, v3
	if dataModel7.timerTask then
		task.cancel(dataModel7.timerTask)
		dataModel7.timerTask = v1
	end

	if dataModel7.countTask then
		local v
		task.cancel(dataModel7.countTask)
		dataModel7.countTask = v
	end

	if not dataModel7.countConn then
		return
	end

	v1 = dataModel7.countConn
	v1:Disconnect()
	dataModel7.countConn = v3
end

dataModel2 = bit32.bxor(dataModel, 385748645)
dataModel2 = bit32.bxor(n19, dataModel2)
dataModel10 = dataModel2

fn178 = function(...)
	dataModel11()

	if dataModel7.mode ~= "Timer" then
		;(function(arg)
			local v3
			local v = dataModel9()

			if not v then
				local v2 = dataModel7

				v3 = function(...)
					while dataModel7.enabled do
						task.wait(1)
						local v = dataModel9()

						if v then
							break
						end
					end
				end

				local thread = task.spawn(v3)
				v2.countTask = thread

				return 229899867
			end

			local v4 = fn177(v.Text:match("(.+)%/"))

			if not (dataModel7.target > v4) then
				v15()
			end

			local v5 = dataModel7
			local propSignal = v:GetPropertyChangedSignal("Text")
			v3 = 323240800

			local function fn281(...)
				if not dataModel7.enabled then
					return
				end

				local v2 = fn177(v.Text:match("(.+)%/"))

				if dataModel7.target > v2 then
					return
				end

				v15()
			end

			v3 = bit32.bxor(323240800, bit32.bxor(arg, 304750637))
			local v6 = propSignal:Connect(fn281)
			v5.countConn = v6

			return 229899867
		end)(314419699)

		return
	end

	local v = dataModel7

	local thread = task.spawn(function(...)
		while dataModel7.enabled do
			task.wait(dataModel7.interval)

			if dataModel7.enabled then
				v15()
			end
		end
	end)

	v.timerTask = thread
end

dataModel4 = { Title = "Sell All Now", Callback = v15 }
tbl29:AddButton(dataModel4)
v17 = { Title = "Auto Sell Mode" }
dataModel4 = {}
dataModel6 = "By Count"
dataModel4[1] = "Timer"
dataModel4[2] = "By Count"
dataModel3 = tbl29
dataModel2 = tbl29.AddDropdown
v17.Options = dataModel4
v17.Default = "Timer"

dataModel5 = function(mode)
	dataModel7.mode = mode

	if not dataModel7.enabled then
		return
	end

	fn178()
end

v17.Callback = dataModel5
dataModel2(dataModel3, v17)
dataModel4 = { Title = "Value (Seconds / Fish Count)", Default = "5" }
dataModel6 = bit32.bxor(dataModel, 458658276)

v17 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (1 > n) then
			dataModel7.interval = n
			dataModel7.target = n

			if dataModel7.enabled then
				if dataModel7.mode == "Timer" then
					return
				end

				fn178()

				return
			end
		end
	end
end

dataModel12 = _key0
dataModel12 = bit32.bxor(dataModel6, dataModel12 - 1972603650)
dataModel6 = dataModel12
dataModel3 = tbl29
dataModel2 = tbl29.AddInput
dataModel4.Callback = v17
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Enable Auto Sell", Default = false }

v17 = function(enabled)
	dataModel7.enabled = enabled

	if not enabled then
		enabled = dataModel11
		enabled()

		return
	end

	enabled = dataModel8
	enabled = enabled()

	if not enabled then
		dataModel7.enabled = false

		return
	end

	enabled = fn178
	enabled()
end

dataModel3 = tbl29
dataModel2 = tbl29.AddToggle
dataModel4.Callback = v17
dataModel2(dataModel3, dataModel4)
dataModel4 = { enabled = false }
dataModel3 = {}
dataModel4.selected = dataModel3
dataModel4.task = nil
dataModel3 = {}
dataModel4.cooldownNotified = dataModel3
dataModel5 = fn109
dataModel2 = tbl29
tbl29 = addDropdown3:AddSection("Buy Weather", false)
dataModel6 = { Title = "Weather", Multi = true }
dataModel8 = _key1
dataModel8 = bit32.bxor(dataModel8, 784296303)
dataModel3 = tbl29
dataModel2 = tbl29.AddDropdown
dataModel5 = dataModel5(dataModel8)
dataModel6.Options = dataModel5
dataModel7 = {}
dataModel6.Default = dataModel7

dataModel7 = function(selected)
	local v = dataModel4

	if type(selected) ~= "table" then
		selected = {}
	elseif not selected then
		selected = {}
	end

	v.selected = selected
end

dataModel6.Callback = dataModel7
dataModel2(dataModel3, dataModel6)
dataModel5 = { Title = "Enable Auto Buy Weather", Default = false }

dataModel7 = function(enabled)
	dataModel4.enabled = enabled
	local taskVal = dataModel4.task

	if taskVal then
		local taskVal2 = dataModel4.task
		pcall(task.cancel, taskVal2)
		dataModel4.task = nil

		if enabled then
			local _key0
			taskVal = dataModel4.selected
			taskVal = #taskVal

			if taskVal == 0 then
				dataModel4.enabled = false
				taskVal2 = v12
				taskVal2:MakeNotify({ Title = "Auto Buy Weather", Description = "Pilih cuaca dulu.", Delay = 3 })

				return
			end

			taskVal = dataModel4
			taskVal2 = 165612794

			local function fn247(...)
				local ReplicatedStorage = game.ReplicatedStorage
				ReplicatedStorage = ReplicatedStorage.Packages
				ReplicatedStorage = ReplicatedStorage.Replion
				ReplicatedStorage = require(ReplicatedStorage)
				local ok = ReplicatedStorage.Client
				local v = ok:WaitReplion("Events")
				ok = ReplicatedStorage.Client
				local v5 = ok:WaitReplion("Data")
				local rF_PurchaseWeatherEvent = dataModel13.RF_PurchaseWeatherEvent
				local fn282 = v12
				fn282:MakeNotify({ Title = "Auto Buy Weather", Description = "Active!", Delay = 2 })

				while true do
					local _key0
					ok = dataModel4.enabled

					if not ok then
						break
					end

					local ok2 = 115439720

					fn282 = function(...)
						local v2 = v:Get("WeatherMachine")

						if v2 then
							return v2
						end

						return {}
					end

					ok = _key0
					ok = bit32.bxor(ok, 1983640194)
					ok = bit32.bxor(115439720, ok)
					ok2 = ok
					ok, ReplicatedStorage = pcall(fn282)

					if ok then
						local length = #ReplicatedStorage
						ReplicatedStorage = dataModel4.selected

						for _, fn282 in ipairs(ReplicatedStorage) do
							local v6
							ok = dataModel4.enabled

							if not ok then
								break
							end

							if not (3 > length) then
								break
							end

							local dateTime = "Events"
							local v7 = fn282
							local v9 = v:Find("Events", fn282)
							ok = v9
							dateTime = "WeatherMachine"
							v7 = fn282
							local v10 = v:Find("WeatherMachine", fn282)
							v7 = v6
							local n = 282268582

							local function fn283(...)
								local tbl = v5:Get("WeatherCooldown")

								if not tbl then
									tbl = {}
								end

								v7 = tbl[fn282]
							end

							n = 348844
							pcall(fn283)

							if v7 then
								ReplicatedStorage = DateTime.now()
								ReplicatedStorage = ReplicatedStorage.UnixTimestamp
								ReplicatedStorage = ReplicatedStorage < v7

								if ReplicatedStorage then
									fn283 = dataModel4.cooldownNotified
									fn283 = fn283[fn282]

									if fn283 then
										if ok then
											continue
										end
									else
										dateTime = DateTime.now
										dateTime = DateTime.now()
										dateTime = dateTime.UnixTimestamp
										dateTime = (v7 - dateTime) / 60
										local tbl = { Title = fn282 }
										local str = "Cooldown: " .. math.ceil(dateTime) .. " menit lagi"
										dateTime = v12
										fn283 = v12.MakeNotify
										tbl.Description = str
										tbl.Delay = 3
										fn283(dateTime, tbl)
										fn283 = dataModel4.cooldownNotified
										fn283[fn282] = true

										if ok then
											continue
										end
									end

									if v10 then
										continue
									end

									dateTime = 233918955

									fn283 = function(...)
										return rF_PurchaseWeatherEvent:InvokeServer(fn282)
									end

									dateTime = 128100252
									ok, ReplicatedStorage = pcall(fn283)

									if ok then
										if ReplicatedStorage then
											length = length + 1
											ok = dataModel4.cooldownNotified
											ok[fn282] = v6
											fn283 = v12
											local tbl2 = { Title = "Auto Buy Weather" }
											local str2 = fn282 .. " berhasil diaktifkan!"
											ReplicatedStorage = fn283
											ok = fn283.MakeNotify
											tbl2.Description = str2
											tbl2.Delay = 3
											ok(ReplicatedStorage, tbl2)
										end
									end

									task.wait(1)
								end
							end

							fn283 = dataModel4.cooldownNotified
							fn283[fn282] = v6
						end
					end

					task.wait(15)
				end
			end

			taskVal2 = bit32.bxor(165612794, bit32.bxor(_key0, 956011263))
			enabled = task.spawn(fn247)
			taskVal.task = enabled

			return
		end
	end

	enabled = {}
	dataModel4.cooldownNotified = enabled
	enabled = { Title = "Auto Buy Weather", Description = "Stopped.", Delay = 2 }
	v12:MakeNotify(enabled)
end

dataModel3 = tbl29
dataModel2 = tbl29.AddToggle
dataModel5.Callback = dataModel7
dataModel2(dataModel3, dataModel5)
dataModel4 = { run = 0, busy = false }
dataModel3 = {}
dataModel4.selected = dataModel3
dataModel2 = tbl29
tbl29 = addDropdown3:AddSection("Buy Black Market", false)
local addDropdown4 = tbl29
v145 = tbl29.AddParagraph
dataModel2 = v145
local tbl30 = { Title = "Status", Content = "Idle" }
v145 = v145(addDropdown4, tbl30)
tbl30 = tbl29
addDropdown4 = tbl29.AddDropdown
dataModel2 = addDropdown4
local tbl31 = { Title = "Select Item" }
dataModel5 = {}
tbl31.Options = dataModel5
tbl31.Multi = true
dataModel5 = {}
tbl31.Default = dataModel5

dataModel5 = function(selected)
	dataModel4.selected = selected
end

tbl31.Callback = dataModel5
addDropdown4 = addDropdown4(tbl30, tbl31)
dataModel5 = { Title = "Refresh Item List" }

dataModel7 = function(...)
	local tbl = {}
	local sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.BlackMarketConfig
	local v = fn134
	sharedVal = v(sharedVal)
	sharedVal = sharedVal.GetItems

	for sharedVal, v in ipairs(sharedVal()) do
		tbl[sharedVal] = v.DisplayName
	end

	addDropdown4:SetOptions(tbl)
end

dataModel3 = tbl29
dataModel2 = tbl29.AddButton
dataModel5.Callback = dataModel7
dataModel2(dataModel3, dataModel5)
dataModel3 = nil
tbl31 = tbl29
tbl30 = tbl29.AddToggle
dataModel2 = tbl30
local tbl32 = { Title = "Auto Buy Black Market", Default = false, NoSave = true }

dataModel6 = function(channelName)
	local _key1, n5
	local selected = dataModel4
	local run = selected.run
	selected.run = run + 1
	local run2 = dataModel4.run

	local function fn248(arg)
		return dataModel4.run == run2
	end

	local n = 164289796

	local function fn249(arg, description)
		v12:MakeNotify({ Title = "Auto Buy BM", Description = description, Delay = 3 })
		local n2 = bit32.bxor(arg, 33795030)

		return n2
	end

	if not channelName then
		return
	end

	selected = dataModel4
	selected = selected.selected
	local length = #selected
	n = 81984594
	selected = length == 0
	local n2 = _key1
	n2 = bit32.band(n2, 438619299)

	if selected then
		n2 = 272236070
		selected = fn249(272236070, "Pilih item dulu!")
		n2 = 378787881

		length = function(...)
			dataModel3:SetValue(false)
		end

		n5 = bit32.bxor(selected, 367805283)
		n5 = bit32.bxor(378787881, n5)
		n2 = n5
		task.defer(length)

		return
	end

	fn249(272236070, "Active!")

	while true do
		selected = dataModel4.busy

		if not selected then
			break
		end

		task.wait(0.1)
	end

	dataModel4.busy = true
	selected = ReplicatedStorage.Shared
	selected = selected.BlackMarketConfig
	n2 = fn134
	local v = n2(selected)
	selected = ReplicatedStorage
	selected = selected.Modules
	selected = selected.CurrencyUtility
	n2 = fn134
	selected = n2(selected)
	local currency = selected:GetCurrency("Coins")
	local path = currency.Path
	selected = fn136
	selected = selected()
	selected = selected.Client
	channelName = v.ChannelName
	local v2 = selected:WaitReplion(channelName)
	selected = fn135
	local v7 = selected()
	channelName = {}
	selected = v.GetItems
	n5 = table.pack(selected())
	n2 = n5

	for selected, n2 in ipairs(table.unpack(n5, 1, n5.n)) do
		length = n2.DisplayName
		channelName[length] = n2
	end

	local n3 = 382849812

	local function fn250(arg, arg2)
		local v10, v11, typeName, v9
		local singleCopy = arg2.SingleCopy

		if not singleCopy then
			singleCopy = bit32.bxor(arg, 326308192)

			return false, singleCopy
		end

		local rewardInfo = arg2.RewardInfo
		singleCopy = rewardInfo.Type

		if singleCopy ~= "Ability" then
			singleCopy = ReplicatedStorage.Shared
			singleCopy = singleCopy.ItemUtility
			typeName = fn134
			singleCopy = typeName(singleCopy)
			typeName = rewardInfo.Type
			local identifier = rewardInfo.Identifier
			singleCopy = singleCopy.GetItemDataFromItemType(typeName, identifier)
			local v = singleCopy
			singleCopy = ReplicatedStorage.Shared
			singleCopy = singleCopy.InventoryMapping
			typeName = fn134
			singleCopy = typeName(singleCopy)
			typeName = v.Data
			typeName = typeName.Type
			local str = singleCopy[typeName]

			if not str then
				str = "Items"
			end

			local tbl = {}
			local v2 = v7
			tbl[1] = "Inventory"
			tbl[2] = str
			typeName = v2:Get(tbl)
			v9 = typeName
			singleCopy = v.Data
			v10 = singleCopy.Id
			v11 = "Id"
		else
			local tbl2 = {}
			local v3 = v7
			tbl2[1] = "Abilities"
			tbl2[2] = "Inventory"
			typeName = v3:Get(tbl2)
			v9 = typeName
			v10 = rewardInfo.Identifier
			v11 = "Name"
		end

		if not typeName then
			v9 = {}
		end

		for singleCopy, typeName in ipairs(v9) do
			if typeName[v11] == v10 then
				return true, 483014521
			end
		end

		return false, 483014521
	end

	local n4 = 519062164
	n3 = 267872993

	local function fn251(arg, arg2)
		local v = v2:Get("Items")
		local flag = v[arg2.Id]

		if flag then
			flag = flag.Stock > 0

			if flag then
				local v22 = v7:Get(path)
				flag = v22 >= arg2.Price

				if flag then
					local v3 = fn250(bit32.bxor(arg, 467604396), arg2)

					return not v3
				end
			end
		end

		return flag
	end

	selected = _key1
	selected = bit32.bxor(519062164, selected - 52597322)
	n4 = selected

	local function fn252(arg, list)
		local _key0, ok2, v4, v6, position, v8
		local ok = fn142
		ok = ok()
		local cFrame = ok.CFrame
		local result = v.WorldSetupFolderName
		ok = workspace[result]
		result = v.MapsFolderName
		ok = ok[result]
		result = v.DealerContainerName
		local v5 = ok[result]
		local packed = table.pack(v5:GetChildren())

		for ok, result in ipairs(table.unpack(packed, 1, packed.n)) do
			local isMatch = result:IsA("BasePart")

			if isMatch then
				v4 = result.CFrame
				ok2 = CFrame.new
				local n = v4 * CFrame.new(0, 0, -3)

				if v6 then
					packed = n.Position
					position = cFrame.Position
					packed = (packed - position).Magnitude
					position = v6.Position
					v8 = cFrame.Position
					position = (position - v8).Magnitude

					if not (packed < position) then
						continue
					end
				end

				v6 = n
			end
		end

		ok = not v6

		if ok then
			return 0
		end

		ok = RunService.Heartbeat
		v4 = 155350192
		result = _key0
		result = bit32.bor(result + 1242534936, 0)
		result = bit32.bxor(155350192, result)

		local function fn284(...)
			local v = fn142()

			if not v then
				return
			end

			v.Anchored = false
			v.CFrame = v6
			v.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
			v.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
		end

		v4 = result
		local v2 = ok:Connect(fn284)
		task.wait(0.3)
		packed, position, v8 = ipairs(list)
		local n2 = 0

		for packed, position in packed, position, v8 do
			local n3 = 0
			local n4 = 0

			while true do
				local _key1
				ok = fn248
				local v3 = ok(26452134)

				if not v3 then
					break
				end

				ok2 = fn251
				ok = ok2(342242741, position)

				if not ok then
					break
				end

				ok2 = 40827440
				ok = _key1
				ok = bit32.bxor(40827440, ok - 3128238952)

				local function fn285(...)
					local v = dataModel13

					return v.RF_PurchaseBlackMarketItem:InvokeServer(position.Id)
				end

				ok2 = ok
				ok, result = pcall(fn285)

				if ok then
					if result then
						ok = result.Success

						if ok then
							local n5 = n4 + 1
							n4 = n5
							local displayName = position.DisplayName
							result = v145
							ok = v145.SetContent
							ok(result, ("Dibeli x%d %s"):format(n5, displayName))
							ok = position.SingleCopy

							if ok then
								break
							end

							task.wait(0.3)
							n3 = 0
						end
					end
				end

				local n6 = n3 + 1
				n3 = n6
				local displayName2 = position.DisplayName
				result = v145
				ok = v145.SetContent
				ok(result, ("%s ditolak server, coba lagi (%d/8)"):format(displayName2, n6))
				task.wait(1)
			end

			n2 = n2 + n4
		end

		v6 = cFrame
		task.wait(0.5)
		v2:Disconnect()

		return n2
	end

	while true do
		selected = fn248(26452134)

		if not selected then
			break
		end

		local tbl = {}
		n2 = dataModel4.selected

		for length, n5 in ipairs(n2) do
			selected = channelName[n5]

			if selected then
				run = channelName[n5]
				n2 = 342242741
				selected = fn251(342242741, run)

				if selected then
					selected = #tbl
					n2 = channelName[n5]
					tbl[selected + 1] = n2
				end
			end
		end

		selected = #tbl
		length = 1

		if not (0 >= selected) then
			selected = fn142
			selected = selected()

			if selected then
				n2 = 227537680
				selected = fn252(227537680, tbl)
				length = selected > 0

				if length then
					length = 5
				else
					length = 60
				end
			end
		end

		selected = fn248(26452134)

		if selected then
			n5 = v145
			n5:SetContent("Nunggu restock atau coin cukup...")
		end

		selected = os.clock()

		while true do
			n2 = task.wait
			task.wait(1)
			n2 = fn248(26452134)

			if not n2 then
				break
			end

			n2 = os.clock
			n2 = os.clock()
			local n6 = n2 - selected
			n2 = n6
			run = n6 >= length

			if run then
				break
			end
		end
	end

	length = v145
	length:SetContent("Idle")
	dataModel4.busy = false
	fn249(272236070, "Stopped.")
end

tbl32.Callback = dataModel6
tbl30 = tbl30(tbl31, tbl32)
dataModel4 = { run = 0 }
dataModel3 = {}
dataModel4.selected = dataModel3
dataModel3 = {}
dataModel4.names = dataModel3
dataModel5 = {}
dataModel3 = _key1
dataModel3 = dataModel3 + dataModel
dataModel5["Withering Core"] = true
dataModel5["Tribunal Withering Core"] = true

dataModel6 = function(arg)
	if dataModel4.names[arg] == nil then
		local v = fn134(ReplicatedStorage.Shared.ItemUtility)
		local itemData = v:GetItemData(arg)

		if itemData then
			if itemData.SellPrice then
				if itemData.Data.Type ~= "Fish" then
					if not dataModel5[itemData.Data.Name] then
						local v2 = fn134(ReplicatedStorage.Shared.SoldItemTypes)
						table.find(v2, itemData.Data.Type)
					end
				end
			end
		end

		dataModel4.names[arg] = false
	end

	return dataModel4.names[arg]
end

dataModel2 = tbl30
tbl30 = addDropdown3:AddSection("Auto Sell Equipment")
tbl32 = tbl30
tbl31 = tbl30.AddDropdown
dataModel2 = tbl31
local tbl33 = { Title = "Select Equipment" }
dataModel7 = {}
tbl33.Options = dataModel7
tbl33.Multi = true
dataModel7 = {}
tbl33.Default = dataModel7

dataModel7 = function(selected)
	dataModel4.selected = selected
end

tbl33.Callback = dataModel7
tbl31 = tbl31(tbl32, tbl33)
dataModel7 = { Title = "Refresh Equipment List" }

fn177 = function(...)
	local v9
	local makeNotify = fn135
	makeNotify = makeNotify()

	if not makeNotify then
		return
	end

	local selected = dataModel4.selected
	local tbl = table.clone(selected)
	local tbl2 = { "Inventory", "Items" }
	local packed = table.pack(makeNotify:Get(tbl2))

	for makeNotify, packed in ipairs(table.unpack(packed, 1, packed.n)) do
		if not packed.Favorited then
			local v = dataModel6(packed.Id)

			if v then
				local v2 = table.find(tbl, v)

				if not v2 then
					tbl[#tbl + 1] = v
				end
			end
		end
	end

	table.sort(tbl)
	tbl31:SetOptions(tbl)
	packed = v12
	makeNotify = v12.MakeNotify
	selected = makeNotify
	local tbl3 = { Title = "Auto Sell Equipment" }
	makeNotify = #tbl

	if 0 >= makeNotify then
		v9 = "Tidak ada item yang bisa dijual."
	else
		v9 = ("List diperbarui: %d item."):format(#tbl)

		if not v9 then
			v9 = "Tidak ada item yang bisa dijual."
		end
	end

	tbl3.Description = v9
	tbl3.Delay = 2
	selected(packed, tbl3)
end

dataModel3 = tbl30
dataModel2 = tbl30.AddButton
dataModel7.Callback = fn177
dataModel2(dataModel3, dataModel7)
dataModel7 = { Title = "Enable Auto Sell Equipment", Default = false, NoSave = true }

fn177 = function(arg)
	local run = dataModel4
	local run2 = run.run
	run.run = run2 + 1

	if not arg then
		return
	end

	local run3 = dataModel4.run
	local tbl = {}

	while true do
		local n, tbl2
		run = dataModel4.run

		if run ~= run3 then
			break
		end

		run = fn135
		local v = run()
		local v2 = nil

		if v then
			local tbl3 = { "Inventory", "Items" }
			n = v:Get(tbl3)
			tbl2 = n

			if not n then
				tbl2 = {}
			end
		else
			tbl2 = {}
		end

		n = tbl2

		for run, n in ipairs(tbl2) do
			if not n.Favorited then
				if not tbl[n.UUID] then
					local selected = dataModel4.selected
					local v3 = table.find(selected, dataModel6(n.Id))

					if v3 then
						break
					end
				end
			end
		end

		if v2 then
			local _key0
			tbl[v2] = true
			n = 145784044

			run2 = function(...)
				dataModel13.RF_SellItem:InvokeServer(v2)
			end

			n = bit32.bxor(145784044, bit32.bxor(_key0, 1732659439))
			pcall(run2)
			task.wait(0.1)
		else
			table.clear(tbl)
			task.wait(1)
		end
	end
end

dataModel3 = tbl30
dataModel2 = tbl30.AddToggle
dataModel7.Callback = fn177
dataModel2(dataModel3, dataModel7)
dataModel2 = tbl31
tbl31 = addDropdown3:AddSection("Remote Merchant")
dataModel4 = { Title = "Open Merchant" }

dataModel6 = function(...)
	localPlayer.PlayerGui.Merchant.Enabled = true
end

dataModel3 = tbl31
dataModel2 = tbl31.AddButton
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Close Merchant" }

dataModel6 = function(...)
	localPlayer.PlayerGui.Merchant.Enabled = false
end

dataModel3 = tbl31
dataModel2 = tbl31.AddButton
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { run = 0, busy = false }
dataModel3 = {}
dataModel4.items = dataModel3
dataModel4.item = nil
dataModel4.amount = 1
dataModel4.bought = 0
dataModel2 = tbl30
tbl30 = addDropdown3:AddSection("Buy Merchant Items", false)
tbl32 = tbl30
tbl31 = tbl30.AddParagraph
dataModel2 = tbl31
tbl33 = { Title = "Status", Content = "Item   : -\nHarga  : -\nDibeli : 0 / 0" }
tbl31 = tbl31(tbl32, tbl33)

dataModel5 = function(...)
	local v7, v8
	local item = dataModel4.item
	local str = tbl31
	local setContent = tbl31.SetContent
	local v = setContent
	local v2 = str
	str = "Item   : %s\nHarga  : %s\nDibeli : %d / %d"
	setContent = ("Item   : %s\nHarga  : %s\nDibeli : %d / %d").format
	local v3 = setContent

	if item then
		v7 = item.name

		if v7 then
			setContent = item.price
			v8 = setContent .. " " .. item.currency
		else
			v7 = "-"
			v8 = "-"
		end
	else
		v7 = "-"
		v8 = "-"
	end

	setContent = table.pack(v3(str, v7, v8, dataModel4.bought, dataModel4.amount))
	v(v2, table.unpack(setContent, 1, setContent.n))
end

dataModel6 = function(arg)
	local v = fn135()

	if not v then
		return "Saldo tidak cukup"
	end

	local n = v:Get(arg.path)

	if not n then
		n = 0
	end

	if not (n >= arg.price) then
		return "Saldo tidak cukup"
	end

	local ok, result = pcall(function(...)
		return dataModel13.RF_PurchaseMarketItem:InvokeServer(arg.id)
	end)

	if not ok then
		return "Gagal beli"
	end

	if not result then
		return "Gagal beli"
	end

	local v2 = dataModel4
	v2.bought = v2.bought + 1
	dataModel5()
end

tbl33 = tbl30
tbl32 = tbl30.AddDropdown
dataModel2 = tbl32
local tbl34 = { Title = "Pilih Item" }
dataModel7 = {}
tbl34.Options = dataModel7
tbl34.NoSave = true
dataModel7 = _key1
dataModel7 = bit32.bor(dataModel7 + 3700757982, 0)

dataModel8 = function(item)
	item = dataModel4.items[item]
	dataModel4.item = item
	dataModel4.bought = 0
	dataModel5()
end

fn177 = bit32.bxor(dataModel, 236277374)
fn177 = bit32.bxor(dataModel7, fn177)
dataModel7 = fn177
tbl34.Callback = dataModel8
tbl32 = tbl32(tbl33, tbl34)

dataModel8 = {
	Title = "Jumlah Beli",
	Default = "1",
	Numeric = true,
	NoSave = true,
}

dataModel9 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (1 > n) then
			dataModel4.amount = math.floor(n)

			return
		end
	end
end

dataModel3 = tbl30
dataModel2 = tbl30.AddInput
dataModel8.Callback = dataModel9
dataModel2(dataModel3, dataModel8)
dataModel8 = { Title = "Refresh Item Merchant" }

dataModel9 = function(...)
	local sharedVal = fn136
	sharedVal = sharedVal()
	local client = sharedVal.Client
	sharedVal = client:WaitReplion("Merchant")
	local v = sharedVal:Get("Items")
	local tbl = {}
	client = {}
	dataModel4.items = client
	sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.MarketItemData
	local v2 = fn134

	for sharedVal, v2 in ipairs(v2(sharedVal)) do
		local v3 = table.find(v, v2.Id)

		if v3 then
			if v2.Price then
				if v2.Currency then
					if not v2.SkinCrate then
						if not v2.ProductId then
							local v4 = fn134(ReplicatedStorage.Shared.ItemUtility)
							local v5 = v4.GetItemDataFromItemType(v2.Type, v2.Identifier)
							local v6 = v5
							local v7 = fn134(ReplicatedStorage.Modules.CurrencyUtility)
							local currency = v7:GetCurrency(v2.Currency)

							if v6 then
								if currency then
									local name = v6.Data.Name
									tbl[#tbl + 1] = name
									local tbl2 = {}
									local items = dataModel4.items
									tbl2.id = v2.Id
									tbl2.name = name
									tbl2.price = v2.Price
									tbl2.currency = v2.Currency
									tbl2.path = currency.Path
									items[name] = tbl2
								end
							end
						end
					end
				end
			end
		end
	end

	tbl32:SetOptions(tbl)
	local tbl3 = { Title = "Auto Buy Merchant" }
	local length = #tbl
	v2 = v12
	sharedVal = v12.MakeNotify
	local str = ("Ditemukan %d item di merchant"):format(length)
	tbl3.Description = str
	tbl3.Delay = 3
	sharedVal(v2, tbl3)
end

dataModel3 = tbl30
dataModel2 = tbl30.AddButton
dataModel8.Callback = dataModel9
dataModel2(dataModel3, dataModel8)
tbl34 = tbl30
tbl33 = tbl30.AddToggle
dataModel2 = tbl33
local CollectionService = { Title = "Auto Buy", Default = false, NoSave = true }

fn177 = function(amount)
	local v10, v5, v9
	local busy = dataModel4
	busy.run = busy.run + 1

	if not amount then
		return
	end

	busy = dataModel4
	local run = busy.run
	local item = dataModel4.item
	amount = dataModel4.amount

	if not item then
		v5 = v12

		v5:MakeNotify({
			Title = "Auto Buy Merchant",
			Description = "Tekan Refresh, lalu pilih item dari dropdown dulu!",
			Delay = 3,
		})

		return dataModel4.toggle:SetValue(false)
	end

	while true do
		busy = dataModel4.busy

		if not busy then
			break
		end

		task.wait(0.1)
	end

	busy = dataModel4.run

	if busy ~= run then
		return
	end

	dataModel4.busy = true
	dataModel4.bought = 0
	local n = 0

	while true do
		busy = dataModel4.run

		if busy ~= run then
			break
		end

		if n >= amount then
			break
		elseif v9 then
			break
		end

		busy = dataModel6
		v9 = busy(item)

		if not v9 then
			n = n + 1
		end

		task.wait(0.05)
	end

	dataModel4.busy = false
	v5 = v12
	local tbl = { Title = "Auto Buy Merchant" }
	local v = v5
	busy = v5.MakeNotify
	local str = "%s Terbeli %d x %s"
	v5 = ("%s Terbeli %d x %s").format

	if v9 then
		v10 = v9 .. ", dihentikan."
	elseif amount > n then
		v10 = "Dihentikan."
	else
		v10 = "Selesai!"
	end

	amount = item.name
	v5 = v5(str, v10, n, amount)
	tbl.Description = v5
	tbl.Delay = 4
	busy(v, tbl)
	busy = dataModel4.run

	if busy ~= run then
		return
	end

	dataModel4.toggle:SetValue(false)
end

CollectionService.Callback = fn177
tbl33 = tbl33(tbl34, CollectionService)
dataModel4.toggle = tbl33
dataModel8 = { Title = "Buy Once (Manual)" }

dataModel9 = function(...)
	local item = dataModel4.item
	local str = "Tekan Refresh, lalu pilih item dari dropdown dulu!"

	if item then
		local v = dataModel6
		str = v(item)

		if not str then
			item = item.name
			str = "Berhasil beli: " .. item
		end
	end

	v12:MakeNotify({ Title = "Auto Buy Merchant", Description = str, Delay = 3 })
end

dataModel3 = tbl30
dataModel2 = tbl30.AddButton
dataModel8.Callback = dataModel9
dataModel2(dataModel3, dataModel8)
dataModel3 = ipairs
dataModel2 = {}
packed = "Rod"
n6 = "Bait"
dataModel2[1] = "Rod"
dataModel2[2] = "Bait"
n20 = ipairs
dataModel14 = dataModel2

for n20, dataModel14 in ipairs(dataModel2) do
	dataModel4 = { name = nil, busy = false }

	dataModel5 = function(...)
		local v4
		local sharedVal = ReplicatedStorage.Shared
		sharedVal = sharedVal.ItemUtility
		local v = fn134
		v = v(sharedVal)
		local tbl = {}
		sharedVal = dataModel14

		if sharedVal ~= "Rod" then
			v4 = v:GetBaits()
		else
			v4 = v:GetFishingRods()

			if not v4 then
				v4 = v:GetBaits()
			end
		end

		for _, sharedVal in ipairs(v4) do
			local price = sharedVal.Price

			if price then
				if not (1 > price) then
					if not sharedVal.LinkedGamePass then
						if dataModel14 ~= "Rod" then
							if not sharedVal.HiddenInShop then
								tbl[#tbl + 1] = sharedVal
							end
						else
							tbl[#tbl + 1] = sharedVal
						end
					end
				end
			end
		end

		table.sort(tbl, fn117)

		return tbl
	end

	dataModel2 = tbl33
	CollectionService = "Buy " .. dataModel14
	tbl33 = addDropdown3:AddSection(CollectionService)
	CollectionService = tbl33
	tbl34 = tbl33.AddDropdown
	dataModel2 = tbl34
	local tbl35 = {}
	dataModel6 = "Select " .. dataModel14
	tbl35.Title = dataModel6
	dataModel6 = {}
	tbl35.Options = dataModel6
	dataModel6 = bit32.bxor(dataModel, 33755655)

	dataModel7 = function(name)
		dataModel4.name = name
	end

	dataModel8 = _key0
	dataModel8 = bit32.bor(dataModel8 + 1445901732, 0)
	dataModel8 = bit32.bxor(dataModel6, dataModel8)
	dataModel6 = dataModel8
	tbl35.Callback = dataModel7
	tbl34 = tbl34(CollectionService, tbl35)
	dataModel7 = {}
	dataModel9 = dataModel14 .. " List"
	fn177 = "Refresh " .. dataModel9
	dataModel3 = tbl33
	dataModel2 = tbl33.AddButton
	dataModel7.Title = fn177

	fn177 = function(...)
		local tbl = {}
		local v = dataModel5

		for v, item in ipairs(v()) do
			tbl[v] = item.Data.Name
		end

		tbl34:SetOptions(tbl)
	end

	dataModel7.Callback = fn177
	dataModel2(dataModel3, dataModel7)
	dataModel7 = {}
	fn177 = "Buy " .. dataModel14
	dataModel3 = tbl33
	dataModel2 = tbl33.AddButton
	dataModel7.Title = fn177

	fn177 = function(...)
		local v10, fn253, v6, data
		local typeName = dataModel4.busy

		if typeName then
			return
		end

		typeName = fn135
		local v = typeName()
		typeName = dataModel5
		local packed = table.pack(typeName())

		for typeName, fn253 in ipairs(table.unpack(packed, 1, packed.n)) do
			data = fn253.Data
			data = data.Name
			packed = dataModel4.name

			if data == packed then
				break
			end
		end

		if v6 then
			if v then
				local _key1, str, tbl
				typeName = v6.Data
				local id = typeName.Id
				typeName = v6.Data
				local name = typeName.Name
				packed = v6.EligiblePath

				if packed then
					tbl = v:Get(packed)

					if tbl ~= true then
						typeName = type(packed)
						typeName = typeName == "table"

						if typeName then
							data = table.concat(packed, ".")

							if data then
								packed = data
							end
						end

						data = v12
						tbl = {}
						v10 = "Buy " .. dataModel14
						fn253 = data
						typeName = data.MakeNotify
						tbl.Title = v10
						packed = packed .. ")."
						packed = " is locked: unlock it first (" .. packed
						packed = name .. packed
						tbl.Description = packed
						tbl.Delay = 4

						return typeName(fn253, tbl)
					end
				end

				local tbl2 = {}
				tbl = dataModel14
				v10 = v
				packed = v.Get

				if tbl ~= "Rod" then
					str = "Baits"
				else
					str = "Fishing Rods"
				end

				tbl2[1] = "Inventory"
				tbl2[2] = str
				packed = table.pack(packed(v10, tbl2))

				for data, packed in ipairs(table.unpack(packed, 1, packed.n)) do
					typeName = packed.Id

					if typeName == id then
						break
					end
				end

				local v2 = v:Get("Coins")
				typeName = v6.Price

				if not (v2 >= typeName) then
					data = v12
					tbl = {}
					v10 = dataModel14
					packed = "Buy " .. v10
					fn253 = data
					typeName = data.MakeNotify
					tbl.Title = packed
					tbl.Description = "Coins tidak cukup."
					tbl.Delay = 4

					return typeName(fn253, tbl)
				end

				dataModel4.busy = true
				tbl = 367857351

				fn253 = function(...)
					local v = dataModel14

					if v ~= "Rod" then
						return dataModel13.RF_PurchaseBait:InvokeServer(id)
					end

					return dataModel13.RF_PurchaseFishingRod:InvokeServer(id)
				end

				data = _key1
				data = bit32.bxor(367857351, data - 1553109006)
				tbl = data
				local ok, result, result2 = pcall(fn253)
				dataModel4.busy = false

				if ok then
					if result then
						if result2 then
							packed = v12
							data = {}
							v10 = "Buy " .. dataModel14
							fn253 = packed
							typeName = packed.MakeNotify
							data.Title = v10
							v10 = name .. " berhasil dibeli!"
							data.Description = v10
							data.Delay = 4
							typeName(fn253, data)
							typeName = dataModel14

							if typeName ~= "Rod" then
								data = dataModel13.RE_EquipBait
								data:FireServer(id)

								return
							end

							typeName = dataModel13.RE_EquipItem
							typeName:FireServer(result2, "Fishing Rods")

							return
						end
					end
				end

				packed = v12
				data = {}
				v10 = "Buy " .. dataModel14
				fn253 = packed
				typeName = packed.MakeNotify
				data.Title = v10
				data.Description = "Pembelian ditolak server."
				data.Delay = 4

				return typeName(fn253, data)
			end
		end

		packed = v12
		data = {}
		v10 = "Buy " .. dataModel14
		fn253 = packed
		typeName = packed.MakeNotify
		data.Title = v10
		data.Description = "Tekan Refresh, lalu pilih dari dropdown dulu!"
		data.Delay = 4

		return typeName(fn253, data)
	end

	dataModel7.Callback = fn177
	dataModel2(dataModel3, dataModel7)
end

CollectionService = ReplicatedStorage2
tbl34 = ReplicatedStorage2.AddTab
dataModel2 = tbl34
local tbl36 = { Name = "Automation", Icon = "next" }
tbl34 = tbl34(CollectionService, tbl36)
dataModel2 = CollectionService
CollectionService = game:GetService("CollectionService")
dataModel2 = tbl36
local v88 = tbl34:AddSection("Complete Fish Index [BETA]", false)
fn177 = { enabled = false, thread = nil, statusParagraph = nil }
dataModel3 = {}
fn177.excludedTiers = dataModel3
dataModel9 = {}

dataModel3 = {
	pos = Vector3.new(1467.427001953125, 7.573999881744385, -327.6969909667969),
	look = Vector3.new(1610.470947265625, 7.573999881744385, -282.54901123046875),
}

dataModel9["Ancient Jungle"] = dataModel3

dataModel3 = {
	pos = Vector3.new(6045.40185546875, -588.6010131835938, 4608.93798828125),
	look = Vector3.new(6059.21484375, -588.6010131835938, 4758.2998046875),
}

dataModel9["Ancient Ruin"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-2921.85791015625, 3.25, 2083.297119140625),
	look = Vector3.new(-3068.678955078125, 3.25, 2052.58203125),
}

dataModel9["Coral Reefs"] = dataModel3

dataModel3 = {
	pos = Vector3.new(1074.3759765625, 4.0269999504089355, 5098.47705078125),
	look = Vector3.new(928.2639770507813, 4.0269999504089355, 5064.544921875),
}

dataModel9["Crater Island"] = dataModel3

dataModel3 = {
	pos = Vector3.new(3206.971923828125, -1302.85498046875, 1417.300048828125),
	look = Vector3.new(3274.385009765625, -1302.85498046875, 1551.2979736328125),
}

dataModel9["Esoteric Depths"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-61.72800064086914, 3.5320000648498535, 2770.76806640625),
	look = Vector3.new(-211.45199584960938, 3.5320000648498535, 2761.6708984375),
}

dataModel9["Fisherman Island"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-655.468994140625, 17.2450008392334, 501.0379943847656),
	look = Vector3.new(-511.2460021972656, 17.2450008392334, 542.2659912109375),
}

dataModel9.Kohana = dataModel3

dataModel3 = {
	pos = Vector3.new(-201.60800170898438, 63.555999755859375, 475.35101318359375),
	look = Vector3.new(-206.75799560546875, 63.555999755859375, 483.9230041503906),
}

dataModel9["Kohana Lab"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-552.3049926757813, 20.729000091552734, 183.19500732421875),
	look = Vector3.new(-604.9010009765625, 20.729000091552734, 42.71900177001953),
}

dataModel9["Kohana Volcano"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-3685.375, 5.426000118255615, -1066.626953125),
	look = Vector3.new(-3638.5849609375, 5.426000118255615, -1209.1429443359375),
}

dataModel9["Lost Isle"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-3656.654052734375, -134.35800170898438, -963.2509765625),
	look = Vector3.new(-3802.68896484375, -134.35800170898438, -928.989990234375),
}

dataModel9["Sisyphus Statue"] = dataModel3

dataModel3 = {
	pos = Vector3.new(1453.8389892578125, -22.125, -621.6519775390625),
	look = Vector3.new(1480.2569580078125, -22.125, -473.9960021972656),
}

dataModel9["Sacred Temple"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-3597.323974609375, -275.67401123046875, -1641.2239990234375),
	look = Vector3.new(-3722.60595703125, -275.67401123046875, -1558.7359619140625),
}

dataModel9["Treasure Room"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-2140.7958984375, 53.48699951171875, 3622.714111328125),
	look = Vector3.new(-2216.205078125, 53.48699951171875, 3752.381103515625),
}

dataModel9["Tropical Grove"] = dataModel3

dataModel3 = {
	pos = Vector3.new(2161.39111328125, -91.197998046875, -729.2269897460938),
	look = Vector3.new(2022.33203125, -91.197998046875, -672.989990234375),
}

dataModel9["Underground Cellar"] = dataModel3

dataModel3 = {
	pos = Vector3.new(3406.971923828125, 4.192999839782715, 3497.0859375),
	look = Vector3.new(3512.487060546875, 4.192999839782715, 3390.471923828125),
}

dataModel9["Pirate Cove"] = dataModel3

dataModel3 = {
	pos = Vector3.new(3472.98291015625, -287.8429870605469, 3471.071044921875),
	look = Vector3.new(3530.81201171875, -287.8429870605469, 3609.4560546875),
}

dataModel9["Leviathan's Den"] = dataModel3

dataModel3 = {
	pos = Vector3.new(3349.35107421875, -297.9410095214844, 3086.0029296875),
	look = Vector3.new(3247.830078125, -297.9410095214844, 2975.577880859375),
}

dataModel9["Pirate Treasure Room"] = dataModel3

dataModel3 = {
	pos = Vector3.new(5729.333984375, -904.8179931640625, 15408.078125),
	look = Vector3.new(5691.89306640625, -904.8179931640625, 15262.826171875),
}

dataModel9["Crystal Depths"] = dataModel3
dataModel3 = {}
dataModel5 = _key1
dataModel3.pos = Vector3.new(1145.1400146484375, 74.94200134277344, -10234.5576171875)
dataModel3.look = Vector3.new(1277.2550048828125, 74.94200134277344, -10163.525390625)
dataModel9["Volcanic Cavern"] = dataModel3

dataModel3 = {
	pos = Vector3.new(894.2230224609375, 89.03299713134766, -10195.546875),
	look = Vector3.new(1032.5009765625, 89.03299713134766, -10137.41796875),
}

dataModel9["Lava Basin"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-1528.406982421875, 2.875, 1915.323974609375),
	look = Vector3.new(-1513.0450439453125, 2.875, 2064.534912109375),
}

dataModel9["Weather Machine"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-3140.8330078125, -643.4769897460938, -10415.8056640625),
	look = Vector3.new(-2990.863037109375, -643.4769897460938, -10418.791015625),
}

dataModel9["Underwater City"] = dataModel3

dataModel3 = {
	pos = Vector3.new(440.9020080566406, 9.178000450134277, 2148.801025390625),
	look = Vector3.new(436.5360107421875, 9.178000450134277, 2157.798095703125),
}

dataModel9["Planetary Observatory"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-1448.1090087890625, -1041.5889892578125, -10447.0791015625),
	look = Vector3.new(-1598.0400390625, -1041.5889892578125, -10442.5283203125),
}

dataModel9.Sewers = dataModel3

dataModel3 = {
	pos = Vector3.new(-2131.052001953125, 16.684999465942383, -848.9530029296875),
	look = Vector3.new(-2129.987060546875, 16.684999465942383, -858.89599609375),
}

dataModel9["Stingray Shores"] = dataModel3

dataModel3 = {
	pos = Vector3.new(1442.2340087890625, 58.000999450683594, 2877.8359375),
	look = Vector3.new(1407.905029296875, -34.28799819946289, 2764.679931640625),
}

dataModel9["Classic Island"] = dataModel3
dataModel3 = { pos = Vector3.new(1503.0460205078125, -1132, 2869.712890625) }
dataModel3.look = Vector3.new(1602.9300537109375, -1132, 2874.512939453125)
dataModel9["Classic Cave"] = dataModel3

dataModel3 = {
	pos = Vector3.new(1469.6199951171875, -1109, 2576.639892578125),
	look = Vector3.new(1483.3809814453125, -1109, 2477.591064453125),
}

dataModel9["Iron Cave"] = dataModel3

dataModel3 = {
	pos = Vector3.new(1374.7850341796875, 54, 2730.551025390625),
	look = Vector3.new(1374.4940185546875, 54, 2630.552001953125),
}

dataModel9["Classic School"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-3039.55810546875, -624.2429809570313, -10573.490234375),
	look = Vector3.new(-3036.0400390625, -624.2429809570313, -10582.8505859375),
}

dataModel9.Aquarium = dataModel3

dataModel3 = {
	pos = Vector3.new(-4145.04296875, 7.947000026702881, 617.3579711914063),
	look = Vector3.new(-4154.17578125, 7.947000026702881, 613.2849731445313),
}

dataModel9["Copper Canyon"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-4079.10595703125, -547.1740112304688, 548.0349731445313),
	look = Vector3.new(-4069.594970703125, -547.1740112304688, 551.125),
}

dataModel9["Copper Canyon Mines"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-1528.406982421875, 2.875, 1915.323974609375),
	look = Vector3.new(-1513.0450439453125, 2.875, 2064.534912109375),
}

dataModel9.Ocean = dataModel3

dataModel3 = {
	pos = Vector3.new(5940.166015625, -850.1890258789063, 12468.7109375),
	look = Vector3.new(5932.43896484375, -850.1890258789063, 12475.05859375),
}

dataModel9["Gloomcap Grotto"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-9132.1982421875, -269.5400085449219, 813.3909912109375),
	look = Vector3.new(-9126.931640625, -269.5400085449219, 804.8900146484375),
}

dataModel9["Lucky Abyss"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-8569.072265625, -69.10399627685547, -424.6549987792969),
	look = Vector3.new(-8560.5751953125, -69.10399627685547, -429.927001953125),
}

dataModel9["Lucky Volcano"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-9255.8984375, -255.58799743652344, -1.0509999990463257),
	look = Vector3.new(-9261.076171875, -255.58799743652344, -9.605999946594238),
}

dataModel9["Mariana Trench"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-9112.3349609375, -91.7699966430664, -1639.6290283203125),
	look = Vector3.new(-9116.345703125, -91.7699966430664, -1648.7889404296875),
}

dataModel9["Mutation Vents"] = dataModel3
dataModel3 = {}
local n21 = bit32.bxor(bit32.bxor(bit32.bxor(n18, 651648545), dataModel), 106227038)
dataModel3.pos = Vector3.new(-9687.6123046875, -74.27899932861328, -1779.6429443359375)
dataModel3.look = Vector3.new(-9685.837890625, -74.27899932861328, -1789.4840087890625)
dataModel9["Rushing Current"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-9729.0810546875, -269.5400085449219, 810.5059814453125),
	look = Vector3.new(-9725.212890625, -269.5400085449219, 819.72802734375),
}

dataModel9["Shiny Abyss"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-10021.3759765625, -72.10099792480469, 178.30499267578125),
	look = Vector3.new(-10017.6884765625, -72.10099792480469, 169.00900268554688),
}

dataModel9["Silent Reach"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-22266.740234375, -252.3719940185547, -7991.041015625),
	look = Vector3.new(-22267.4765625, -252.3719940185547, -7981.06787109375),
}

dataModel9["Starfall Gardens"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-28372.205078125, -161.00100708007813, -8254.71875),
	look = Vector3.new(-28373.09765625, -161.00100708007813, -8244.7587890625),
}

dataModel9["The Celestarium"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-9867.5341796875, -84.1050033569336, -1188.156005859375),
	look = Vector3.new(-9871.0068359375, -84.1050033569336, -1197.5340576171875),
}

dataModel9["Titan Pressure"] = dataModel3

dataModel3 = {
	pos = Vector3.new(-859.9869995117188, 56.55699920654297, 5311.89794921875),
	look = Vector3.new(-868.1370239257813, 56.55699920654297, 5317.69287109375),
}

dataModel9["Elemental Island"] = dataModel3

v15 = function(arg, arg3)
	pcall(function(...)
		fn177.statusParagraph:SetTitle(arg)
		fn177.statusParagraph:SetContent(arg3)
	end)
end

dataModel10 = { ["Starfall Gardens"] = true }
dataModel4 = _key0
dataModel4 = bit32.band(dataModel4 * dataModel, 4294967295)
dataModel10["The Celestarium"] = true
dataModel10["Mariana Trench"] = true
dataModel10.Arcadia = true
dataModel11 = fn110
fn178 = fn111

v17 = function(...)
	local ok, result = pcall(function(...)
		local packages = ReplicatedStorage
		packages = packages.Packages
		packages = packages.Replion
		local max = require(packages)
		local client = max.Client
		client = client:GetReplion("Data")
		local v = client
		packages = ReplicatedStorage.Shared
		packages = packages.AreaUtility
		local v2 = require(packages)
		local tbl = {}
		client = ReplicatedStorage.Areas
		packages = table.pack(require(client))
		local v3, format, str = pairs(table.unpack(packages, 1, packages.n))
		local n = 0
		local n2 = 0

		for v3, format in v3, format, str do
			max = dataModel11
			max = max(format)

			if max then
				local tbl2 = { Chapter = 1 }
				local areaCompletion, areaCompletion2 = v2:GetAreaCompletion(v, v3, tbl2, true)
				max, packages, client = ipairs(areaCompletion2)
				local n3 = 0

				for max, packages in max, packages, client do
					if tbl[packages] then
						n3 = n3 + 1
					else
						tbl[packages] = true
					end
				end

				max = areaCompletion.Max
				max = math.max(max - n3, 0)
				n = n + max
				max = areaCompletion.Min
				max = math.max(max - n3, 0)
				n2 = n2 + max
			end
		end

		str = "Withering Rod Part 1: %d / %d\n"
		format = ("Withering Rod Part 1: %d / %d\n").format
		packages = str
		str = math.min(n2, n)

		return format(packages, str, n)
	end)

	if ok then
		if result then
			return result
		end
	end

	return ""
end

dataModel12 = function(list)
	local _key0, order
	local packages = ReplicatedStorage.Packages
	packages = packages.Replion
	local client = require(packages)
	packages = require
	local areas = ReplicatedStorage.Areas
	local v = require(areas)
	areas = ReplicatedStorage.Shared
	areas = areas.AreaUtility
	local v2 = require(areas)
	areas = ReplicatedStorage
	areas = areas.Shared
	areas = areas.ItemUtility
	local v3 = require(areas)
	areas = ReplicatedStorage.Shared
	areas = areas.TierUtility
	local v4 = require(areas)
	client = client.Client
	local replion = client:GetReplion("Data")
	local v5 = replion

	if not replion then
		client = {}
		areas = {}

		return client, areas
	end

	local tbl = replion:Get("CaughtFishMastery")

	if not tbl then
		tbl = {}
	end

	local tbl2 = {}

	if not list then
		list = {}
	end

	packages = list

	for client, packages in ipairs(list) do
		tbl2[packages] = true
	end

	local tbl3 = {}
	local tbl4 = {}
	local tbl5 = {}

	for k, value in pairs(v) do
		client = dataModel11
		client = client(value)

		if client then
			packages = v2.GetAreaCompletion
			local tbl6 = { Chapter = 1 }
			local ok, result, result2 = pcall(packages, v2, v5, k, tbl6, true)
			client = result2
			local flag = dataModel9[k]

			if flag then
				packages = dataModel10[k]
				flag = not packages

				if flag then
					packages = fn178
					packages(k)
				end
			end

			tbl6 = {}
			packages = ipairs

			if ok then
				if not result2 then
					client = {}
				end
			else
				client = {}
			end

			local v6, v7, v8 = ipairs(client)
			order = v6
			v = v7
			local v9 = v8

			for order, v in order, v, v9 do
				client = tbl[v]
				packages = not client

				if not client then
					local itemData = v3:GetItemData(v)
					packages = itemData

					if itemData then
						client = itemData.Probability

						if client then
							areas = v4.GetTierFromRarity
							local v10 = areas(nil, client.Chance)

							if v10 then
								packages = v10.Name
								client = tbl2[packages]

								if client then
									continue
								end
							end
						end

						client = tbl5[v]

						if not client then
							client = k
						end

						tbl5[v] = client
					end
				end
			end

			client = #tbl6

			if not (0 >= client) then
				packages = { areaName = k, missing = tbl6 }
				order = dataModel9[k]
				packages.coords = order
				order = value.Order

				if not order then
					order = 9999
				end

				packages.order = order
				table.insert(tbl3, packages)
			end
		end
	end

	packages = 509211899

	areas = function(arg, arg2)
		return arg.order < arg2.order
	end

	packages = bit32.bxor(509211899, _key0 - 2116660233)
	table.sort(tbl3, areas)
	areas = {}

	for flag, tbl6 in pairs(tbl5) do
		client = tbl4[flag]

		if not client then
			order = tbl6 .. ")"
			table.insert(areas, flag .. " (" .. order)
		end
	end

	table.sort(areas)

	return tbl3, areas
end

n5 = function(arg, arg2)
	local pos = arg.pos
	local cf = CFrame.lookAt(pos, arg.look)
	local cf2 = cf
	local flag = false
	local n = 0

	while true do
		local fn254, fn255
		cf = fn177.enabled

		if not cf then
			break
		end

		local n2 = n + 1
		pos = "/" .. 5 .. ")"
		pos = n2 .. pos
		cf = "Teleporting... (attempt " .. pos
		pos = "Area: " .. arg2
		n = n2
		v15(cf, pos)
		local character = localPlayer.Character

		if character then
			local humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")
			local humanoidRootPart = humanoidRootPart2

			if humanoidRootPart2 then
				local _key1
				pos = 60638830

				fn254 = function(...)
					humanoidRootPart.Anchored = true
					humanoidRootPart.CFrame = cf2
				end

				pos = 184453583
				pcall(fn254)
				fn254 = 87831135

				fn255 = function(...)
					localPlayer:RequestStreamAroundAsync(arg.pos, 5)
				end

				fn254 = bit32.bxor(87831135, bit32.bor(_key1 + 2775701079, 0))
				pcall(fn255)
				task.wait(0.5)
				fn255 = 1852374

				local function fn256(...)
					humanoidRootPart.Anchored = false
					humanoidRootPart.CFrame = cf2
					humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					humanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				end

				fn255 = 509464336
				pcall(fn256)
			end
		else
			fn254 = localPlayer.CharacterAdded
			character = fn254:Wait()
		end

		pos = task.wait
		task.wait(0.5)
		pos = localPlayer.Character

		if pos then
			local humanoidRootPart3 = pos:FindFirstChild("HumanoidRootPart")

			if humanoidRootPart3 then
				cf = humanoidRootPart3.Position
				fn254 = arg.pos
				pos = (cf - fn254).Magnitude

				if pos then
					if not (pos > 700) then
						flag = true
					end
				end
			end
		end

		fn255 = v12
		fn254 = { Title = "Auto Index" }
		local str = "Karakter masih jauh dari " .. arg2 .. ", retry..."
		pos = fn255
		cf = fn255.MakeNotify
		fn254.Description = str
		fn254.Delay = 3
		cf(pos, fn254)
	end

	return flag
end

local addToggle3 = v88
local addParagraph = v88.AddParagraph
dataModel2 = addParagraph
local tbl37 = { Title = "Status", Content = "Idle" }
addParagraph = addParagraph(addToggle3, tbl37)
fn177.statusParagraph = addParagraph

dataModel4 = {
	Title = "Info",
	Content = "Mengikuti ikan yang dihitung misi Withering Rod - Part 1.\nTeleport ke area yang masih kurang, tunggu sampai ikannya tertangkap, lalu pindah area.",
}

v88:AddParagraph(dataModel4)
flag3 = { Title = "Exclude/kecualikan Rarity", Multi = true }
dataModel5 = {}
dataModel3 = v88
dataModel2 = v88.AddDropdown
flag3.Default = dataModel5
dataModel4 = {}
dataModel6 = "Uncommon"
thread = "Rare"
str = "Epic"
dataModel7 = "Legendary"
dataModel8 = "Mythic"
dataModel4[1] = "Common"
dataModel4[2] = "Uncommon"
dataModel4[3] = "Rare"
dataModel4[4] = "Epic"
dataModel4[5] = "Legendary"
dataModel4[6] = "Mythic"
flag3.Options = dataModel4

dataModel5 = function(excludedTiers)
	fn177.excludedTiers = excludedTiers
end

flag3.Callback = dataModel5
dataModel2(dataModel3, flag3)
dataModel4 = { Title = "Enable Auto Complete Fish Index", Default = false, NoSave = true }

dataModel6 = function(enabled)
	local thread, v1
	fn177.enabled = enabled

	if fn177.thread then
		pcall(task.cancel, fn177.thread)
		fn177.thread = nil

		if enabled then
			v1 = fn177

			thread = task.spawn(function(...)
				local v122, enabled
				local str = v15
				str("Scanning...", "Mengecek index yang belum lengkap...")
				str = fn177
				local excludedTiers = str.excludedTiers
				str = dataModel12
				local length, tbl = str(excludedTiers)
				local v = tbl

				if #length == 0 then
					str = v17
					v122 = str()
					length = #tbl
					length = length > 0

					if length then
						length = table.concat(tbl, ", ")
						str = "Sisa yang tidak bisa didatangi: " .. length
					else
						str = "Semua ikan untuk misi sudah ke-index!"
					end

					str = v122 .. str
					length = v15
					length("Complete!", str)
					excludedTiers = v12

					tbl = {
						Title = "Auto Index",
						Description = "Semua fish index sudah lengkap!",
						Delay = 4,
					}

					excludedTiers:MakeNotify(tbl)
					fn177.enabled = false

					return
				end

				local length2 = #length
				str, length, tbl = ipairs(length)
				local n = 0

				for str, length in str, length, tbl do
					excludedTiers = fn177.enabled

					if not excludedTiers then
						break
					end

					n = n + 1
					local areaName = length.areaName
					local missing = length.missing
					local coords = length.coords
					local str2 = v12
					v122 = { Title = "Auto Index" }
					local str3 = "Menuju: " .. areaName .. " (" .. #missing .. " ikan)"
					enabled = str2
					excludedTiers = str2.MakeNotify
					v122.Description = str3
					v122.Delay = 3
					excludedTiers(enabled, v122)
					str2 = n5
					excludedTiers = str2(coords, areaName)
					enabled = fn177.enabled

					if not enabled then
						break
					end

					if excludedTiers then
						task.wait(2)
						excludedTiers = fn177.enabled

						if not excludedTiers then
							break
						end

						local tbl2 = {}

						for excludedTiers, enabled in ipairs(missing) do
							table.insert(tbl2, enabled)
						end

						while true do
							excludedTiers = #tbl2
							excludedTiers = excludedTiers > 0

							if not excludedTiers then
								break
							end

							excludedTiers = fn177.enabled

							if not excludedTiers then
								break
							end

							enabled = ReplicatedStorage.Packages
							enabled = enabled.Replion
							excludedTiers = require(enabled)
							excludedTiers = excludedTiers.Client
							local replion = excludedTiers:GetReplion("Data")

							if replion then
								local tbl3 = replion:Get("CaughtFishMastery")

								if not tbl3 then
									tbl3 = {}
								end

								enabled = {}

								for str2, coords in ipairs(tbl2) do
									excludedTiers = tbl3[coords]

									if not excludedTiers then
										table.insert(enabled, coords)
									end
								end

								tbl2 = enabled
							end

							excludedTiers = #tbl2

							if not (0 >= excludedTiers) then
								str2 = length2 .. ")"
								v122 = "/" .. str2
								v122 = n .. v122
								enabled = " (" .. v122
								enabled = areaName .. enabled
								enabled = "Fishing at " .. enabled
								str2 = table.concat(tbl2, ", ")
								excludedTiers = "Sisa: " .. str2
								v122 = v15
								v122(enabled, excludedTiers)
								task.wait(3)
							end
						end

						excludedTiers = #tbl2

						if excludedTiers == 0 then
							str2 = v12
							v122 = { Title = "Auto Index" }
							missing = areaName .. " complete!"
							coords = "Area " .. missing
							enabled = str2
							excludedTiers = str2.MakeNotify
							v122.Description = coords
							v122.Delay = 3
							excludedTiers(enabled, v122)
						end

						task.wait(1)
					else
						str2 = v12
						v122 = { Title = "Auto Index" }
						missing = areaName .. ", skip area ini."
						coords = "Gagal sampai ke " .. missing
						enabled = str2
						excludedTiers = str2.MakeNotify
						v122.Description = coords
						v122.Delay = 4
						excludedTiers(enabled, v122)
					end
				end

				str = fn177.enabled

				if not str then
					str = v15
					str("Status", "Idle")

					return
				end

				str = v17
				enabled = str()
				str = #v

				if 0 >= str then
					str = ""
				else
					length = table.concat(v, ", ")
					str = "\nSisa yang tidak bisa didatangi: " .. length
				end

				str = "Semua area sudah dikunjungi." .. str
				str = enabled .. str
				length = v15
				length("Done!", str)
				excludedTiers = v12

				tbl = {
					Title = "Auto Index",
					Description = "Auto Complete Fish Index selesai!",
					Delay = 4,
				}

				excludedTiers:MakeNotify(tbl)
				fn177.enabled = false
			end)

			v1.thread = thread

			return
		end
	elseif enabled then
		v1 = fn177

		thread = task.spawn(function(...)
			local v122, enabled
			local str = v15
			str("Scanning...", "Mengecek index yang belum lengkap...")
			str = fn177
			local excludedTiers = str.excludedTiers
			str = dataModel12
			local length, tbl = str(excludedTiers)
			local v = tbl

			if #length == 0 then
				str = v17
				v122 = str()
				length = #tbl
				length = length > 0

				if length then
					length = table.concat(tbl, ", ")
					str = "Sisa yang tidak bisa didatangi: " .. length
				else
					str = "Semua ikan untuk misi sudah ke-index!"
				end

				str = v122 .. str
				length = v15
				length("Complete!", str)
				excludedTiers = v12

				tbl = {
					Title = "Auto Index",
					Description = "Semua fish index sudah lengkap!",
					Delay = 4,
				}

				excludedTiers:MakeNotify(tbl)
				fn177.enabled = false

				return
			end

			local length2 = #length
			str, length, tbl = ipairs(length)
			local n = 0

			for str, length in str, length, tbl do
				excludedTiers = fn177.enabled

				if not excludedTiers then
					break
				end

				n = n + 1
				local areaName = length.areaName
				local missing = length.missing
				local coords = length.coords
				local str2 = v12
				v122 = { Title = "Auto Index" }
				local str3 = "Menuju: " .. areaName .. " (" .. #missing .. " ikan)"
				enabled = str2
				excludedTiers = str2.MakeNotify
				v122.Description = str3
				v122.Delay = 3
				excludedTiers(enabled, v122)
				str2 = n5
				excludedTiers = str2(coords, areaName)
				enabled = fn177.enabled

				if not enabled then
					break
				end

				if excludedTiers then
					task.wait(2)
					excludedTiers = fn177.enabled

					if not excludedTiers then
						break
					end

					local tbl2 = {}

					for excludedTiers, enabled in ipairs(missing) do
						table.insert(tbl2, enabled)
					end

					while true do
						excludedTiers = #tbl2
						excludedTiers = excludedTiers > 0

						if not excludedTiers then
							break
						end

						excludedTiers = fn177.enabled

						if not excludedTiers then
							break
						end

						enabled = ReplicatedStorage.Packages
						enabled = enabled.Replion
						excludedTiers = require(enabled)
						excludedTiers = excludedTiers.Client
						local replion = excludedTiers:GetReplion("Data")

						if replion then
							local tbl3 = replion:Get("CaughtFishMastery")

							if not tbl3 then
								tbl3 = {}
							end

							enabled = {}

							for str2, coords in ipairs(tbl2) do
								excludedTiers = tbl3[coords]

								if not excludedTiers then
									table.insert(enabled, coords)
								end
							end

							tbl2 = enabled
						end

						excludedTiers = #tbl2

						if not (0 >= excludedTiers) then
							str2 = length2 .. ")"
							v122 = "/" .. str2
							v122 = n .. v122
							enabled = " (" .. v122
							enabled = areaName .. enabled
							enabled = "Fishing at " .. enabled
							str2 = table.concat(tbl2, ", ")
							excludedTiers = "Sisa: " .. str2
							v122 = v15
							v122(enabled, excludedTiers)
							task.wait(3)
						end
					end

					excludedTiers = #tbl2

					if excludedTiers == 0 then
						str2 = v12
						v122 = { Title = "Auto Index" }
						missing = areaName .. " complete!"
						coords = "Area " .. missing
						enabled = str2
						excludedTiers = str2.MakeNotify
						v122.Description = coords
						v122.Delay = 3
						excludedTiers(enabled, v122)
					end

					task.wait(1)
				else
					str2 = v12
					v122 = { Title = "Auto Index" }
					missing = areaName .. ", skip area ini."
					coords = "Gagal sampai ke " .. missing
					enabled = str2
					excludedTiers = str2.MakeNotify
					v122.Description = coords
					v122.Delay = 4
					excludedTiers(enabled, v122)
				end
			end

			str = fn177.enabled

			if not str then
				str = v15
				str("Status", "Idle")

				return
			end

			str = v17
			enabled = str()
			str = #v

			if 0 >= str then
				str = ""
			else
				length = table.concat(v, ", ")
				str = "\nSisa yang tidak bisa didatangi: " .. length
			end

			str = "Semua area sudah dikunjungi." .. str
			str = enabled .. str
			length = v15
			length("Done!", str)
			excludedTiers = v12

			tbl = {
				Title = "Auto Index",
				Description = "Auto Complete Fish Index selesai!",
				Delay = 4,
			}

			excludedTiers:MakeNotify(tbl)
			fn177.enabled = false
		end)

		v1.thread = thread

		return
	end

	v15("Status", "Idle")
end

dataModel3 = v88
dataModel2 = v88.AddToggle
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel4 = { Title = "Scan Missing Now" }

dataModel6 = function(...)
	task.spawn(function(...)
		local str, v9
		local length = v15
		length("Scanning...", "Mengecek index...")
		local excludedTiers = fn177.excludedTiers
		local packed = dataModel12
		length, str = packed(excludedTiers)
		local v = length
		local v2 = str
		length = #length

		if length == 0 then
			length = #str

			if length == 0 then
				length = v17
				length = length()
				length = length .. "Semua ikan untuk misi sudah ke-index!"
				str = v15
				str("Complete!", length)
				excludedTiers = v12

				excludedTiers:MakeNotify({
					Title = "Auto Index",
					Description = "Semua ikan untuk misi sudah lengkap!",
					Delay = 3,
				})

				return
			end
		end

		local tbl = {}
		length, str, packed = ipairs(v)
		local n = 0

		for length, str in length, str, packed do
			excludedTiers = str.missing
			excludedTiers = #excludedTiers
			n = n + excludedTiers
			v9 = "%s (%d): %s"
			excludedTiers = ("%s (%d): %s").format
			local v3 = excludedTiers
			excludedTiers = str.missing
			local areaName = str.areaName
			local length2 = #excludedTiers
			excludedTiers = table.pack(v3(v9, areaName, length2, table.concat(str.missing, ", ")))
			table.insert(tbl, table.unpack(excludedTiers, 1, excludedTiers.n))
		end

		length = #v2

		if not (0 >= length) then
			local length3 = #v2
			str = "Tidak bisa didatangi (%d): %s"
			length = ("Tidak bisa didatangi (%d): %s").format
			packed = table.pack(table.concat(v2, ", "))
			excludedTiers = table.pack(length(str, length3, table.unpack(packed, 1, packed.n)))
			table.insert(tbl, table.unpack(excludedTiers, 1, excludedTiers.n))
		end

		str = #v2
		str = n + str .. " ikan"
		v9 = "Kurang " .. str
		length = v17
		local v4 = length()
		length = table.concat(tbl, "\n")
		length = v4 .. length
		str = v15
		str(v9, length)
		excludedTiers = v12
		packed = { Title = "Auto Index" }
		v9 = " ikan belum di-index di " .. #v .. " area."
		v9 = n .. v9
		str = excludedTiers
		length = excludedTiers.MakeNotify
		packed.Description = v9
		packed.Delay = 4
		length(str, packed)
	end)
end

dataModel3 = v88
dataModel2 = v88.AddButton
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel2 = v88
local v89 = tbl34:AddSection("Join Treasure Hunt Server", false)

dataModel4 = {
	enabled = false,
	thread = nil,
	lastJobId = nil,
	scanning = false,
}

dataModel3 = {}
dataModel4.triedJobs = dataModel3
dataModel3 = {}
dataModel4.cooldowns = dataModel3
dataModel5 = 120
dataModel6 = 60
thread = 30

str = function(...)
	local v1
	local ok, result = pcall(function(...)
		local packages = ReplicatedStorage.Packages
		packages = packages.Replion
		local v = require(packages)

		return v.Client:WaitReplion("ServerBrowser")
	end)

	if ok then
		if result then
			return result
		end
	end

	return v1
end

dataModel7 = function(arg, arg2)
	local cooldowns = dataModel4.cooldowns
	local now = tick()
	cooldowns[arg] = now + arg2
end

dataModel8 = function(arg)
	local v = dataModel4.cooldowns[arg]

	if not v then
		return false
	end

	local now = tick()

	if v > now then
		return true
	end

	dataModel4.cooldowns[arg] = nil

	return false
end

fn177 = fn112

dataModel9 = function(...)
	local tbl = str
	tbl = tbl()

	if not tbl then
		tbl = {}

		return tbl
	end

	local data = tbl.Data

	if data then
		tbl = tbl.Data
		data = tbl.Servers

		if data then
			local _key1, jobId2, fn257
			local maxPlayers = Players.MaxPlayers
			local tbl2 = {}
			local jobId = data
			tbl, jobId, fn257 = pairs(data)
			local n = 0
			local n2 = 0

			for tbl, jobId in tbl, jobId, fn257 do
				jobId2 = game.JobId

				if tbl ~= jobId2 then
					jobId2 = jobId.Events

					if jobId2 then
						jobId2 = fn177
						local v = jobId2(jobId)

						if maxPlayers > v then
							jobId2 = dataModel8
							jobId2 = jobId2(tbl)

							if jobId2 then
								n2 = n2 + 1
							else
								for jobId2, data in ipairs(jobId.Events) do
									if data == "Treasure Hunt" then
										break
									end
								end
							end
						else
							n = n + 1
							jobId2 = dataModel8
							jobId2 = jobId2(tbl)

							if not jobId2 then
								jobId2 = dataModel7
								jobId2(tbl, 60)
							end
						end
					end
				end
			end

			jobId = 419268804

			fn257 = function(arg, arg2)
				if arg.players ~= arg2.players then
					return arg.players < arg2.players
				end

				return arg.ping < arg2.ping
			end

			jobId2 = _key1
			jobId2 = bit32.bxor(419268804, jobId2 - 3121132300)
			jobId = jobId2
			table.sort(tbl2, fn257)

			return tbl2, n2, n
		end
	end

	tbl = {}

	return tbl
end

v15 = function(arg)
	local ok = pcall(function(...)
		local TeleportService = game:GetService("TeleportService")
		fn140(true)
		TeleportService:TeleportToPlaceInstance(game.PlaceId, arg, localPlayer)
	end)

	return ok
end

dataModel10 = function(...)
	local ok, result = pcall(function(...)
		local jobId = str
		jobId = jobId()

		if not jobId then
			return false
		end

		local data = jobId.Data

		if data then
			jobId = jobId.Data
			data = jobId.Servers

			if data then
				jobId = game.JobId
				jobId = data[jobId]

				if not jobId then
					return false
				end

				data = jobId.Events

				if not data then
					return false
				end

				for jobId, data in ipairs(jobId.Events) do
					if data == "Treasure Hunt" then
						return true
					end
				end

				return false
			end
		end

		return false
	end)

	if ok then
		return result
	end

	return ok
end

dataModel11 = function(list)
	local length = #list

	if length == 0 then
		return false
	end

	local flag = false
	local n = 0
	local length2 = #list

	for length, now in ipairs(list) do
		if dataModel4.enabled then
			local v = dataModel8(now.jobId)

			if v then
				n = n + 1
			else
				task.spawn(function(...)
					local enabled = flag

					if enabled then
						enabled = n
						n = enabled + 1

						return
					end

					enabled = dataModel4.enabled

					if not enabled then
						enabled = n
						n = enabled + 1

						return
					end

					enabled = now.jobId:sub(1, 8)
					local str = enabled .. "..."
					enabled = now.players
					local str2 = "/" .. now.max .. " | ping " .. now.ping .. "ms"
					local str3 = enabled .. str2
					enabled = now.jobId
					str2 = v15
					local v = str2(enabled)

					if v then
						enabled = flag

						if enabled then
							enabled = now.jobId
							dataModel7(enabled, 120)
							enabled = flag

							if not enabled then
								local tbl = { Title = "Treasure Hunt" }
								local str4 = "Failed \226\134\146 " .. str
								str2 = v12
								enabled = v12.MakeNotify
								tbl.Description = str4
								tbl.Delay = 2
								enabled(str2, tbl)
							end
						else
							flag = true
							enabled = dataModel4
							enabled.lastJobId = now.jobId
							local tbl2 = { Title = "Treasure Hunt" }
							local str5 = "Joining \226\134\146 " .. str .. " | " .. str3
							str2 = v12
							enabled = v12.MakeNotify
							tbl2.Description = str5
							tbl2.Delay = 3
							enabled(str2, tbl2)
						end
					end

					enabled = n
					n = enabled + 1
				end)

				task.wait(0.1)
			end
		else
			n = n + 1
		end
	end

	length = tick()

	if not (n >= length2) then
		while true do
			local now = tick()

			if now - length >= 10 then
				break
			end

			task.wait(0.2)

			if n >= length2 then
				break
			end
		end
	end

	return flag
end

fn178 = function(...)
	if dataModel4.thread then
		local v
		pcall(task.cancel, dataModel4.thread)
		dataModel4.thread = v
	end

	local v2 = dataModel4

	local thread = task.spawn(function(...)
		while true do
			local enabled = dataModel4.enabled

			if not enabled then
				break
			end

			enabled = dataModel10
			enabled = enabled()

			if enabled then
				v12:MakeNotify({
					Title = "Treasure Hunt",
					Description = "Already on a Treasure Hunt server!",
					Delay = 3,
				})

				while true do
					enabled = dataModel4.enabled

					if not enabled then
						break
					end

					task.wait(5)
					enabled = dataModel10
					enabled = enabled()

					if not enabled then
						break
					end
				end

				dataModel4.cooldowns = {}
			else
				local _key0
				dataModel4.scanning = true
				local tbl = {}
				local n = 0
				local n2 = 0
				local n3 = 191987278

				local function fn286(...)
					local v, v2, v3 = dataModel9()
					tbl = v
					n = v2
					n2 = v3
				end

				n3 = bit32.bxor(191987278, bit32.bor(_key0 - 4248914890, 0))
				pcall(fn286)
				dataModel4.scanning = false

				v12:MakeNotify({
					Title = "Treasure Hunt",
					Description = "No Treasure Hunt server found. Rescanning in 5s...",
					Delay = 3,
				})

				enabled = 0

				while true do
					fn286 = dataModel4.enabled

					if not fn286 then
						break
					end

					task.wait(1)
					enabled = enabled + 1
				end
			end
		end
	end)

	v2.thread = thread
end

addToggle3 = v89
addParagraph = v89.AddToggle
dataModel2 = addParagraph
tbl37 = { Title = "Enable Auto Join Treasure Hunt", Default = false, NoSave = true }

v17 = function(enabled)
	dataModel4.enabled = enabled

	if enabled then
		dataModel4.cooldowns = {}
		fn178()

		return
	end

	if dataModel4.thread then
		pcall(task.cancel, dataModel4.thread)
		dataModel4.thread = nil
	end

	dataModel4.cooldowns = {}
end

tbl37.Callback = v17
addParagraph = addParagraph(addToggle3, tbl37)
v17 = { Title = "Scan Now" }

n5 = function(...)
	local scanning = dataModel4.scanning

	if scanning then
		v12:MakeNotify({ Title = "Treasure Hunt", Description = "Sedang scanning...", Delay = 2 })

		return
	end

	dataModel4.scanning = true

	local function fn258(...)
		local _key0
		local tbl = {}
		local n = 0
		local n2 = 0
		local n3 = 251281085

		local function fn287(...)
			local v, v2, v3 = dataModel9()
			tbl = v
			n = v2
			n2 = v3
		end

		n3 = bit32.bxor(251281085, bit32.bor(_key0 + 1825159174, 0))
		pcall(fn287)
		dataModel4.scanning = false

		v12:MakeNotify({
			Title = "Treasure Hunt",
			Description = "No available Treasure Hunt server found.",
			Delay = 3,
		})
	end

	task.spawn(fn258)
end

dataModel3 = v89
dataModel2 = v89.AddButton
v17.Callback = n5
dataModel2(dataModel3, v17)
v17 = { Title = "Teleport Now" }

n5 = function(...)
	local lastJobId = dataModel4.lastJobId

	if not lastJobId then
		v12:MakeNotify({
			Title = "Treasure Hunt",
			Description = "Belum ada server. Scan dulu!",
			Delay = 3,
		})

		return
	end

	local tbl = { Title = "Treasure Hunt" }
	local str = "Teleporting to: " .. dataModel4.lastJobId
	local v = v12
	lastJobId = v12.MakeNotify
	tbl.Description = str
	tbl.Delay = 3
	lastJobId(v, tbl)
	lastJobId = dataModel4.lastJobId
	v = v15
	v(lastJobId)
end

dataModel3 = v89
dataModel2 = v89.AddButton
v17.Callback = n5
dataModel2(dataModel3, v17)
v17 = { Title = "Reset Cooldowns" }

n5 = function(...)
	dataModel4.cooldowns = {}

	v12:MakeNotify({
		Title = "Treasure Hunt",
		Description = "Semua cooldown di-reset!",
		Delay = 2,
	})
end

dataModel3 = v89
dataModel2 = v89.AddButton
v17.Callback = n5
dataModel2(dataModel3, v17)
dataModel2 = task.spawn

dataModel3 = function(...)
	task.wait(8)
	local genv = getgenv()

	if genv.__autoTreasureJoin then
		local v
		local genv2 = getgenv()
		genv2.__autoTreasureJoin = v

		if addParagraph then
			v = addParagraph
			v:SetValue(true)

			return
		end
	end
end

task.spawn(dataModel3)
dataModel4 = { run = 0, busy = false }
dataModel2 = v89
local v90 = tbl34:AddSection("Treasure Hunt", false)
dataModel5 = fn113
dataModel2 = bit32.bxor(n21, 451255036)
dataModel6 = dataModel2

thread = function(cFrame)
	local v = fn142()

	if not v then
		return
	end

	v.Anchored = false
	v.CFrame = cFrame
	v.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	v.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end

str = { Title = "Teleport Now" }
dataModel7 = bit32.bxor(dataModel, 287340700)
dataModel7 = bit32.bxor(dataModel6, dataModel7)
dataModel6 = dataModel7

dataModel8 = function(...)
	local v3
	local cf = dataModel5
	local v, v2 = cf()

	if not v2 then
		local tbl = {
			Title = "Treasure Hunt",
			Description = "Sunken Wreckage tidak ditemukan!",
			Delay = 2,
		}

		return v12:MakeNotify(tbl)
	end

	if v then
		local pivot = v:GetPivot()
		cf = CFrame.new(0, 3, 3)
		v3 = pivot * cf
	else
		cf = v2:GetPivot()
		v3 = cf + Vector3.new(0, 5, 0)
	end

	cf = thread
	cf(v3)
end

dataModel3 = v90
dataModel2 = v90.AddButton
str.Callback = dataModel8
dataModel2(dataModel3, str)
str = { Title = "Auto Treasure Hunt", Default = false }

dataModel8 = function(arg)
	local _key0
	local v = dataModel4
	v.run = v.run + 1

	if not arg then
		return
	end

	local run = dataModel4.run
	local n = 351402953

	local function fn259(arg)
		return bit32.bxor(arg, 87356643), dataModel4.run == run
	end

	while dataModel4.busy do
		task.wait(0.1)
	end

	local n2 = _key0
	n2 = bit32.bxor(351402953, n2 - 1406043595)
	n = n2
	dataModel4.busy = true

	while true do
		local cf
		local v4, v5 = fn259(522966861)

		if not v5 then
			break
		end

		local now = os.clock()

		while true do
			cf = dataModel5()

			if not cf then
				break
			end

			local v6, v7 = fn259(522966861)

			if not v7 then
				break
			end

			local now2 = os.clock()
			cf = now2 - now < 60

			if not cf then
				break
			end

			cf = flag2

			if flag2 then
				if cf then
					task.wait(1)
				end
			else
				cf = _G.AutoMineActive
			end

			cf = _G.OrbThrowing

			if not cf then
				break
			end

			task.wait(1)
		end

		local v8 = dataModel5()
		n2 = fn142()
		local v9, v10 = fn259(522966861)

		if v10 then
			if v8 then
				if n2 then
					local cFrame = n2.CFrame
					local v11 = fn135()

					if v11 then
						tonumber(v11:Get("EquippedOxygenTankId"))
					end

					_G.SetTreasureBusy(true)
					cf = 0
					n2 = 99
					now = 1

					for i = cf, n2, now do
						local v12, v13 = fn259(522966861)

						if not v13 then
							break
						end

						if not v8.Parent then
							break
						end

						local attr = v8:GetAttribute("Opened")

						if attr then
							break
						end

						local pivot = v8:GetPivot()
						cf = CFrame.new(0, 3, 3)
						thread(pivot * cf)
						local proximityPrompt = v8:FindFirstChildWhichIsA("ProximityPrompt", true)

						if i % 5 == 2 then
							if proximityPrompt then
								pcall(fireproximityprompt, proximityPrompt)
							end
						end

						task.wait(0.1)
					end

					thread(cFrame)
					task.wait(1)
					_G.SetTreasureBusy(false)
					n2 = os.clock()

					while true do
						local v14, v15 = fn259(522966861)

						if not v15 then
							break
						end

						local v16 = dataModel5()

						if v16 ~= v8 then
							break
						end

						local now3 = os.clock()

						if not (now3 - n2 < 60) then
							break
						end

						task.wait(1)
					end
				end
			end
		end

		task.wait(1)
	end

	dataModel4.busy = false
end

dataModel3 = v90
dataModel2 = v90.AddToggle
str.Callback = dataModel8
dataModel2(dataModel3, str)
dataModel2 = addParagraph
addParagraph = tbl34:AddSection("Mining Crystal")
dataModel4 = { enabled = false, loopThread = nil, savedPos = nil }

dataModel5 = {
	Title = "Note",
	Content = "Untuk menggunakan fitur ini harus berada di Crystal Depths!",
}

addParagraph:AddParagraph(dataModel5)
dataModel5 = { Title = "Enable Auto Mine Crystal", Default = false, NoSave = true }

thread = function(arg)
	local v1, v2
	if arg then
		local _key1
		dataModel4.enabled = true
		v1 = dataModel4
		v2 = 436024124

		local function fn260(...)
			local _key0
			local function fn288(arg)
				local v = fn135()

				if v then
					return 506925117, v
				end

				local v4 = fn136()

				if not v4 then
					return 506925117, nil
				end

				local n = 37055950

				local function fn320(...)
					local v = v4

					return v.Client:WaitReplion("Data")
				end

				n = bit32.bxor(37055950, bit32.bxor(arg, 419535100))
				local ok, result = pcall(fn320)

				if ok then
					if result then
						return 506925117, result
					end
				end

				return 506925117, nil
			end

			local function fn289(arg)
				local character = localPlayer.Character

				if not character then
					local n = bit32.bxor(arg, 498306766)

					return false, n
				end

				for n, item in ipairs(character:GetChildren()) do
					local isMatch = item:IsA("Tool")

					if isMatch then
						local v = item.Name:lower()
						local v2 = v:find("pick")

						if v2 then
							return true, 2002128
						elseif item.Name == "Pickaxe" then
							return true, 2002128
						end
					end
				end

				return false, 2002128
			end

			local function fn290(arg, arg3)
				local v2
				if not arg3 then
					return false
				end

				local n = 451318089

				local function fn321(...)
					local tbl = {}
					local v = arg3
					tbl[1] = "Inventory"
					tbl[2] = "Gears"
					local v22 = v:Get(tbl)
					local tbl2 = v22

					if not v22 then
						tbl2 = {}
					end

					for k, v22 in pairs(tbl2) do
						if v22.Id == 20220 then
							k = v22.UUID
							v2 = k

							return
						end
					end
				end

				n = bit32.bxor(451318089, bit32.bxor(arg, 183710862))
				pcall(fn321)

				if not v2 then
					fn321 = 336577888

					local function fn322(...)
						local tbl = {}
						local v = arg3
						tbl[1] = "Inventory"
						tbl[2] = "Items"
						local v22 = v:Get(tbl)
						local tbl2 = v22

						if not v22 then
							tbl2 = {}
						end

						for k, v22 in pairs(tbl2) do
							if v22.Id == 20220 then
								k = v22.UUID
								v2 = k

								return
							end
						end
					end

					fn321 = 243029526
					pcall(fn322)
				end

				return false
			end

			local function fn291(arg, arg2)
				local v, v2 = fn289(bit32.bxor(arg, 210454036))

				if v then
					return true
				end

				return fn290(bit32.bxor(v2, 253795502), arg2)
			end

			local function fn292(arg, cFrame)
				local character = localPlayer.Character

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart then
						local stepped = humanoidRootPart.Position
						local position = cFrame.Position
						stepped = (stepped - position).Magnitude
						local n = stepped / 40

						if not (n >= 0.1) then
							n = 0.1
						end

						local linear = Enum.EasingStyle.Linear
						local tweenInfo = TweenInfo.new(n, Enum.EasingStyle.Linear)
						local TweenService = game:GetService("TweenService")
						local tbl = { CFrame = cFrame }
						position = TweenService
						stepped = TweenService.Create
						linear = position
						local v = stepped(position, humanoidRootPart, tweenInfo, tbl)
						local bodyVelocity = Instance.new("BodyVelocity")
						bodyVelocity.Velocity = Vector3.new(0, 0, 0)
						bodyVelocity.MaxForce = Vector3.new(8999999488, 8999999488, 8999999488)
						bodyVelocity.Parent = humanoidRootPart
						local RunService = game:GetService("RunService")
						stepped = RunService.Stepped
						linear = 378231374
						position = bit32.bxor(arg, 376489734)
						position = bit32.bxor(378231374, position)

						local function fn323(...)
							local v = character

							if not v then
								return
							end

							for v, item in ipairs(character:GetDescendants()) do
								local isMatch = item:IsA("BasePart")

								if isMatch then
									item.CanCollide = false
								end
							end
						end

						linear = position
						local conn = stepped:Connect(fn323)
						v:Play()
						v.Completed:Wait()

						if conn then
							conn:Disconnect()
						end

						bodyVelocity:Destroy()
						humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						humanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

						return true
					end
				end

				return false
			end

			local function fn293(packed, arg)
				packed = table.pack(CFrame.new(packed + Vector3.new(0, 4, 0)))

				return fn292(bit32.bxor(arg, 134369752), table.unpack(packed, 1, packed.n))
			end

			local humanoidRootPart3 = 509701375

			local function fn294(arg)
				if not dataModel4.savedPos then
					return
				end

				fn292(bit32.bxor(arg, 490442434), dataModel4.savedPos)
			end

			local n = 27495374

			local function fn295(arg, arg2)
				local flag = false
				local onClientEvent = dataModel13.RE_PickaxeMining.OnClientEvent
				local n4 = 69651844
				local n2 = bit32.bor(arg2, 0)

				local function fn324(...)
					flag = true
				end

				n4 = bit32.bxor(69651844, bit32.bor(arg + (22049855 + bit32.band(4294967294 * bit32.band(22049855, arg), 4294967295)) + (286724422 + (bit32.band(286724422 * n2, 4294967295) + bit32.band(286724422 * bit32.bnot(n2), 4294967295))), 0))
				onClientEvent:Connect(fn324)
				local n3 = 0

				while true do
					task.wait(0.2)
					n3 = n3 + 0.2
				end
			end

			local n2 = 158681524

			local function fn296(arg)
				local v3
				local character = localPlayer.Character

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart then
						local position = humanoidRootPart.Position

						if position then
							v3 = position
						else
							v3 = Vector3.new(0, 0, 0)
						end

						local tbl = {}
						local tbl2 = {}
						character = table.pack(CollectionService:GetTagged("GlowingCrystal"))

						for position, character in ipairs(table.unpack(character, 1, character.n)) do
							local proximityPrompt = character:FindFirstChildOfClass("ProximityPrompt")

							if proximityPrompt then
								if proximityPrompt.Enabled then
									local tbl3 = { part = character, prompt = proximityPrompt }
									table.insert(tbl, tbl3)
									tbl2[character] = true
								end
							end
						end

						character = 486917630

						local function fn325(...)
							local islands = workspace:FindFirstChild("Islands")

							if not islands then
								return
							end

							islands = table.pack(islands:GetChildren())

							for _, item in ipairs(table.unpack(islands, 1, islands.n)) do
								islands = item:FindFirstChild("Crystals")

								if islands then
									for islands, item2 in ipairs(islands:GetDescendants()) do
										local isMatch = item2:IsA("ProximityPrompt")

										if isMatch then
											if item2.Enabled then
												local parent = item2.Parent

												if parent then
													local isMatch2 = parent:IsA("BasePart")

													if isMatch2 then
														if not tbl2[parent] then
															local tbl3 = { part = parent, prompt = item2 }
															table.insert(tbl, tbl3)
															tbl2[parent] = true
														end
													end
												end
											end
										end
									end
								end
							end
						end

						character = 409020754
						pcall(fn325)
						fn325 = 247977847

						local function fn326(arg, arg2)
							return (arg.part.Position - v3).Magnitude < (arg2.part.Position - v3).Magnitude
						end

						fn325 = bit32.bxor(247977847, bit32.bxor(arg, 497662011))
						table.sort(tbl, fn326)

						return tbl
					end

					v3 = Vector3.new(0, 0, 0)
				else
					v3 = Vector3.new(0, 0, 0)
				end
			end

			local humanoidRootPart = _key0
			humanoidRootPart = bit32.bxor(509701375, humanoidRootPart - 664758341)
			humanoidRootPart3 = humanoidRootPart
			humanoidRootPart = localPlayer
			local humanoidRootPart2 = humanoidRootPart.Character
			n2 = 381207716

			if humanoidRootPart2 then
				humanoidRootPart = humanoidRootPart2:FindFirstChild("HumanoidRootPart")
				humanoidRootPart2 = humanoidRootPart
				n = 107049726

				if humanoidRootPart then
					humanoidRootPart = dataModel4
					local cFrame = humanoidRootPart2.CFrame
					humanoidRootPart.savedPos = cFrame
				end
			end

			while true do
				local v
				humanoidRootPart = dataModel4.enabled

				if not humanoidRootPart then
					break
				end

				task.wait(0.5)
				humanoidRootPart2, v = fn288(229898252)

				if v then
					local enabled
					local v4 = fn296(281924161)
					humanoidRootPart = #v4

					if humanoidRootPart ~= 0 then
						humanoidRootPart = _G.SetMining
						humanoidRootPart(true)
						flag2 = true
						enabled = fn291(287720458, v)

						if not enabled then
							break
						end

						task.wait(0.5)

						for humanoidRootPart, item in ipairs(v4) do
							enabled = dataModel4.enabled

							if not enabled then
								break
							end

							local prompt = item.prompt
							enabled = item.part

							if prompt then
								humanoidRootPart2 = prompt.Parent
								humanoidRootPart2 = not humanoidRootPart2

								if not humanoidRootPart2 then
									humanoidRootPart2 = prompt.Enabled

									if humanoidRootPart2 then
										enabled = enabled.Position
										fn293(enabled, 162054829)
										task.wait(0.5)
										enabled = dataModel4.enabled

										if not enabled then
											break
										end

										enabled = prompt.Parent
										enabled = not enabled

										if not enabled then
											enabled = prompt.Enabled

											if enabled then
												enabled = fn291(287720458, v)

												if not enabled then
													break
												end

												task.wait(0.3)
												local n3 = 1
												local n4 = 15
												local n5 = 1

												for enabled = n3, n4, n5 do
													enabled = dataModel4.enabled

													if not enabled then
														break
													end

													enabled = prompt.Parent
													enabled = not enabled

													if enabled then
														break
													end

													enabled = prompt.Enabled

													if not enabled then
														break
													end

													enabled = fn291(287720458, v)

													if enabled then
														task.wait(0.2)

														humanoidRootPart2 = function(...)
															fireproximityprompt(prompt, 0)
														end

														pcall(humanoidRootPart2)
														enabled = prompt.HoldDuration
														local n6 = enabled + 0.5
														humanoidRootPart2 = 0

														while true do
															n3 = humanoidRootPart2 < n6

															if not n3 then
																break
															end

															n3 = dataModel4.enabled

															if not n3 then
																break
															end

															task.wait(0.3)
															humanoidRootPart2 = humanoidRootPart2 + 0.3
															n3 = fn289(497877534)

															if not n3 then
																local _key1
																fn291(287720458, v)
																task.wait(0.2)
																n4 = 238202887

																n5 = function(...)
																	fireproximityprompt(prompt, 0)
																end

																n4 = bit32.bxor(238202887, _key1 - 2075550092)
																pcall(n5)
															end
														end

														n4 = 441394985
														n3 = fn295(441394985, 3)

														if n3 then
															break
														end

														task.wait(1)
													else
														task.wait(1)
													end
												end

												enabled = tick()

												while true do
													humanoidRootPart2 = prompt.Parent

													if not humanoidRootPart2 then
														break
													end

													humanoidRootPart2 = prompt.Enabled

													if not humanoidRootPart2 then
														break
													end

													n3 = tick()
													humanoidRootPart2 = n3 - enabled < 5

													if not humanoidRootPart2 then
														break
													end

													task.wait(0.3)
												end

												n4 = v12
												n3 = { Title = "Auto Mine" }
												n5 = "Crystal " .. humanoidRootPart .. "/" .. #v4 .. " selesai!"
												humanoidRootPart2 = n4
												enabled = n4.MakeNotify
												n3.Description = n5
												n3.Delay = 2
												enabled(humanoidRootPart2, n3)
												enabled = #v4

												if not (humanoidRootPart >= enabled) then
													enabled = dataModel4.enabled

													if enabled then
														task.wait(3)
													end
												end
											end
										end
									end
								end
							end
						end

						humanoidRootPart = _G.SetMining
						humanoidRootPart(false)
						flag2 = false
						humanoidRootPart = dataModel4.enabled

						if humanoidRootPart then
							enabled = v12

							enabled:MakeNotify({
								Title = "Auto Mine",
								Description = "Semua crystal selesai! Menunggu respawn...",
								Delay = 3,
							})

							fn294(479272375)
						end
					else
						fn294(479272375)
						enabled = v12

						enabled:MakeNotify({
							Title = "Auto Mine",
							Description = "Tidak ada crystal, menunggu respawn...",
							Delay = 3,
						})

						while true do
							humanoidRootPart = dataModel4.enabled

							if not humanoidRootPart then
								break
							end

							task.wait(5)
							humanoidRootPart = fn296(281924161)
							humanoidRootPart = #humanoidRootPart

							if not (0 >= humanoidRootPart) then
								break
							end
						end
					end
				else
					task.wait(2)
				end
			end

			humanoidRootPart = _G.SetMining
			humanoidRootPart(false)
			flag2 = false
		end

		v2 = bit32.bxor(436024124, _key1 - 3515509918)
		local thread = task.spawn(fn260)
		v1.loopThread = thread
		v12:MakeNotify({ Title = "Auto Mine", Description = "Auto Mine Crystal aktif!", Delay = 2 })

		return
	end

	dataModel4.enabled = false
	v1 = _G.SetMining
	v1(false)
	flag2 = false
	v1 = dataModel4.loopThread

	if v1 then
		pcall(task.cancel, dataModel4.loopThread)
		dataModel4.loopThread = nil
	end

	v2 = v12

	v2:MakeNotify({
		Title = "Auto Mine",
		Description = "Auto Mine Crystal dihentikan.",
		Delay = 2,
	})
end

dataModel3 = addParagraph
dataModel2 = addParagraph.AddToggle
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel2 = addParagraph
addParagraph = tbl34:AddSection("Mining Veilshard")
dataModel4 = { enabled = false, loopThread = nil, savedPos = nil }

dataModel5 = {
	Title = "Note",
	Content = "Otomatis mining Veilshard di Lava Basin.\nCrystal terdeteksi via ProximityPrompt.\nPickaxe di-equip otomatis saat mulai mining tiap crystal.",
}

addParagraph:AddParagraph(dataModel5)
dataModel5 = { Title = "Enable Auto Mine Veilshard", Default = false, NoSave = true }

thread = function(arg)
	local _key1, v1, v2
	if arg then
		dataModel4.enabled = true
		v1 = dataModel4
		v2 = 41949747

		local function fn261(...)
			local _key0, _key1
			local function fn297(arg)
				local v = fn135()

				if v then
					return 31413486, v
				end

				local v4 = fn136()

				if not v4 then
					return 31413486, nil
				end

				local n = 104975272

				local function fn327(...)
					return v4.Client:WaitReplion("Data")
				end

				n = bit32.bxor(104975272, bit32.bxor(arg, 314471471))
				local ok, result = pcall(fn327)

				if ok then
					if result then
						return 31413486, result
					end
				end

				return 31413486, nil
			end

			local humanoidRootPart3 = 383192714

			local function fn298(arg)
				local character = localPlayer.Character

				if not character then
					local n = bit32.bxor(arg, 362585559)

					return n, false
				end

				for n, item in ipairs(character:GetChildren()) do
					local isMatch = item:IsA("Tool")

					if isMatch then
						local v = item.Name:lower()
						local v2 = v:find("pick")

						if v2 then
							return 305576009, true
						elseif item.Name == "Pickaxe" then
							return 305576009, true
						end
					end
				end

				return 305576009, false
			end

			local humanoidRootPart = _key0
			humanoidRootPart = bit32.bxor(humanoidRootPart, 665059151)
			humanoidRootPart = bit32.bxor(383192714, humanoidRootPart)

			local function fn299(arg, arg3)
				local v2
				if not arg3 then
					return false
				end

				local n = 237971581

				local function fn328(...)
					local tbl = {}
					local v = arg3
					tbl[1] = "Inventory"
					tbl[2] = "Gears"
					local v22 = v:Get(tbl)
					local tbl2 = v22

					if not v22 then
						tbl2 = {}
					end

					for k, v22 in pairs(tbl2) do
						if v22.Id == 20220 then
							k = v22.UUID
							v2 = k

							return
						end
					end
				end

				n = 22066386
				pcall(fn328)

				if not v2 then
					fn328 = 253750649

					local function fn329(...)
						local tbl = {}
						local v = arg3
						tbl[1] = "Inventory"
						tbl[2] = "Items"
						local v22 = v:Get(tbl)
						local tbl2 = v22

						if not v22 then
							tbl2 = {}
						end

						for k, v22 in pairs(tbl2) do
							if v22.Id == 20220 then
								k = v22.UUID
								v2 = k

								return
							end
						end
					end

					fn328 = 201640555
					pcall(fn329)
				end

				return false
			end

			humanoidRootPart3 = humanoidRootPart

			local function fn300(arg, arg2)
				local v, v2 = fn298(bit32.bxor(arg2, 356401152))

				if v2 then
					return true
				end

				return fn299(bit32.bxor(v, 143378933), arg)
			end

			local n = 344854186

			local function fn301(arg, cFrame)
				local character = localPlayer.Character

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
					local humanoidRootPart2 = humanoidRootPart

					if humanoidRootPart then
						local RunService = cFrame.Position
						RunService = (humanoidRootPart.Position - RunService).Magnitude / 40
						RunService = TweenInfo.new(math.max(RunService, 0.1), Enum.EasingStyle.Linear)
						local tweenInfo = RunService
						local TweenService = game:GetService("TweenService")
						local tbl = { CFrame = cFrame }
						humanoidRootPart = TweenService
						RunService = TweenService.Create
						local humanoidRootPart3 = humanoidRootPart
						local v = RunService(humanoidRootPart, humanoidRootPart2, tweenInfo, tbl)
						local bodyVelocity = Instance.new("BodyVelocity")
						bodyVelocity.Velocity = Vector3.new(0, 0, 0)
						bodyVelocity.MaxForce = Vector3.new(8999999488, 8999999488, 8999999488)
						bodyVelocity.Parent = humanoidRootPart2
						RunService = game:GetService("RunService")
						cFrame = RunService.Stepped
						humanoidRootPart3 = 473322765

						local function fn330(...)
							local v = character

							if not v then
								return
							end

							for v, item in ipairs(character:GetDescendants()) do
								local isMatch = item:IsA("BasePart")

								if isMatch then
									item.CanCollide = false
								end
							end
						end

						humanoidRootPart3 = bit32.bxor(473322765, bit32.bxor(arg, 373902686))
						RunService = cFrame:Connect(fn330)
						v:Play()
						humanoidRootPart = v.Completed
						humanoidRootPart:Wait()
						RunService:Disconnect()
						bodyVelocity:Destroy()
						humanoidRootPart2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
						humanoidRootPart2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)

						return true
					end
				end

				return false
			end

			n = 161362733

			local function fn302(arg, arg2)
				return fn301(bit32.bxor(arg2, 323944747), CFrame.new(arg + Vector3.new(0, 4, 0)))
			end

			local function fn303(arg)
				if not dataModel4.savedPos then
					return
				end

				fn301(bit32.bxor(arg, 153165952), dataModel4.savedPos)
			end

			local humanoidRootPart4 = 390454626

			local function fn304(arg, arg2)
				local flag = false
				local onClientEvent = dataModel13.RE_PickaxeMining.OnClientEvent
				local n = 268168180

				local function fn331(...)
					flag = true
				end

				n = bit32.bxor(268168180, bit32.bxor(arg2, 346802111))
				onClientEvent:Connect(fn331)
				local n2 = 0

				while true do
					task.wait(0.2)
					n2 = n2 + 0.2
				end
			end

			local v = fn127
			local n2 = 491117499

			local function fn305(arg)
				local v3, v2 = v(272826087)
				local v4 = v3
				local v6 = v2

				if not v3 then
					return nil
				end

				local n = bit32.bxor(arg, 305017623)

				local function fn332(...)
					local v = v4
					local v2 = localPlayer
					local requestStreamAroundAsync = localPlayer.RequestStreamAroundAsync
					local pivot = v:GetPivot()
					requestStreamAroundAsync(v2, pivot.Position, 500)
				end

				n = bit32.bxor(n, bit32.bxor(v6, 307151695))
				pcall(fn332)
				local now = tick()
				local n22 = now + 8
				local crystals2 = nil

				while true do
					local now2 = tick()

					if now2 >= n22 then
						break
					end

					local crystals = v4:FindFirstChild("Crystals")
					crystals2 = crystals

					if crystals then
						local children = crystals:GetChildren()

						if 0 < #children then
							return crystals
						end
					end

					task.wait(0.3)
				end

				return crystals2
			end

			local v4 = fn128

			local function fn306(arg)
				local v3
				local character = localPlayer.Character

				if character then
					local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

					if humanoidRootPart then
						local v7
						local position = humanoidRootPart.Position

						if position then
							v3 = position
						else
							v3 = Vector3.new(0, 0, 0)
						end

						local tbl = {}
						local fn333 = v
						character = 272826087
						v7, character = fn333(272826087)
						local v2 = character

						if not v7 then
							return tbl
						end

						local crystals = v7:FindFirstChild("Crystals")

						if not crystals then
							return tbl
						end

						character = ipairs

						for character, fn333 in ipairs(crystals:GetChildren()) do
							if fn333.Name == "Crystal" then
								local v42, v5, v6 = v4(429388772, fn333)

								if v42 then
									local tbl2 = { part = v5, prompt = v6, folder = fn333 }
									table.insert(tbl, tbl2)
								end
							end
						end

						character = bit32.bxor(arg, 8170226)

						fn333 = function(arg, arg2)
							return (arg.part.Position - v3).Magnitude < (arg2.part.Position - v3).Magnitude
						end

						local n = bit32.bxor(v2, 383269746)
						n = bit32.bxor(character, n)
						character = n
						table.sort(tbl, fn333)

						return tbl
					end

					v3 = Vector3.new(0, 0, 0)
				else
					v3 = Vector3.new(0, 0, 0)
				end
			end

			local humanoidRootPart5 = localPlayer.Character

			if humanoidRootPart5 then
				humanoidRootPart = humanoidRootPart5:FindFirstChild("HumanoidRootPart")
				humanoidRootPart5 = humanoidRootPart
			end

			humanoidRootPart = _key1
			humanoidRootPart = bit32.bxor(humanoidRootPart, 797773249)
			humanoidRootPart = bit32.bxor(390454626, humanoidRootPart)
			humanoidRootPart4 = humanoidRootPart
			n2 = 12101821

			if humanoidRootPart5 then
				humanoidRootPart = dataModel4
				local cFrame = humanoidRootPart5.CFrame
				humanoidRootPart.savedPos = cFrame
			end

			while true do
				humanoidRootPart = dataModel4.enabled

				if not humanoidRootPart then
					break
				end

				task.wait(0.5)
				local enabled, v7 = fn297(183426723)

				if v7 then
					fn305(480770928)
					local v8 = fn306(281710518)
					humanoidRootPart = #v8

					if humanoidRootPart ~= 0 then
						local humanoidRootPart2
						local character = localPlayer.Character

						if character then
							humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")

							if humanoidRootPart2 then
								humanoidRootPart = dataModel4
								character = humanoidRootPart2.CFrame
								humanoidRootPart.savedPos = character
							end
						end

						humanoidRootPart = _G.SetMining
						humanoidRootPart(true)
						flag2 = true

						for humanoidRootPart, character in ipairs(v8) do
							enabled = dataModel4.enabled

							if not enabled then
								break
							end

							local prompt = character.prompt
							enabled = character.part

							if prompt then
								if prompt.Parent then
									if prompt.Enabled then
										enabled = enabled.Position
										fn302(enabled, 509567565)
										task.wait(0.5)
										enabled = dataModel4.enabled

										if not enabled then
											break
										end

										enabled = prompt.Parent
										enabled = not enabled

										if not enabled then
											enabled = prompt.Enabled

											if enabled then
												enabled = fn300(v7, 311715230)

												if not enabled then
													break
												end

												task.wait(0.3)
												humanoidRootPart2 = 1
												local n3 = 15
												local n4 = 1

												for enabled = humanoidRootPart2, n3, n4 do
													enabled = dataModel4.enabled

													if not enabled then
														break
													end

													enabled = prompt.Parent
													enabled = not enabled

													if enabled then
														break
													end

													enabled = prompt.Enabled

													if not enabled then
														break
													end

													enabled = fn300(v7, 311715230)

													if enabled then
														task.wait(0.2)

														pcall(function(...)
															fireproximityprompt(prompt, 0)
														end)

														enabled = prompt.HoldDuration
														local n5 = enabled + 0.5
														n4 = 0

														while true do
															enabled = n4 < n5

															if not enabled then
																break
															end

															enabled = dataModel4.enabled

															if not enabled then
																break
															end

															task.wait(0.3)
															n4 = n4 + 0.3
															humanoidRootPart2, n3 = fn298(128591262)

															if not n3 then
																fn300(v7, 311715230)
																task.wait(0.2)

																humanoidRootPart2 = function(...)
																	fireproximityprompt(prompt, 0)
																end

																pcall(humanoidRootPart2)
															end
														end

														humanoidRootPart2 = fn304(3, 419313209)

														if humanoidRootPart2 then
															break
														end

														task.wait(1)
													else
														task.wait(1)
													end
												end

												enabled = tick()

												while prompt.Parent do
													if not prompt.Enabled then
														break
													end

													humanoidRootPart2 = tick()

													if not (humanoidRootPart2 - enabled < 5) then
														break
													end

													task.wait(0.3)
												end

												enabled = { Title = "Auto Veilshard" }
												n4 = "Veilshard " .. humanoidRootPart .. "/" .. #v8 .. " selesai!"
												n3 = v12
												humanoidRootPart2 = v12.MakeNotify
												enabled.Description = n4
												enabled.Delay = 2
												humanoidRootPart2(n3, enabled)
												enabled = dataModel4.enabled

												if enabled then
													task.wait(12)
												end
											end
										end
									end
								end
							end
						end

						humanoidRootPart = _G.SetMining
						humanoidRootPart(false)
						flag2 = false
						humanoidRootPart = dataModel4.enabled

						if humanoidRootPart then
							enabled = v12

							enabled:MakeNotify({
								Title = "Auto Veilshard",
								Description = "Semua crystal selesai! Menunggu respawn...",
								Delay = 3,
							})

							fn303(70337510)
						end
					else
						fn303(70337510)
						humanoidRootPart = _G.SetMining
						humanoidRootPart(false)
						flag2 = false
						enabled = v12

						enabled:MakeNotify({
							Title = "Auto Veilshard",
							Description = "Tidak ada crystal, menunggu respawn...",
							Delay = 3,
						})

						while true do
							humanoidRootPart = dataModel4.enabled

							if not humanoidRootPart then
								break
							end

							task.wait(5)
							fn305(480770928)
							humanoidRootPart = fn306(281710518)
							humanoidRootPart = #humanoidRootPart

							if not (0 >= humanoidRootPart) then
								break
							end
						end
					end
				else
					task.wait(2)
				end
			end

			humanoidRootPart = _G.SetMining
			humanoidRootPart(false)
			flag2 = false
		end

		v2 = bit32.bxor(41949747, bit32.bor(_key1 + 1278888096, 0))
		local thread = task.spawn(fn261)
		v1.loopThread = thread

		v12:MakeNotify({
			Title = "Auto Veilshard",
			Description = "Auto Mine Veilshard aktif!",
			Delay = 2,
		})

		return
	end

	dataModel4.enabled = false
	v1 = _G.SetMining
	v1(false)
	flag2 = false
	v1 = dataModel4.loopThread

	if v1 then
		local _key0
		v2 = _key0
		v2 = bit32.bor(_key1 + v2, 0)
		pcall(task.cancel, dataModel4.loopThread)
		dataModel4.loopThread = nil
	end

	v2 = v12

	v2:MakeNotify({
		Title = "Auto Veilshard",
		Description = "Auto Mine Veilshard dihentikan.",
		Delay = 2,
	})
end

dataModel3 = addParagraph
dataModel2 = addParagraph.AddToggle
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel4 = { run = 0, busy = false }
dataModel2 = v90
local v91 = tbl34:AddSection("Claim Pirate Chest", false)

dataModel5 = {
	Title = "Info",
	Content = "Teleport ke setiap chest, buka, lalu balik ke posisi semula.",
}

v91:AddParagraph(dataModel5)

dataModel5 = function(arg)
	local pirateChestStorage = workspace:FindFirstChild("PirateChestStorage")
	fn142()

	if pirateChestStorage then
		pirateChestStorage:GetChildren()
	end
end

dataModel6 = { Title = "Enable Auto Claim", Default = false, NoSave = true }

str = function(arg)
	local v5
	local makeNotify = dataModel4
	makeNotify.run = makeNotify.run + 1
	local run = dataModel4.run
	local tbl = { Title = "Pirate Chest" }
	local v = v12
	makeNotify = v12.MakeNotify

	if arg then
		v5 = "Active!"
	else
		v5 = "Stopped."
	end

	tbl.Description = v5
	tbl.Delay = 2
	makeNotify(v, tbl)

	while true do
		makeNotify = dataModel4.busy

		if not makeNotify then
			break
		end

		task.wait(0.1)
	end

	makeNotify = dataModel4.run

	if makeNotify ~= run then
		return
	end

	dataModel4.busy = true

	while true do
		makeNotify = dataModel4.run

		if makeNotify ~= run then
			break
		end

		makeNotify = function(...)
			return dataModel4.run == run
		end

		v = dataModel5
		v(makeNotify)
		task.wait(1)
	end

	dataModel4.busy = false
end

dataModel3 = v91
dataModel2 = v91.AddToggle
dataModel6.Callback = str
dataModel2(dataModel3, dataModel6)
dataModel6 = { Title = "Claim Now" }

str = function(...)
	if dataModel4.busy then
		return
	end

	dataModel4.busy = true
	dataModel5(fn118)
	dataModel4.busy = false
end

dataModel3 = v91
dataModel2 = v91.AddButton
dataModel6.Callback = str
dataModel2(dataModel3, dataModel6)

dataModel4 = {
	run = 0,
	busy = false,
	name = nil,
	amount = 1,
}

dataModel2 = v91
local v92 = tbl34:AddSection("Craft Charm", false)

dataModel5 = {
	Title = "Info",
	Content = "Auto Craft Charm otomatis start & confirm crafting.\nKlik Refresh Charm List, pilih charm dari dropdown, lalu aktifkan toggle.\nPastikan bahan crafting tersedia di inventory.\nQuest Kohana Gatekeeper harus sudah selesai.",
}

v92:AddParagraph(dataModel5)
addToggle3 = v92
addParagraph = v92.AddDropdown
dataModel2 = addParagraph
tbl37 = { Title = "Pilih Charm" }
dataModel5 = {}
tbl37.Options = dataModel5

dataModel5 = function(name)
	dataModel4.name = name
end

tbl37.Callback = dataModel5
addParagraph = addParagraph(addToggle3, tbl37)
dataModel5 = { Title = "Refresh Charm List" }

thread = function(...)
	local tbl = {}
	local sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.CraftingItems
	local v = fn134
	sharedVal = v(sharedVal)

	for sharedVal, v in ipairs(sharedVal.Items) do
		if v.Type == "Charms" then
			local v2 = table.find(tbl, v.Name)

			if not v2 then
				tbl[#tbl + 1] = v.Name
			end
		end
	end

	table.sort(tbl)
	addParagraph:SetOptions(tbl)
end

dataModel3 = v92
dataModel2 = v92.AddButton
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Jumlah Craft", Default = "1" }

thread = function(arg)
	local n = tonumber(arg)

	if n then
		if not (1 > n) then
			dataModel4.amount = math.floor(n)

			return
		end
	end
end

dataModel3 = v92
dataModel2 = v92.AddInput
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
tbl37 = v92
addToggle3 = v92.AddToggle
dataModel2 = addToggle3
local tbl38 = { Title = "Enable Auto Craft", Default = false, NoSave = true }

dataModel6 = function(name)
	local _key0, ok, v7
	local sharedVal = dataModel4
	local run = sharedVal.run
	local n = run + 1
	run = n
	sharedVal.run = n

	if not name then
		return
	end

	local run2 = dataModel4.run
	name = dataModel4.name
	local amount = dataModel4.amount
	sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.CraftingItems
	local n2 = fn134
	sharedVal = n2(sharedVal)
	local result = sharedVal.Items

	for sharedVal, n2 in ipairs(result) do
		ok = n2.Type
		ok = ok == "Charms"

		if ok then
			result = n2.Name
			ok = result == name

			if ok then
				break
			end
		end
	end

	sharedVal = not v7

	if sharedVal then
		ok = v12

		run = {
			Title = "Auto Craft Charm",
			Description = "Pilih charm dari dropdown dulu!",
			Delay = 2,
		}

		ok:MakeNotify(run)
		run = dataModel4.toggle

		return run:SetValue(false)
	end

	while true do
		sharedVal = dataModel4.busy

		if not sharedVal then
			break
		end

		task.wait(0.1)
	end

	sharedVal = dataModel4.run

	if sharedVal ~= run2 then
		return
	end

	dataModel4.busy = true
	ok = v12
	n2 = ok
	sharedVal = ok.MakeNotify
	run = sharedVal
	ok = { Title = "Auto Craft Charm" }
	local str = ("Mulai craft %dx %s"):format(amount, name)
	ok.Description = str
	ok.Delay = 2
	sharedVal(n2, ok)
	n2 = 0

	if not (0 >= amount) then
		while true do
			local _key1
			sharedVal = dataModel4.run

			if sharedVal ~= run2 then
				break
			end

			local flag = false
			local ok2 = 238720511

			run = function(...)
				local run = dataModel13
				run = run.RF_StartCrafting:InvokeServer(v7)
				flag = run
				task.wait(0.1)
				run = flag
				local flag2 = flag

				if run then
					run = dataModel4.run
					flag2 = run == run2

					if flag2 then
						local v = dataModel13.RF_ConfirmCrafting:InvokeServer()

						return v
					end
				end

				return flag2
			end

			ok = _key1
			ok = bit32.bxor(ok, 1733226481)
			ok = bit32.bxor(238720511, ok)
			ok2 = ok
			ok, result = pcall(run)

			if not ok then
				break
			end

			if not result then
				break
			end

			local n3 = n2 + 1
			n2 = n3
			run = v12
			result = run
			ok = run.MakeNotify
			run = result
			local tbl = { Title = "Auto Craft Charm" }
			result = ("[%d/%d] Berhasil craft: %s"):format(n3, amount, name)
			tbl.Description = result
			tbl.Delay = 2
			ok(run, tbl)

			if n3 >= amount then
				break
			end
		end
	end

	sharedVal = dataModel4
	sharedVal.busy = false
	run = v12
	result = run
	ok = run.MakeNotify
	run = { Title = "Auto Craft Charm" }
	local str2 = ("Selesai! Total craft: %dx %s"):format(n2, name)
	run.Description = str2
	run.Delay = 4
	ok(result, run)
	sharedVal = dataModel4
	run = _key0
	run = run + 76121198 == 412418932
	sharedVal = sharedVal.run

	if sharedVal ~= run2 then
		return
	end

	run = dataModel4.toggle
	run:SetValue(false)
end

tbl38.Callback = dataModel6
addToggle3 = addToggle3(tbl37, tbl38)
dataModel4.toggle = addToggle3
local tbl39 = { run = 0, selling = false }

dataModel4 = function(arg)
	local ok2 = fn142
	ok2 = ok2()
	local result = tbl39.selling

	if result then
		return
	elseif ok2 then
		local _key0, str
		tbl39.selling = true
		local cFrame = ok2.CFrame
		local n = 212322737

		local function fn262(arg, cFrame, arg2)
			local n2 = 1

			for n2 = n2, arg2 do
				n2 = fn142
				n2 = n2()

				if n2 then
					n2.CFrame = cFrame
					n2.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
					n2.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
				end

				task.wait(0.15)
			end

			n2 = bit32.bxor(arg, 457695600)

			return n2
		end

		local cf = CFrame.new(-3171.8, -638.4, -10449.3)
		local cf3 = cf
		local cf2 = -10449.3
		n = 120495456
		cf2 = 467667176

		result = function(...)
			localPlayer:RequestStreamAroundAsync(cf3.Position, 5)
		end

		cf = _key0
		cf = bit32.bxor(467667176, cf - 950544669)
		cf2 = cf
		pcall(result)
		ok2 = fn262(33961443, cf3, 3)
		local ok = ok2
		task.wait(0.3)
		ok2 = 1
		result = 3
		cf = 1
		local ok4 = false

		for ok2 = ok2, result, cf do
			if arg then
				result = tbl39.run

				if result ~= arg then
					break
				end
			end

			local ok3 = 217277425
			ok2 = bit32.bxor(ok, 66406275)
			ok2 = bit32.bxor(217277425, ok2)

			local function fn263(...)
				return dataModel13.RF_SacrificeAtlantisSellAll:InvokeServer()
			end

			ok3 = ok2
			ok2, result = pcall(fn263)
			ok4 = ok2

			if ok2 then
				ok4 = result

				if result then
					ok4 = result.Success

					if ok4 then
						break
					end
				end
			end

			task.wait(1)
		end

		task.wait(0.3)
		fn262(33961443, cFrame, 5)
		tbl39.selling = false

		if arg then
			ok2 = tbl39.run

			if ok2 ~= arg then
				if not ok4 then
					return
				end
			end
		end

		cf = { Title = "Atlantis" }
		result = v12
		ok2 = v12.MakeNotify

		if ok4 then
			str = "Sacrifice All berhasil!"
		else
			str = "Sacrifice gagal setelah beberapa percobaan."
		end

		cf.Description = str
		cf.Delay = 2
		ok2(result, cf)

		return
	end
end

dataModel2 = addToggle3
addToggle3 = tbl34:AddSection("Atlantis Machine")

dataModel5 = {
	Title = "Info",
	Content = "Otomatis sacrifice ikan ke Atlantis Machine di Underwater City.\n\226\128\162 Kumpulkan poin dulu dari hasil mancing\n\226\128\162 Kalau inventory sudah cukup untuk isi mesin \226\134\146 baru teleport\n\226\128\162 Sacrifice sekaligus \226\134\146 langsung balik ke posisi mancing\n\226\128\162 Boost sedang aktif \226\134\146 idle, cek ulang tiap 10 detik",
}

addToggle3:AddParagraph(dataModel5)
dataModel5 = { Title = "Auto Atlantis Machine", Default = false, NoSave = true }

thread = function(channel)
	local v = tbl39
	v.run = v.run + 1

	if not channel then
		return
	end

	local run = tbl39.run
	local v2 = fn134(ReplicatedStorage.Shared.AtlantisMachineConfig)
	local v3 = fn136()
	channel = v2.Channel
	local v4 = v3.Client:WaitReplion(channel)

	while tbl39.run == run do
		local v5 = fn135()

		if v5 then
			local v6 = v4:Get("ActiveBoostEndsAt")
			local serverTimeNow = workspace:GetServerTimeNow()

			if not (v6 > serverTimeNow) then
				local tbl = { "Inventory", "Items" }
				local v7 = v2
				local buildSellAllSummary = v2.BuildSellAllSummary
				local v8 = v5:Get(tbl)
				buildSellAllSummary = buildSellAllSummary(v7, v8, v4:Get("CurrentPoints"))

				if buildSellAllSummary.WillActivate then
					dataModel4(run)
				end
			end
		end

		task.wait(10)
	end
end

dataModel3 = addToggle3
dataModel2 = addToggle3.AddToggle
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Sacrifice Now" }

thread = function(...)
	dataModel4()
end

dataModel3 = addToggle3
dataModel2 = addToggle3.AddButton
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)

dataModel4 = {
	name = nil,
	amount = 1,
	buying = false,
	stop = false,
}

dataModel2 = addParagraph
addParagraph = tbl34:AddSection("Buy Charm", false)
tbl37 = addParagraph
addToggle3 = addParagraph.AddParagraph
dataModel2 = addToggle3

tbl38 = {
	Title = "Charm Info",
	Content = "Klik Refresh Charm List, lalu pilih charm.",
}

addToggle3 = addToggle3(tbl37, tbl38)
tbl38 = addParagraph
tbl37 = addParagraph.AddDropdown
dataModel2 = tbl37
local tbl40 = { Title = "Charm Type" }
dataModel5 = {}
tbl40.Options = dataModel5

dataModel5 = function(name)
	dataModel4.name = name

	if name then
		local charms = ReplicatedStorage.Charms
		local packed = table.pack(charms:FindFirstChild(name))
		charms = fn134
		local v = charms(table.unpack(packed, 1, packed.n))

		if v then
			local price = v.Price
			local v2 = addToggle3
			charms = addToggle3.SetContent
			charms(v2, ("Name: %s\nPrice: %s coins"):format(name, price))

			return
		end
	end
end

tbl40.Callback = dataModel5
tbl37 = tbl37(tbl38, tbl40)
dataModel5 = { Title = "Refresh Charm List [Buy]" }

thread = function(...)
	local tbl = {}
	local charms = ReplicatedStorage.Charms

	for _, item in ipairs(charms:GetChildren()) do
		local v = fn134(item)

		if v then
			local price = v.Price

			if price then
				if not (0 >= price) then
					tbl[#tbl + 1] = item.Name
				end
			end
		end
	end

	table.sort(tbl)
	tbl37:SetOptions(tbl)
end

dataModel3 = addParagraph
dataModel2 = addParagraph.AddButton
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Amount", Default = "1" }
thread = _key1
local n22 = thread + 133588215
thread = n22

str = function(arg)
	local n = tonumber(arg)

	if n then
		if not (1 > n) then
			dataModel4.amount = math.floor(n)

			return
		end
	end
end

dataModel7 = _key0
dataModel7 = bit32.bxor(n22, dataModel7 + 4904405)
thread = dataModel7
dataModel3 = addParagraph
dataModel2 = addParagraph.AddInput
dataModel5.Callback = str
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Buy Charm" }

str = function(...)
	local ok, ok2, ok4, v3, v4
	local result = dataModel4.buying

	if result then
		return
	end

	local name = dataModel4.name
	local amount = dataModel4.amount

	if name then
		ok = ReplicatedStorage.Charms
		ok2 = name
		v3 = table.pack(ok:FindFirstChild(name))
		ok = fn134
		ok = ok(table.unpack(v3, 1, v3.n))
		ok4 = ok
	else
		ok4 = name
	end

	ok = not ok4

	if ok then
		v4 = v12

		v3 = {
			Title = "Auto Buy Charm",
			Description = "Pilih charm terlebih dahulu!",
			Delay = 3,
		}

		return v4:MakeNotify(v3)
	end

	ok = dataModel4
	v3 = dataModel4
	ok.buying = true
	v3.stop = false
	v4 = v12
	result = v4
	ok = v4.MakeNotify
	local tbl = { Title = "Auto Buy Charm" }
	ok2 = name
	local v = result
	result = ("Mulai membeli %dx %s..."):format(amount, name)
	tbl.Description = result
	tbl.Delay = 3
	ok(v, tbl)
	v3 = 1
	ok2 = 1
	local n = 0
	v4 = amount

	for ok = v3, v4, ok2 do
		local _key0, n2
		ok = dataModel4.stop

		if ok then
			break
		end

		ok = fn135
		local v2 = ok()

		if v2 then
			ok2 = "Coins"
			v3 = v2:Get("Coins")
			n2 = v3

			if not v3 then
				n2 = 0
			end
		else
			n2 = 0
		end

		ok = ok4.Price

		if not (n2 >= ok) then
			break
		end

		ok2 = 108407259

		v4 = function(...)
			return dataModel13.RF_PurchaseCharm:InvokeServer(ok4.Data.Id)
		end

		ok = _key0
		ok = bit32.bxor(ok, 2801581218)
		ok = bit32.bxor(108407259, ok)
		ok2 = ok
		ok, result = pcall(v4)

		if ok then
			if result == true then
				n = n + 1
			end
		end

		task.wait(0.1)
	end

	dataModel4.buying = false
	v4 = v12
	result = v4
	ok = v4.MakeNotify
	local tbl2 = { Title = "Auto Buy Charm" }
	ok2 = name
	local ok3 = ok
	ok = ("Selesai! Berhasil %d/%d %s"):format(n, amount, name)
	tbl2.Description = ok
	tbl2.Delay = 4
	ok3(result, tbl2)
end

dataModel3 = addParagraph
dataModel2 = addParagraph.AddButton
dataModel5.Callback = str
dataModel2(dataModel3, dataModel5)
dataModel5 = { Title = "Stop Buying" }

str = function(...)
	dataModel4.stop = true
end

dataModel3 = addParagraph
dataModel2 = addParagraph.AddButton
dataModel5.Callback = str
dataModel2(dataModel3, dataModel5)
dataModel2 = _key0
local n23 = bit32.bxor(n21, dataModel2)
dataModel2 = addToggle3
addToggle3 = tbl34:AddSection("Use Potion", false)
thread = { enabled = false, task = nil }
dataModel3 = {}
thread.selected = dataModel3
thread.wait = false
dataModel3 = {}
thread.weather = dataModel3
dataModel3 = {}
thread.hold = dataModel3
str = {}
dataModel5 = {}
dataModel3 = pairs
dataModel2 = tbl37
local str2 = "Potions"
tbl37 = table.pack(ReplicatedStorage:FindFirstChild("Potions"))
dataModel2 = fn134(table.unpack(tbl37, 1, tbl37.n))

if not dataModel2 then
	dataModel2 = {}
end

n6 = pairs
dataModel15 = dataModel2

for n6, dataModel15 in pairs(dataModel2) do
	dataModel2 = type
	dataModel2 = type(dataModel15)
	dataModel6 = dataModel2 == "table"

	if dataModel6 then
		dataModel6 = dataModel15.Data
		dataModel3 = dataModel15._moduleScript
	elseif dataModel15 then
		dataModel3 = dataModel15._moduleScript
	else
		dataModel3 = dataModel15
	end

	dataModel2 = type
	dataModel2 = type(dataModel6)
	dataModel4 = dataModel2 == "table"

	if dataModel4 then
		dataModel4 = dataModel6.Id

		if dataModel4 then
			dataModel4 = dataModel6.Name

			if dataModel4 then
				dataModel2 = dataModel15.Infinite
				dataModel4 = not dataModel2

				if dataModel4 then
					if dataModel3 then
						dataModel2 = dataModel3.Name
						tbl38 = dataModel2
						tbl37 = dataModel2.find
						dataModel2 = tbl37
						str2 = "Totem"
						tbl37 = tbl37(tbl38, "Totem")
						dataModel3 = tbl37
						dataModel4 = not tbl37

						if not dataModel4 then
							continue
						end
					end

					dataModel2 = dataModel6.Name
					tbl38 = dataModel2
					tbl37 = dataModel2.find
					dataModel2 = tbl37
					str2 = "Totem"
					tbl37 = tbl37(tbl38, "Totem")
					dataModel4 = not tbl37

					if dataModel4 then
						dataModel4 = dataModel15.VFX

						if not dataModel4 then
							dataModel4 = dataModel15.InstantWeather

							if not dataModel4 then
								dataModel2 = dataModel6.Name
								v171 = dataModel2
								v170 = dataModel2.find
								dataModel2 = v170
								v170 = v170(v171, "Potion")
								dataModel4 = v170

								if not v170 then
									continue
								end
							end
						end

						dataModel2 = dataModel6.Name
						dataModel3 = dataModel6.Id
						str[dataModel2] = dataModel3
						dataModel2 = thread.weather
						dataModel3 = dataModel6.Name
						dataModel4 = dataModel15.InstantWeather
						dataModel2[dataModel3] = dataModel4
						dataModel2 = #dataModel5
						dataModel3 = dataModel6.Name
						dataModel5[dataModel2 + 1] = dataModel3
					end
				end
			end
		end
	end
end

dataModel2 = table.sort

dataModel3 = function(arg, arg2)
	return str[arg] < str[arg2]
end

table.sort(dataModel5, dataModel3)

dataModel2 = function(arg, arg2)
	local v2
	local typeName = thread.hold
	typeName = typeName[arg2]

	if not typeName then
		typeName = 0
	end

	local result = os.clock()

	if not (result >= typeName) then
		return true
	end

	typeName = thread.weather
	local v = typeName[arg2]

	if not v then
		v2 = arg:Get("EquippedPotions")
		typeName = v2

		if not v2 then
			typeName = {}
		end

		for fn264, v2 in ipairs(typeName) do
			typeName = v2.Id
			result = str[arg2]

			if typeName == result then
				result = v2.Expires
				typeName = tonumber(result)

				if not typeName then
					return true
				end

				if not (0 >= typeName) then
					return true
				end
			end
		end

		return false
	end

	local function fn264(...)
		local v = fn136()
		local client = v.Client
		local replion = client:GetReplion("Events")

		return replion:Get("Events")
	end

	typeName = not result

	if typeName then
		typeName = type(fn264)

		if typeName ~= "table" then
			fn264 = {}
		end
	else
		typeName, result = pcall(fn264)
		fn264 = result
		v2 = ipairs

		if not typeName then
			fn264 = {}
		end
	end

	for typeName, result in v2(fn264) do
		if result == v then
			return true
		end

		fn264 = "Admin - " .. v

		if result == fn264 then
			return true
		end
	end

	return false
end

thread.busy = dataModel2
dataModel4 = { Title = "Select Potions", Options = dataModel5, Multi = true }
dataModel6 = {}
dataModel3 = addToggle3
dataModel2 = addToggle3.AddDropdown
dataModel4.Default = dataModel6

dataModel6 = function(selected)
	local v = thread

	if type(selected) ~= "table" then
		selected = {}
	elseif not selected then
		selected = {}
	end

	v.selected = selected
end

dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)
dataModel7 = { Title = "Potion Use Mode" }
dataModel4 = {}
dataModel6 = "Wait Until Finished"
dataModel4[1] = "Use Immediately"
dataModel4[2] = "Wait Until Finished"
dataModel3 = addToggle3
dataModel2 = addToggle3.AddDropdown
dataModel7.Options = dataModel4
dataModel7.Default = "Use Immediately"

dataModel5 = function(arg)
	thread.wait = arg == "Wait Until Finished"
end

dataModel7.Callback = dataModel5
dataModel2(dataModel3, dataModel7)
dataModel4 = { Title = "Auto Use Potions", Default = false }

dataModel6 = function(enabled)
	local thread2, v1
	thread.enabled = enabled

	if thread.task then
		pcall(task.cancel, thread.task)
		thread.task = nil

		if enabled then
			v1 = thread

			thread2 = task.spawn(function(...)
				while thread.enabled do
					local selected
					local v = fn135()

					if v then
						selected = thread.selected

						if not selected then
							selected = {}
						end
					else
						selected = {}
					end

					for _, item in ipairs(selected) do
						local busy, fn307

						if thread.wait then
							busy = thread.busy
							selected = busy
							selected = busy(v, item)

							if selected then
								continue
							end
						end

						if item ~= "Cave Crystal" then
							if str[item] then
								busy = { "Inventory", "Potions" }
								fn307 = v:Get(busy)
								local tbl = fn307

								if not fn307 then
									tbl = {}
								end

								selected = ipairs

								for selected, fn307 in ipairs(tbl) do
									busy = str[item]

									if fn307.Id == busy then
										break
									end
								end
							end
						else
							local _key1
							selected = 257037177

							fn307 = function(...)
								dataModel13.RF_ConsumeCaveCrystal:InvokeServer()
							end

							local n = _key1
							n = bit32.bxor(n, 789862979)
							n = bit32.bxor(257037177, n)
							selected = n
							pcall(fn307)
							local hold = thread.hold
							fn307 = os.clock()
							hold[item] = fn307 + 3
						end
					end

					task.wait(1)
				end
			end)

			v1.task = thread2

			return
		end
	elseif enabled then
		v1 = thread

		thread2 = task.spawn(function(...)
			while thread.enabled do
				local selected
				local v = fn135()

				if v then
					selected = thread.selected

					if not selected then
						selected = {}
					end
				else
					selected = {}
				end

				for _, item in ipairs(selected) do
					local busy, fn307

					if thread.wait then
						busy = thread.busy
						selected = busy
						selected = busy(v, item)

						if selected then
							continue
						end
					end

					if item ~= "Cave Crystal" then
						if str[item] then
							busy = { "Inventory", "Potions" }
							fn307 = v:Get(busy)
							local tbl = fn307

							if not fn307 then
								tbl = {}
							end

							selected = ipairs

							for selected, fn307 in ipairs(tbl) do
								busy = str[item]

								if fn307.Id == busy then
									break
								end
							end
						end
					else
						local _key1
						selected = 257037177

						fn307 = function(...)
							dataModel13.RF_ConsumeCaveCrystal:InvokeServer()
						end

						local n = _key1
						n = bit32.bxor(n, 789862979)
						n = bit32.bxor(257037177, n)
						selected = n
						pcall(fn307)
						local hold = thread.hold
						fn307 = os.clock()
						hold[item] = fn307 + 3
					end
				end

				task.wait(1)
			end
		end)

		v1.task = thread2

		return
	end
end

dataModel3 = addToggle3
dataModel2 = addToggle3.AddToggle
dataModel4.Callback = dataModel6
dataModel2(dataModel3, dataModel4)

dataModel4 = {
	run = 0,
	busy = false,
	name = nil,
	cast = nil,
	conn = nil,
}

dataModel2 = str2
local v93 = tbl34:AddSection("Use Orb", false)
v171 = v93
v170 = v93.AddDropdown
dataModel2 = v170
local tbl41 = { Title = "Pilih Orb" }
dataModel5 = {}
tbl41.Options = dataModel5
tbl41.Default = ""

dataModel5 = function(name)
	local v = dataModel4

	if name ~= "" then
		if not name then
			name = nil
		end
	else
		name = nil
	end

	v.name = name
end

tbl41.Callback = dataModel5
v170 = v170(v171, tbl41)
dataModel5 = { Title = "Refresh Orb List" }

thread = function(...)
	local v9
	local tbl = {}
	local makeNotify = fn135
	makeNotify = makeNotify()
	local tbl2 = { "Inventory", "Items" }
	local packed = table.pack(makeNotify:Get(tbl2))

	for makeNotify, packed in ipairs(table.unpack(packed, 1, packed.n)) do
		local v = fn134(ReplicatedStorage.Shared.ItemUtility)
		local itemData = v:GetItemData(packed.Id)

		if itemData then
			if itemData.BathBomb then
				local v2 = table.find(tbl, itemData.Data.Name)

				if not v2 then
					tbl[#tbl + 1] = itemData.Data.Name
				end
			end
		end
	end

	table.sort(tbl)
	v170:SetOptions(tbl)
	local tbl3 = { Title = "Auto Orb" }
	packed = v12
	makeNotify = v12.MakeNotify

	if 0 >= #tbl then
		v9 = "Tidak ada orb di inventory."
	else
		v9 = #tbl .. " jenis orb ditemukan."
	end

	tbl3.Description = v9
	tbl3.Delay = 2
	makeNotify(packed, tbl3)
end

dataModel3 = v93
dataModel2 = v93.AddButton
dataModel5.Callback = thread
dataModel2(dataModel3, dataModel5)
tbl41 = v93
v171 = v93.AddToggle
dataModel2 = v171
local tbl42 = { Title = "Enable Auto Use Orb", Default = false, NoSave = true }
dataModel6 = bit32.bxor(dataModel, 4735611)

thread = function(fn265)
	local v14, v9
	local conn = dataModel4
	conn.run = conn.run + 1
	conn = dataModel4
	conn = conn.conn

	if conn then
		dataModel4.conn:Disconnect()
		dataModel4.conn = nil
	end

	if not dataModel4.name then
		v12:MakeNotify({
			Title = "Auto Orb",
			Description = "Klik Refresh Orb List lalu pilih orb dulu!",
			Delay = 3,
		})

		return dataModel4.toggle:SetValue(false)
	end

	local run = dataModel4.run
	conn = fn135
	conn()
	conn = ReplicatedStorage
	local orbThrowing = dataModel6
	local n = bit32.bxor(128584433, orbThrowing)

	if n + 134802889 ~= 321689478 then
		conn = conn.Shared
		conn = conn.ItemUtility
		orbThrowing = fn134
		orbThrowing(conn)
		v9 = 204637310

		v14 = function(...)
			local n = v9

			if n + 21025535 ~= 513140854 then
				n = v9
				n = bit32.bxor(n, 2613342645)
				v9 = n
			end

			local bathBombPools = workspace.BathBombPools

			for n, item in ipairs(bathBombPools:GetChildren()) do
				local attr = item:GetAttribute("OwnerUserId")

				if attr == localPlayer.UserId then
					local attr2 = item:GetAttribute("State")

					if attr2 ~= "Expired" then
						local serverTimeNow = workspace:GetServerTimeNow()
						local attr3 = item:GetAttribute("ExpiresAt")

						if not (serverTimeNow >= attr3 + 10) then
							return true
						end
					end
				end
			end

			return false
		end

		while true do
			conn = dataModel4.busy

			if not conn then
				break
			end

			conn = task.wait
			task.wait(0.1)
		end

		conn = dataModel4
		conn = conn.run
	end

	if conn ~= run then
		return
	end

	dataModel4.busy = true
	v12:MakeNotify({ Title = "Auto Orb", Description = "Active!", Delay = 2 })
	orbThrowing = dataModel4
	conn = dataModel13.RE_BaitCastVisual
	conn = conn.OnClientEvent
	local v = conn
	local connect = conn.Connect
	conn = connect
	local n2 = 294822405

	fn265 = function(arg, arg2)
		if arg == localPlayer then
			if type(arg2) == "table" then
				if arg2.CastPosition then
					local tbl = { pos = arg2.CastPosition, power = arg2.Power }
					local v = dataModel4
					local now = os.clock()
					tbl.at = now
					v.cast = tbl

					return
				end
			end
		end
	end

	n2 = 514178701
	connect = connect(v, fn265)
	conn = bit32.bxor(n, 182705791)
	conn = bit32.bxor(v9, conn)
	v9 = conn
	orbThrowing.conn = connect

	while true do
		conn = dataModel4.run

		if conn ~= run then
			break
		end

		conn = fn142
		local name = dataModel4.name
		local v2 = conn()
		local cast = dataModel4.cast
		local v3 = nil

		if name then
			conn = v2

			if v2 then
				orbThrowing = _G.OrbThrowing

				if not orbThrowing then
					orbThrowing = _G.AutoMineActive

					if not orbThrowing then
						v14()
					end
				end
			end
		end

		conn = task.wait
		task.wait(2)
	end

	dataModel4.busy = false
end

str = bit32.bxor(n23, 367990044)
str = bit32.bxor(dataModel6, str)
dataModel6 = str
tbl42.Callback = thread
v171 = v171(tbl41, tbl42)
dataModel4.toggle = v171

dataModel6 = {
	run = 0,
	busy = false,
	readyAt = 0,
	stone = "Enchant Stone",
	target = "XPerienced I",
}

dataModel2 = v170
v170 = tbl34:AddSection("Enchant Features", false)
tbl41 = v170
v171 = v170.AddParagraph
dataModel2 = v171

tbl42 = {
	Title = "Enchant Status",
	Content = "Current Rod : None\nEnchant 1 : None\nEnchant 2 : None\nEnchant Stones Left : 0",
}

v171 = v171(tbl41, tbl42)
tbl42 = v170
tbl41 = v170.AddDropdown
dataModel2 = tbl41
local tbl43 = { Title = "Enchant Type" }
dataModel4 = {}
tbl43.Options = dataModel4
tbl43.Default = "Enchant Stone"

dataModel4 = function(stone)
	if stone ~= "Normal Enchant" then
		if stone == "Second Enchant" then
			stone = "Transcended Stone"
		end
	else
		stone = "Enchant Stone"
	end

	local v = dataModel6
	local v2 = stone:find("Stone$")

	if not v2 then
		stone = stone .. " Stone"
	end

	v.stone = stone
end

tbl43.Callback = dataModel4
tbl41 = tbl41(tbl42, tbl43)
tbl43 = v170
tbl42 = v170.AddDropdown
dataModel2 = tbl42
local tbl44 = { Title = "Target Enchant" }
dataModel4 = {}
tbl44.Options = dataModel4
tbl44.Default = "XPerienced I"

dataModel4 = function(target)
	dataModel6.target = target
end

tbl44.Callback = dataModel4
tbl42 = tbl42(tbl43, tbl44)
dataModel4 = { Title = "Refresh Enchant List" }

thread = function(...)
	local isMatch
	local tbl = {}
	local tbl2 = {}
	local items = ReplicatedStorage.Items
	local packed = table.pack(items:GetDescendants())

	for packed2, item in ipairs(table.unpack(packed, 1, packed.n)) do
		isMatch = item:IsA("ModuleScript")

		if isMatch then
			local name = item.Name
			isMatch = name:find("Stone$")

			if isMatch then
				isMatch = fn134
				local v = isMatch(item)

				if v then
					isMatch = v.Data
					isMatch = isMatch.Type

					if isMatch == "Enchant Stones" then
						isMatch = #tbl
						packed = item.Name
						tbl[isMatch + 1] = packed
					end
				end
			end
		end
	end

	isMatch = ReplicatedStorage.Enchants
	local packed2 = table.pack(isMatch:GetChildren())

	for isMatch, packed in ipairs(table.unpack(packed2, 1, packed2.n)) do
		packed2 = packed.Name
		tbl2[isMatch] = packed2
	end

	table.sort(tbl)
	table.sort(tbl2)
	isMatch = tbl41
	isMatch:SetOptions(tbl)
	isMatch = tbl42
	isMatch:SetOptions(tbl2)
end

dataModel3 = v170
dataModel2 = v170.AddButton
dataModel4.Callback = thread
dataModel2(dataModel3, dataModel4)
dataModel3 = nil
tbl44 = v170
tbl43 = v170.AddToggle
dataModel2 = tbl43
local tbl45 = { Title = "Auto Enchant Reroll", Default = false, NoSave = true }

dataModel5 = function(target)
	local v = dataModel6
	v.run = v.run + 1

	if not target then
		return
	end

	local run = dataModel6.run
	local v19 = fn135()
	local v20 = fn134(ReplicatedStorage.Shared.ItemUtility)
	local v21 = fn134(ReplicatedStorage.Items:FindFirstChild(dataModel6.stone, true))
	target = dataModel6.target
	local v22 = fn134(ReplicatedStorage.Enchants:FindFirstChild(target))
	local v23 = nil
	local v24 = nil
	local v25 = nil
	local tbl = {}

	local function fn266(description, delayVal)
		v12:MakeNotify({ Title = "Auto Enchant", Description = description, Delay = delayVal })
	end

	local function fn267(...)
		return dataModel6.run == run
	end

	local v26 = fn126

	local function fn268(arg)
		local v = v19:Get("EquippedItems")

		return table.find(v, arg)
	end

	local function fn269(...)
		local tbl = {}
		local v = v19
		tbl[1] = "Inventory"
		tbl[2] = "Fishing Rods"
		local packed = table.pack(v:Get(tbl))

		for _, packed in ipairs(table.unpack(packed, 1, packed.n)) do
			local v2 = fn268(packed.UUID)

			if v2 then
				return packed
			end
		end
	end

	target = function(...)
		local v2
		local v = fn269()

		if v then
			v2 = v.Metadata

			if not v2 then
				v2 = {}
			end
		else
			v2 = {}
		end

		if v21.SecondEnchantStone then
			return v2.EnchantId2
		end

		return v2.EnchantId
	end

	local function fn270(...)
		local v11, setContent, v5, v7
		local tbl = {}
		local v = v19
		tbl[1] = "Inventory"
		tbl[2] = "Items"
		local packed = table.pack(v:Get(tbl))
		setContent, packed, v5 = ipairs(table.unpack(packed, 1, packed.n))
		local n = 0
		local uUID = v7

		for setContent, packed in setContent, packed, v5 do
			if packed.Id == v21.Data.Id then
				local quantity = packed.Quantity

				if not quantity then
					quantity = 1
				end

				n = n + quantity

				if not uUID then
					uUID = packed.UUID
				end
			end
		end

		packed = fn269
		local v2 = packed()

		if v2 then
			v11 = v2.Metadata

			if not v11 then
				v11 = {}
			end
		else
			v11 = {}
		end

		v5 = function(arg, arg2)
			local v2
			if arg then
				local enchantData = v20:GetEnchantData(arg)

				if enchantData then
					v2 = enchantData.Data.Name

					if not v2 then
						v2 = "None"
					end

					return v2, bit32.bxor(arg2, 264565781)
				end

				v2 = "None"
			else
				v2 = "None"
			end

			return v2, bit32.bxor(arg2, 264565781)
		end

		packed = v171
		setContent = v171.SetContent
		local v3 = setContent
		local v4 = packed
		packed = "Current Rod : %s\nEnchant 1 : %s\nEnchant 2 : %s\nEnchant Stones Left : %d"
		setContent = ("Current Rod : %s\nEnchant 1 : %s\nEnchant 2 : %s\nEnchant Stones Left : %d").format
		local v5 = setContent
		setContent = v11.EnchantId
		local v6, v7 = v5(setContent, 128657244)
		setContent = v11.EnchantId2
		local v8 = v5(setContent, bit32.bxor(v7, 264565781))
		setContent = table.pack(v5(packed, "None", v6, v8, n))
		v3(v4, table.unpack(setContent, 1, setContent.n))

		return uUID
	end

	local function fn271(arg)
		local v6
		local n = 33114336

		local function fn309(...)
			local v = v19:Get("EquippedId")

			return v == arg
		end

		n = 145086812
		local length = fn309()

		if length then
			return true
		end

		local n2 = v19
		local v = n2:Get("EquippedType")

		if v == "Fishing Rods" then
			n2 = pcall
			v6 = 264772292

			local function fn310(...)
				dataModel13.RF_CancelFishingInputs:InvokeServer()
			end

			v6 = 316762494
			task.spawn(pcall, fn310)
			n2 = 9790473

			local function fn311(...)
				local v = fn134(ReplicatedStorage.Controllers.FishingController)
				v:RequestClientStopFishing(true)
			end

			n2 = 267010341
			pcall(fn311)
			task.wait(0.3)
		end

		length = fn268
		length = length(arg)

		if not length then
			local _key1, n3
			n2 = v19
			local v2 = n2:Get("EquippedItems")
			length = #v2
			n2 = ReplicatedStorage.Shared
			n2 = n2.Constants
			v6 = fn134
			local n4 = length - 1
			n2 = v6(n2)
			n2 = n2.MaxEquippedItems

			if not (n2 > n4) then
				length = #v2
				n3 = v2[length]
				v6 = dataModel13.RE_UnequipItem
				v6:FireServer(n3)

				n2 = function(...)
					local v = fn268(n3)

					return not v
				end

				v6 = 2
				length = v26(n2, 2)

				if length then
					length = tbl
					n2 = tbl
					n2 = #n2
					local n5 = n2 + 1
					n2 = n5
					length[n5] = n3
				end
			end

			v25 = arg
			length = dataModel13.RE_EquipItem
			length:FireServer(arg, "Enchant Stones")
			n3 = 58425935

			n2 = function(...)
				return fn268(arg)
			end

			length = _key1
			length = bit32.bxor(length, 2210821565)
			length = bit32.bxor(58425935, length)
			n3 = length
			v6 = 3
			length = v26(n2, 3)

			if not length then
				return false
			end
		end

		v6 = dataModel13.RF_EquipToolFromHotbar
		n2 = v6
		length = v6.FireServer
		v6 = fn268
		v6 = table.pack(v6(arg))
		length(n2, table.unpack(v6, 1, v6.n))
		length = v26

		return length(fn309, 3)
	end

	local function fn272(...)
		local str = v21

		if not str then
			return "Pilih Enchant Type dan Target Enchant dulu."
		end

		str = v22

		if not str then
			return "Pilih Enchant Type dan Target Enchant dulu."
		end

		str = fn269
		str = str()

		if not str then
			return "Pakai rod dulu."
		end

		str = fn269
		local v = fn269()
		local uUID = v.UUID
		local v2 = target()
		local n = 0

		if v2 == v22.Data.Id then
			str = "Rod already has enchant: " .. dataModel6.target

			return str
		end

		while true do
			str = fn267
			str = str()

			if not str then
				break
			end

			str = fn270
			local v3 = str()

			if not v3 then
				return "Out of enchant stones!"
			end

			str = _G.SetOrbThrowing
			str(true)
			str = fn271
			str = str(v3)

			while true do
				local v4 = fn267()

				if not v4 then
					break
				end

				local now = os.clock()

				if not (now < dataModel6.readyAt) then
					break
				end

				task.wait(0.1)
			end

			local v5 = fn267()

			if not v5 then
				return
			end

			local v6 = fn269()

			if not v6 then
				return "Rod diganti, reroll dihentikan."
			end

			local v7 = fn269()

			if v7.UUID ~= uUID then
				break
			end

			local v8 = target()

			if v8 == v22.Data.Id then
				return "Successfully obtained enchant: " .. v22.Data.Name
			end

			if str then
				str = v19:Get("EquippedId")

				if str == v3 then
					local v9
					v23 = v9
					v24 = v9
					str = v21.SecondEnchantStone

					if str then
						dataModel13.RE_ActivateSecondEnchantingAltar:FireServer()
					else
						dataModel13.RE_ActivateEnchantingAltar:FireServer()
					end

					str = os.clock
					str = os.clock()

					while not v24 do
						local n2

						if v23 == "busy" then
							break
						end

						local now2 = os.clock()
						local n3 = now2 - str

						if v23 == "accepted" then
							n2 = 15
						else
							n2 = 3
						end

						if not (n3 < n2) then
							break
						end

						task.wait(0.05)
					end

					str = v24

					if str then
						local _key0
						str = v24

						if str == v22.Data.Id then
							str = "Successfully obtained enchant: " .. v22.Data.Name

							return str
						end

						str = 43175741

						local function fn312(...)
							local v = target()

							return v == v24
						end

						str = bit32.bxor(43175741, _key0 - 2245303525)
						v26(fn312, 10)
						n = 0
					elseif v23 ~= "busy" then
						n = n + 1
					else
						local v10 = dataModel6
						local now3 = os.clock()
						v10.readyAt = now3 + 1
					end
				end
			end

			n = n + 1
			str = task.wait
			task.wait(0.5)
		end
	end

	task.spawn(function(...)
		local _key1, ok
		while true do
			ok = dataModel6.busy

			if not ok then
				break
			end

			ok = task.wait
			task.wait(0.1)
		end

		ok = fn267
		ok = ok()

		if not ok then
			return
		end

		ok = dataModel6
		ok.busy = true
		local tbl2 = {}
		local result = dataModel13
		ok = result.RE_UpdateEnchantState
		ok = ok.OnClientEvent
		local connect = ok
		local connect2 = ok.Connect
		ok = connect2

		local function fn313(arg)
			if arg ~= localPlayer then
				return
			end

			local v = dataModel6
			local now = os.clock()
			v23 = "accepted"
			v.readyAt = now + 9
		end

		connect2 = connect2(connect, fn313)
		ok = dataModel13.RE_RollEnchant
		ok = ok.OnClientEvent
		fn313 = ok
		connect = ok.Connect
		ok = connect
		local n = 442114141

		local function fn314(arg, arg2, arg3, arg4)
			local v4
			v24 = arg2
			local v = dataModel6
			local readyAt = dataModel6.readyAt
			local now = os.clock()

			if arg4 then
				v4 = 9.2
			else
				v4 = 6.2
			end

			v.readyAt = math.max(readyAt, now + v4)
		end

		n = 132883011
		connect = connect(fn313, fn314)
		ok = dataModel13.RE_TextNotification
		ok = ok.OnClientEvent
		fn314 = ok
		fn313 = ok.Connect
		ok = fn313
		local result2 = 154411441

		local function fn315(arg)
			if type(arg) == "table" then
				local v = tostring(arg.Text):lower()
				local v2 = v:find("already enchanting", 1, true)

				if v2 then
					v23 = "busy"

					return
				end
			end
		end

		result = _key1
		result = bit32.bor(result + 2454791559, 0)
		result = bit32.bxor(154411441, result)
		result2 = result
		fn313 = table.pack(fn313(fn314, fn315))
		tbl2[1] = connect2
		tbl2[2] = connect
		table.move(fn313, 1, fn313.n, 3, tbl2)
		connect = fn272
		ok = pcall
		ok, result = pcall(connect)
		local ok2 = ok
		local result3 = result
		ok = ipairs

		for ok, result in ipairs(tbl2) do
			result:Disconnect()
		end

		ok = v25

		if ok then
			ok = fn268
			result = v25
			ok = ok(result)

			if ok then
				connect2 = dataModel13.RE_UnequipItem
				result = connect2
				ok = connect2.FireServer
				connect2 = v25
				ok(result, connect2)
				ok = 481692087

				result = function(...)
					local v = fn268(v25)

					return not v
				end

				ok = 203689784
				connect2 = v26
				connect2(result, 2)
			end
		end

		connect2 = v19
		ok = fn313
		fn315 = { "Inventory", "Items" }
		fn313 = table.pack(connect2:Get(fn315))
		ok = fn313

		for connect, fn313 in ipairs(table.unpack(fn313, 1, fn313.n)) do
			connect2 = fn313.UUID
			result = tbl
			ok = table.find
			ok = table.find(result, connect2)

			if ok then
				local typeName
				ok = dataModel13.RE_EquipItem
				result = v20
				local uUID = fn313.UUID
				tbl2 = ok
				fn315 = ok.FireServer
				ok = typeName
				local itemData = result:GetItemData(fn313.Id)
				ok = itemData.Data
				typeName = ok.Type
				fn315(tbl2, uUID, typeName)
			end
		end

		ok = _G.SetOrbThrowing
		ok(false)
		ok = pcall
		result = fn139
		pcall(result)
		ok = v24

		if ok then
			ok = 268492609

			result = function(...)
				local v = target()

				return v == v24
			end

			ok = 170312883
			connect2 = v26
			connect2(result, 10)
		end

		ok = pcall
		result = fn270
		pcall(result)
		dataModel6.busy = false

		if result3 then
			if not ok2 then
				result3 = "Error: " .. result3
			end

			ok = fn266
			ok(result3, 5)
		end

		ok = fn267
		ok = ok()

		if not ok then
			return
		end

		connect = dataModel3
		connect:SetValue(false)
	end)
end

tbl45.Callback = dataModel5
tbl43 = tbl43(tbl44, tbl45)
dataModel3 = tbl43

dataModel2 = function(cFrame)
	local v = fn142()

	if not v then
		return
	end

	v.CFrame = cFrame
	v.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
	v.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
end

thread = { Title = "Teleport to Altar 1" }

dataModel7 = function(...)
	dataModel2(CFrame.new(3245, -1301, 1394))
end

dataModel5 = v170
dataModel4 = v170.AddButton
thread.Callback = dataModel7
dataModel4(dataModel5, thread)
thread = { Title = "Teleport to Altar 2" }

dataModel7 = function(...)
	dataModel2(CFrame.new(1479.357, 124.583, -604.037, -0.171021342, 0.0301617607, 0.984805524, 0.173656046, 0.984806359, -0.00000467896461, -0.969842851, 0.171016648, -0.173660636))
end

dataModel5 = v170
dataModel4 = v170.AddButton
thread.Callback = dataModel7
dataModel4(dataModel5, thread)

dataModel4 = {
	run = 0,
	busy = false,
	amount = 1,
	target = nil,
}

dataModel5 = fn114

dataModel6 = function(...)
	local tbl3, tbl4
	local length = fn135
	length = length()
	local tbl = {}
	local tbl2 = {}
	local sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.ItemUtility
	local length2 = fn134
	local v = length2(sharedVal)
	sharedVal = ReplicatedStorage.Shared
	sharedVal = sharedVal.TierUtility
	length2 = fn134
	local v2 = length2(sharedVal)

	if length then
		tbl3 = { "Inventory", "Items" }
		sharedVal = length:Get(tbl3)
		tbl4 = sharedVal

		if not sharedVal then
			tbl4 = {}
		end
	else
		tbl4 = {}
	end

	for length, sharedVal in ipairs(tbl4) do
		tbl3 = sharedVal.Favorited

		if not tbl3 then
			local id = sharedVal.Id
			tbl3 = v.GetItemDataFromItemType("Fish", id)
			local v3 = tbl3

			if tbl3 then
				tbl3 = tbl3.Data
				tbl3 = tbl3.Type

				if tbl3 == "Fish" then
					if v3.Probability then
						tbl4 = v3.Probability
						tbl4 = v2:GetTierFromRarity(tbl4.Chance)

						if tbl4 then
							tbl3 = tbl4.Tier

							if tbl3 == 7 then
								tbl3 = v3.Data
								tbl3 = tbl3.Name
								tbl4 = v3.Data
								tbl4 = tbl4.Name
								tbl4 = tbl[tbl4]

								if not tbl4 then
									tbl4 = {}
								end

								tbl[tbl3] = tbl4
								tbl4 = v3.Data
								tbl4 = tbl4.Name
								tbl4 = tbl[tbl4]
								id = sharedVal.UUID
								table.insert(tbl4, id)
							end
						end
					end
				end
			end
		end
	end

	for tbl3, tbl4 in pairs(tbl) do
		length = #tbl2
		length2 = #tbl4
		sharedVal = " x" .. length2
		sharedVal = tbl3 .. sharedVal
		tbl2[length + 1] = sharedVal
	end

	table.sort(tbl2)

	return tbl, tbl2
end

dataModel2 = tbl42
tbl42 = tbl34:AddSection("Create Transcended Stone", false)

thread = {
	Title = "Info",
	Content = "[EN] Unfavorite the secret fish first! Favorited fish are skipped and never show up in the dropdown.\n[ID] Unfavorite dulu ikan secret-nya! Ikan yang masih di-favorite akan dilewati dan tidak akan muncul di dropdown.",
}

tbl42:AddParagraph(thread)
tbl44 = tbl42
tbl43 = tbl42.AddDropdown
dataModel2 = tbl43
tbl45 = { Title = "Select Secret Fish" }
thread = {}
tbl45.Options = thread
tbl45.Default = ""
tbl45.NoSave = true

thread = function(arg)
	local v2
	local v = dataModel4

	if arg ~= "" then
		v2 = dataModel5(arg)

		if not v2 then
			v2 = nil
		end
	else
		v2 = nil
	end

	v.target = v2
end

tbl45.Callback = thread
tbl43 = tbl43(tbl44, tbl45)

thread = function(...)
	local v3, v4
	local target = dataModel4.target
	local length = dataModel6
	length, v3 = length()
	tbl43:SetOptions(v3)
	dataModel4.target = v4

	for length, item in ipairs(v3) do
		local v = dataModel5(item)

		if v == target then
			tbl43:SetValue(item)
		end
	end

	length = #v3

	return length
end

str = { Title = "Refresh Fish List" }

dataModel8 = function(...)
	local v6
	local busy = dataModel4.busy

	if busy then
		local tbl = {
			Title = "Transcended Stone",
			Description = "Sedang berjalan, tunggu selesai dulu.",
			Delay = 2,
		}

		return v12:MakeNotify(tbl)
	end

	busy = thread
	local v = busy()
	local tbl2 = { Title = "Transcended Stone" }
	local v2 = v12
	busy = v12.MakeNotify

	if 0 >= v then
		v6 = "Tidak ada ikan secret yang belum di-favorite."
	else
		v6 = v .. " jenis ikan secret ditemukan."
	end

	tbl2.Description = v6
	tbl2.Delay = 4
	busy(v2, tbl2)
end

dataModel3 = tbl42
dataModel2 = tbl42.AddButton
str.Callback = dataModel8
dataModel2(dataModel3, str)
str = { Title = "Create Amount", Default = "1" }

dataModel8 = function(arg)
	local n = tonumber(arg)

	if n then
		if not (1 > n) then
			dataModel4.amount = math.floor(n)

			return
		end
	end
end

dataModel3 = tbl42
dataModel2 = tbl42.AddInput
str.Callback = dataModel8
dataModel2(dataModel3, str)
local tbl46 = { Title = "Enable Auto Create", Default = false, NoSave = true }

dataModel3 = function(arg, arg3)
	local ok, result, v16, v14, v24
	if arg3 then
		ok = dataModel4.busy

		if ok then
			return false, "Create Transcended Stone sedang berjalan."
		end

		ok = dataModel6
		ok = ok()
		ok = ok[arg3]

		if not ok then
			return false, "NOFISH"
		end
	else
		ok = dataModel4
		v16 = ok.run
		ok.run = v16 + 1

		if not arg then
			return
		end

		ok = dataModel4.target

		if not ok then
			v14 = v12

			v16 = {
				Title = "Transcended Stone",
				Description = "Pilih dulu ikannya: tekan Refresh Fish List, lalu pilih di dropdown.",
				Delay = 4,
			}

			v14:MakeNotify(v16)
			v16 = dataModel4.toggle

			return v16:SetValue(false)
		end
	end

	ok = fn135
	local v = ok()
	local tbl = {}
	local tbl2 = {}
	local v2 = nil
	local run = dataModel4.run

	local function fn273(...)
		local v = arg3
		local flag = not v

		if v then
			return flag
		end

		return dataModel4.run ~= run
	end

	local n = 389608919

	local function fn274(arg, arg2)
		local now = os.clock()

		while true do
			local v = arg()

			if v then
				break
			end

			local now2 = os.clock()

			if now2 - now >= arg2 then
				break
			end

			task.wait(0.05)
		end

		return arg()
	end

	local function fn275(arg)
		local v2 = v:Get("EquippedItems")

		return table.find(v2, arg)
	end

	local function fn276(arg)
		local tbl = {}
		local v2 = v
		tbl[1] = "Inventory"
		tbl[2] = "Items"
		local packed = table.pack(v2:Get(tbl))

		for _, packed in ipairs(table.unpack(packed, 1, packed.n)) do
			if packed.UUID == arg then
				return packed
			end
		end
	end

	local n2 = 197578227

	local function fn277(...)
		task.spawn(pcall, function(...)
			dataModel13.RF_CancelFishingInputs:InvokeServer()
		end)

		pcall(function(...)
			local v = fn134(ReplicatedStorage.Controllers.FishingController)
			v:RequestClientStopFishing(true)
		end)
	end

	n2 = 95758049
	n = 274645370
	local n3 = 399894312

	local function fn278(arg)
		local n2, fn317, v7, fn316
		local flag = v
		local str = flag:Get("EquippedType")

		if str == "Fishing Rods" then
			local _key1
			n2 = fn277
			n2()
			n2 = task.wait
			flag = _key1
			flag = flag ~= 248512918
			task.wait(0.3)
		end

		n2 = 1
		flag = 3
		local n = 1

		for n2 = n2, flag, n do
			n2 = n2 // 4
			n2 = bit32.band(n2, 16383)
			flag = fn275
			flag = flag(arg)
			n = 15

			if flag then
				break
			end

			flag = v
			n2 = str
			local v3 = flag:Get("EquippedItems")
			n2 = #v3
			n2 = v3[n2]
			flag = fn276
			fn317 = flag(n2)

			if fn317 then
				n2 = #v3
				n2 = n2 - 1
				flag = ReplicatedStorage.Shared
				flag = flag.Constants
				n = fn134
				flag = n(flag)
				flag = flag.MaxEquippedItems
				n2 = n2 >= flag

				if n2 then
					local _key0
					n = dataModel13.RE_UnequipItem
					flag = n
					n2 = n.FireServer
					n = fn317.UUID
					n2(flag, n)
					v7 = 425129257

					flag = function(...)
						local v = fn275(fn317.UUID)

						return not v
					end

					n2 = _key0
					n2 = bit32.bxor(n2, 2397699620)
					n2 = bit32.bxor(425129257, n2)
					v7 = n2
					fn316 = fn274
					n = 2
					n2 = fn316
					n2 = fn316(flag, 2)

					if n2 then
						n2 = tbl2
						flag = tbl2
						flag = #flag
						local n32 = flag + 1
						flag = n32
						n2[n32] = fn317
					end
				end
			end

			v2 = arg
			n2 = dataModel13.RE_EquipItem
			str = "Fish"
			n2:FireServer(arg, "Fish")
			v7 = 459419263

			flag = function(...)
				local packed = table.pack(fn275(arg))

				return packed
			end

			v7 = 101131525
			fn316 = fn274
			n = 3
			n2 = fn316
			n2 = fn316(flag, 3)

			if not n2 then
				n2 = fn277
				n2()
			end
		end

		fn317 = function(...)
			local v2 = v:Get("EquippedId")

			return v2 == arg
		end

		n2 = 1
		flag = 3
		n = 1

		for n2 = n2, flag, n do
			n2 = n2 // 4
			n2 = bit32.band(n2, 16383)
			flag = fn275
			flag = flag(arg)
			n = 141
			n2 = (141 + n2) % 306

			if not flag then
				return "Ikan tidak masuk hotbar."
			end

			n2 = fn317()

			if not n2 then
				n = dataModel13.RF_EquipToolFromHotbar
				flag = n
				n2 = n.FireServer
				n = fn275
				n = table.pack(n(arg))
				n2(flag, table.unpack(n, 1, n.n))
			end

			fn316 = fn274
			n = 3
			n2 = fn316
			flag = fn317
			n2 = fn316(fn317, 3)

			if n2 then
				n2 = task.wait
				task.wait(0.25)
				n2 = fn317()

				if n2 then
					break
				end
			end

			n2 = fn277
			n2()
		end

		n2 = fn317()

		if not n2 then
			return "Ikan gagal dipegang."
		end

		n2 = fn273
		n2 = n2()

		if n2 then
			return "Dihentikan."
		end

		flag = ipairs
		n2 = {}
		v7 = 3
		n2[1] = 3
		n2[2] = 2
		n2[3] = 2

		for fn316, fn317 in ipairs(n2) do
			n2 = dataModel13.RE_DialogueEnded
			n2:FireServer("Temple Guardian", fn316, fn317)
		end

		n2 = task.wait
		task.wait(0.15)
		n2 = nil
		flag = task.spawn
		n = 531174678

		fn316 = function(...)
			local packed = table.pack(pcall(function(...)
				return dataModel13.RF_CreateTranscendedStone:InvokeServer()
			end))

			n2 = packed
		end

		n = 110281437
		task.spawn(fn316)

		flag = function(...)
			return n2
		end

		fn316 = fn274
		fn316(flag, 10)

		if n2 then
			flag = n2[1]

			if flag then
				flag = n2[2]

				if flag then
					flag = 468782942

					fn316 = function(...)
						local v = fn276(arg)

						return not v
					end

					flag = 329069653
					fn317 = fn274
					fn317(fn316, 3)

					return
				end
			end
		end

		flag = fn276
		flag = flag(arg)

		if not flag then
			return
		end

		flag = "Server tidak menjawab."

		return "Server tidak menjawab."
	end

	while true do
		ok = dataModel4.busy

		if not ok then
			break
		end

		ok = task.wait
		task.wait(0.1)
	end

	ok = fn273()

	if ok then
		return
	end

	dataModel4.busy = true
	n3 = 328639913
	local n4 = 0
	ok = fn273()

	if not ok then
		ok = dataModel6
		ok = ok()
		local result2 = ok[arg3]

		if not result2 then
			result2 = {}
		end

		ok = ipairs
		ok, result, v16 = ipairs(result2)

		while true do
			result2 = nil

			for ok, result in ok, result, v16 do
				v14 = tbl[result]

				if not v14 then
					result2 = result
					break
				end

				result2 = nil
			end

			break
		end
	end

	if v2 then
		ok = v2
		ok = fn275(v2)

		if ok then
			local _key1
			v16 = dataModel13.RE_UnequipItem
			v16:FireServer(v2)
			ok = 312338786

			result = function(...)
				local v = fn275(v2)

				return not v
			end

			v16 = _key1
			v16 = bit32.bor(v16 + 798376373, 0)
			v16 = bit32.bxor(312338786, v16)
			ok = v16
			fn274(result, 2)
		end
	end

	ok = ipairs

	for v14, result2 in ipairs(tbl2) do
		ok = dataModel13.RE_EquipItem
		local uUID = result2.UUID
		local v15 = ok
		local fireServer = ok.FireServer
		ok = ReplicatedStorage.Shared
		ok = ok.ItemUtility
		result = fn134
		ok = result(ok)
		local v16 = ok
		local getItemData = ok.GetItemData
		ok = getItemData
		getItemData = getItemData(v16, result2.Id)
		ok = getItemData.Data
		getItemData = ok.Type
		fireServer(v15, uUID, getItemData)
	end

	dataModel4.busy = false
	ok = n4 >= 1

	return ok, v24
end

tbl46.Callback = dataModel3
dataModel2 = tbl44
tbl44 = tbl42:AddToggle(tbl46)
dataModel4.toggle = tbl44
dataModel3 = {}

dataModel7 = function(...)
	return select(2, dataModel6())
end

dataModel3.options = dataModel7
dataModel3.stripName = dataModel5

dataModel7 = function(arg)
	return tbl46.Callback(true, arg)
end

dataModel3.createOne = dataModel7
dataModel2 = tbl43
tbl43 = tbl34:AddSection("Spawn Totem", false)
dataModel6 = {}

thread = {
	enabled = false,
	task = nil,
	selectedTotem = nil,
	data = nil,
}

dataModel3 = {}
thread.totemMap = dataModel3
dataModel3 = {}
thread.totemNames = dataModel3
thread.totemCreatedConn = nil
dataModel3 = {}
thread.ancestryConns = dataModel3

str = function(...)
	local fn279
	local totemCreatedConn = thread.totemCreatedConn

	if totemCreatedConn then
		local v

		fn279 = function(...)
			thread.totemCreatedConn:Disconnect()
		end

		pcall(fn279)
		thread.totemCreatedConn = v
	end

	for totemCreatedConn, fn279 in ipairs(thread.ancestryConns) do
		pcall(function(...)
			fn279:Disconnect()
		end)
	end

	fn279 = thread.ancestryConns
	table.clear(fn279)
end

dataModel3 = nil

dataModel7 = function(...)
	thread.totemMap = {}
	thread.totemNames = {}

	pcall(function(...)
		local totemNames
		local totems = ReplicatedStorage:FindFirstChild("Totems")

		if not totems then
			return
		end

		for totems, totemNames in ipairs(totems:GetChildren()) do
			local isMatch = totemNames:IsA("ModuleScript")

			if isMatch then
				local ok, result = pcall(function(...)
					return require(totemNames)
				end)

				if ok then
					if type(result) == "table" then
						if result.Data then
							if result.Data.Id then
								local name = result.Data.Name

								if not name then
									name = totemNames.Name
								end

								thread.totemMap[name] = result.Data.Id
								table.insert(thread.totemNames, name)
							end
						end
					end
				end
			end
		end

		totemNames = thread.totemNames
		table.sort(totemNames)
	end)
end

dataModel2 = task.spawn

dataModel4 = function(...)
	local setOptions = dataModel7
	setOptions()
	setOptions = thread
	setOptions.selectedTotem = thread.totemNames[1]
	setOptions = dataModel3

	if setOptions then
		setOptions = dataModel3.SetOptions

		if setOptions then
			local tbl
			local v = dataModel3
			setOptions = dataModel3.SetOptions

			if 0 >= #thread.totemNames then
				tbl = { "No Totems Found" }
			else
				tbl = thread.totemNames

				if not tbl then
					tbl = { "No Totems Found" }
				end
			end

			setOptions(v, tbl)

			return
		end
	end
end

dataModel5 = _key0
dataModel5 = bit32.band(dataModel5 * 19336, 4294967295)
task.spawn(dataModel4)
tbl45 = tbl43
tbl44 = tbl43.AddDropdown
dataModel2 = tbl44
local tbl47 = { Title = "Totem Type" }
dataModel4 = thread.totemNames
dataModel4 = #dataModel4

if 0 >= dataModel4 then
	dataModel4 = { "Loading..." }
else
	dataModel4 = thread.totemNames

	if not dataModel4 then
		dataModel4 = { "Loading..." }
	end
end

tbl47.Options = dataModel4
tbl47.Default = nil
dataModel5 = bit32.bxor(dataModel, 460634102)
dataModel8 = dataModel5

dataModel5 = function(selectedTotem)
	thread.selectedTotem = selectedTotem

	if bit32.bxor(dataModel8, 385908301) == 524887658 then
		return
	end

	dataModel8 = bit32.bxor(dataModel8, 2298940037)
end

fn177 = _key0
fn177 = bit32.bor(fn177 + 2577356904, 0)
fn177 = bit32.bxor(dataModel8, fn177)
dataModel8 = fn177
tbl47.Callback = dataModel5
tbl44 = tbl44(tbl45, tbl47)
dataModel3 = tbl44
dataModel2 = { Title = "Refresh Totem List" }

dataModel9 = function(...)
	local setOptions = dataModel7
	setOptions()
	setOptions = dataModel3

	if setOptions then
		setOptions = dataModel3.SetOptions

		if setOptions then
			local tbl
			local v = dataModel3
			setOptions = dataModel3.SetOptions

			if 0 >= #thread.totemNames then
				tbl = { "No Totems Found" }
			else
				tbl = thread.totemNames

				if not tbl then
					tbl = { "No Totems Found" }
				end
			end

			setOptions(v, tbl)

			return
		end
	end
end

dataModel5 = tbl43
dataModel4 = tbl43.AddButton
dataModel2.Callback = dataModel9
dataModel4(dataModel5, dataModel2)
dataModel2 = { Title = "Enable Auto Spawn", Default = false, NoSave = true }

dataModel9 = function(arg)
	local _key0, v1, v2, v3
	if not arg then
		thread.enabled = false
		v1 = str
		v1()
		v3 = dataModel6
		table.clear(v3)
		v1 = thread.task

		if v1 then
			v3 = thread.task
			task.cancel(v3)
			v1 = thread
			v1.task = nil
		end

		v12:MakeNotify({ Title = "Auto Spawn Totem", Description = "Dihentikan.", Delay = 2 })

		return
	end

	v1 = thread.enabled

	if v1 then
		return
	end

	v1 = thread.data

	if not v1 then
		v3 = 329098956

		v2 = function(...)
			local v = thread
			local v2 = fn135()
			v.data = v2
		end

		v3 = 391726846
		pcall(v2)
		v1 = thread.data

		if not v1 then
			v1 = fn136
			v1 = v1()

			if v1 then
				v2 = thread
				v1 = v1.Client
				local v = v1:WaitReplion("Data")
				v2.data = v
			end
		end
	end

	v1 = thread.data

	if not v1 then
		warn("[AutoSpawn] Data belum siap!")

		return
	end

	v1 = dataModel13
	v2 = _key0
	v2 = v2 ~= 297188290
	v1 = v1.IsInitialized

	if not v1 then
		warn("[AutoSpawn] EventResolver belum siap!")

		return
	end

	v1 = str
	v1()
	v2 = 311720596

	v3 = function(...)
		local rE_TotemCreated = dataModel13.RE_TotemCreated

		if not rE_TotemCreated then
			return
		end

		local v = thread
		local onClientEvent = rE_TotemCreated.OnClientEvent

		rE_TotemCreated = onClientEvent:Connect(function(arg, arg2)
			if not thread.enabled then
				return
			end

			if not arg then
				return
			elseif arg2 then
				dataModel6[arg] = arg2
				local ancestryChanged = arg.AncestryChanged

				arg2 = ancestryChanged:Connect(function(...)
					local v1
					if arg.Parent then
						return
					end

					dataModel6[arg] = v1
					pcall(fn133)
				end)

				table.insert(thread.ancestryConns, arg2)

				return
			end
		end)

		v.totemCreatedConn = rE_TotemCreated
	end

	v2 = bit32.bxor(311720596, _key0 - 588073347)
	pcall(v3)
	thread.enabled = true
	v1 = thread

	local thread2 = task.spawn(function(...)
		while true do
			local humanoidRootPart = thread.enabled

			if not humanoidRootPart then
				break
			end

			humanoidRootPart = pcall
			local flag = false

			local function fn318(...)
				local ok, result = pcall(function(...)
					return thread.data:Get("TotemBoosts")
				end)

				if ok then
					if result then
						if 0 < #result then
							flag = true

							return
						end
					end
				end
			end

			pcall(fn318)
			local character = localPlayer.Character

			if character then
				local humanoidRootPart2
				humanoidRootPart = humanoidRootPart2
				local str = "HumanoidRootPart"
				humanoidRootPart2 = character:FindFirstChild("HumanoidRootPart")
				local humanoidRootPart4 = humanoidRootPart2

				if humanoidRootPart2 then
					local v, fn319
					str = v
					humanoidRootPart2 = pairs
					humanoidRootPart = pairs
					humanoidRootPart, fn318, fn319 = pairs(dataModel6)
					local humanoidRootPart3 = math.huge

					for humanoidRootPart, fn318 in humanoidRootPart, fn318, fn319 do
						if humanoidRootPart then
							humanoidRootPart2 = humanoidRootPart.Parent

							if humanoidRootPart2 then
								local handle
								humanoidRootPart2 = handle
								handle = humanoidRootPart:FindFirstChild("Handle")

								if not handle then
									handle = humanoidRootPart.PrimaryPart

									if not handle then
										continue
									end
								end

								local position = handle.Position
								handle = humanoidRootPart4.Position
								humanoidRootPart2 = (position - handle).Magnitude

								if humanoidRootPart2 >= humanoidRootPart3 then
									continue
								end

								str = fn318
								humanoidRootPart3 = humanoidRootPart2
							end
						else
							humanoidRootPart2 = humanoidRootPart
						end

						dataModel6[humanoidRootPart] = v
					end

					if str then
						humanoidRootPart = function(...)
							dataModel13.RE_TotemPickup:FireServer(str)
						end

						fn318 = v20
						fn318(humanoidRootPart)
						humanoidRootPart = task.wait
						task.wait(2)
					else
						humanoidRootPart = v

						fn319 = function(...)
							local ok = thread.totemMap
							local result = thread.selectedTotem
							local v = ok[result]

							if not v then
								return
							end

							ok, result = pcall(function(...)
								return thread.data:Get("Inventory")
							end)

							if ok then
								if result then
									ok = result.Totems

									if ok then
										for ok, result in pairs(result.Totems) do
											if result then
												if result.UUID then
													if tonumber(result.Id) == v then
														local count = result.Count

														if not count then
															ok = result.UUID
															humanoidRootPart = ok

															return
														end

														if not (1 > count) then
															ok = result.UUID
															humanoidRootPart = ok

															return
														end
													end
												end
											end
										end

										return
									end
								end
							end
						end

						pcall(fn319)

						if humanoidRootPart then
							fn319 = function(...)
								dataModel13.RE_SpawnTotem:FireServer(humanoidRootPart)
							end

							pcall(fn319)
						end
					end
				end
			end

			humanoidRootPart = task.wait
			task.wait(3)
		end
	end)

	v1.task = thread2
	v12:MakeNotify({ Title = "Auto Spawn Totem", Description = "Aktif.", Delay = 2 })
end

dataModel5 = tbl43
dataModel4 = tbl43.AddToggle
dataModel2.Callback = dataModel9
dataModel4(dataModel5, dataModel2)
dataModel2 = { Title = "Spawn Now" }

dataModel9 = function(...)
	local v2
	local data = thread.data

	if not data then
		data = pcall

		pcall(function(...)
			local v = thread
			local v2 = fn135()
			v.data = v2
		end)
	end

	data = thread.data

	if not data then
		return
	end

	data = v2

	pcall(function(...)
		local ok = thread.totemMap
		local result = thread.selectedTotem
		local v = ok[result]

		if not v then
			return
		end

		ok, result = pcall(function(...)
			return thread.data:Get("Inventory")
		end)

		if ok then
			if result then
				ok = result.Totems

				if ok then
					for ok, result in pairs(result.Totems) do
						if result then
							if result.UUID then
								if tonumber(result.Id) == v then
									local count = result.Count

									if not count then
										ok = result.UUID
										data = ok

										return
									end

									if not (1 > count) then
										ok = result.UUID
										data = ok

										return
									end
								end
							end
						end
					end

					return
				end
			end
		end
	end)

	if not data then
		return
	end

	pcall(function(...)
		dataModel13.RE_SpawnTotem:FireServer(data)
	end)
end

dataModel5 = tbl43
dataModel4 = tbl43.AddButton
dataModel2.Callback = dataModel9
dataModel4(dataModel5, dataModel2)
dataModel2 = tbl43
tbl34:AddSection("Spawn 4X Totem(Mix)[BETA]", false)

thread = {
	Vector3.new(-50.099998474121094, 0, -50.099998474121094),
	Vector3.new(50.099998474121094, 0, -50.099998474121094),
	Vector3.new(-50.099998474121094, 0, 50.099998474121094),
	Vector3.new(50.099998474121094, 0, 50.099998474121094),
}

n5 = {
	Enum.HumanoidStateType.Running,
	Enum.HumanoidStateType.Swimming,
	Enum.HumanoidStateType.Jumping,
	Enum.HumanoidStateType.GettingUp,
	Enum.HumanoidStateType.Freefall,
	Enum.HumanoidStateType.Landed,
	Enum.HumanoidStateType.Climbing,
	Enum.HumanoidStateType.FallingDown,
	Enum.HumanoidStateType.Physics,
	Enum.HumanoidStateType.Ragdoll,
	Enum.HumanoidStateType.PlatformStanding,
	Enum.HumanoidStateType.RunningNoPhysics,
	Enum.HumanoidStateType.StrafingNoPhysics,
	Enum.HumanoidStateType.Seated,
	Enum.HumanoidStateType.Flying,
}

v171 = {
	active = false,
	thread = nil,
	monitorThread = nil,
	stateConn = nil,
	holdConn = nil,
	noclipConn = nil,
	physicsSession = 0,
}
