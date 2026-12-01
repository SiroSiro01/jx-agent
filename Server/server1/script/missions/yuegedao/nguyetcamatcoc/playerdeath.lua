Include("\\script\\lib\\player.lua")

function OnDeath(Launcher)
	print("YueGeMiGuPlayer:OnDeath");	
	local szPlayerName = GetName()
	local tbWorld = DynamicExecute("\\script\\missions\\yuegedao\\yuegemigu\\yuegemiguworld.lua", "getglobal", "YueGeMiGuWorld")
	local nRoomId = tbWorld.tbPlayer2RoomId[szPlayerName];
	tbWorld.nRoomCount = tbWorld.nRoomCount - 1;	
	if nRoomId ~= nil then
		if tbWorld.tbRoomSet[nRoomId] ~= nil then
			tbWorld.tbRoomSet[nRoomId]:Destroy()
			tbWorld.tbRoomSet[nRoomId] = nil
		end
	end
	
end