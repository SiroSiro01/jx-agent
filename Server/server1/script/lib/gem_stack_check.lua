-- Helper: enforce splitting stacked Thuy Tinh (4,238..240) and Tinh Hong Bao Thach (4,353) before use/submit
if (not GEM_STACK_CHECK_HEAD) then
GEM_STACK_CHECK_HEAD = 1

function isTargetGemOrCrystal(nItemIdx, bCheckCrystal, bCheckRuby)
	if (not nItemIdx or nItemIdx <= 0) then
		return 0
	end
	local nGenre, nDetail = GetItemProp(nItemIdx)
	if (nGenre ~= 4) then
		return 0
	end
	if (bCheckCrystal == 1 and (nDetail == 238 or nDetail == 239 or nDetail == 240)) then
		return 1
	end
	if (bCheckRuby == 1 and nDetail == 353) then
		return 1
	end
	return 0
end

function getDefaultStackedGemMsg(bCheckCrystal, bCheckRuby)
	if (bCheckCrystal == 1 and bCheckRuby == 1) then
		return "Thñy Tinh vµ Tinh Hång B¶o Th¹ch ®ang xÕp chång! Vui lßng t¸ch lÎ thµnh tõng viªn råi míi sö dông hoÆc nép."
	elseif (bCheckCrystal == 1) then
		return "Thñy Tinh ®ang xÕp chång! Vui lßng t¸ch lÎ thµnh tõng viªn råi míi sö dông hoÆc nép."
	end
	return "Tinh Hång B¶o Th¹ch ®ang xÕp chång! Vui lßng t¸ch lÎ thµnh tõng viªn råi míi sö dông hoÆc nép."
end

function findStackedGemInArray(tbItems, bCheckCrystal, bCheckRuby)
	if (not tbItems) then
		return 0
	end
	local nCount = getn(tbItems)
	for i = 1, nCount do
		local nItemIdx = tbItems[i]
		if (isTargetGemOrCrystal(nItemIdx, bCheckCrystal, bCheckRuby) == 1 and GetItemStackCount(nItemIdx) > 1) then
			return 1
		end
	end
	return 0
end

function hasStackedGemInBag(bCheckCrystal, bCheckRuby)
	return findStackedGemInArray(GetRoomItems(0), bCheckCrystal, bCheckRuby)
end

function requireUnstackedGemInBag(bCheckCrystal, bCheckRuby, szCustomMsg)
	if (hasStackedGemInBag(bCheckCrystal, bCheckRuby) == 1) then
		local szMsg = szCustomMsg
		if (not szMsg) then
			szMsg = getDefaultStackedGemMsg(bCheckCrystal, bCheckRuby)
		end
		Talk(1, "", szMsg)
		return 0
	end
	return 1
end

function requireUnstackedGemInGiveUI(nCount, bCheckCrystal, bCheckRuby, szCustomMsg)
	if (not nCount or nCount <= 0) then
		return 1
	end
	for i = 1, nCount do
		local nItemIdx = GetGiveItemUnit(i)
		if (isTargetGemOrCrystal(nItemIdx, bCheckCrystal, bCheckRuby) == 1 and GetItemStackCount(nItemIdx) > 1) then
			local szMsg = szCustomMsg
			if (not szMsg) then
				szMsg = getDefaultStackedGemMsg(bCheckCrystal, bCheckRuby)
			end
			Talk(1, "", szMsg)
			return 0
		end
	end
	return 1
end

end
