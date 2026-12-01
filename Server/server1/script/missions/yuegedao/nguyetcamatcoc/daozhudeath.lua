Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguworld.lua")
Include("\\script\\lib\\player.lua")

function OnTimer(nNpcIndex, nTimeOut) 
	local nRoomId = GetNpcParam(nNpcIndex, 1)
	local tbRoom = YueGeMiGuWorldNew.tbRoomSet[nRoomId]
	tbRoom:ChangeNpc(nNpcIndex, 0)
end

function OnDeath(nNpcIndex)
	local nState = GetNpcParam(nNpcIndex, 2)
	local szPlayerName = GetName()
	local nRoomId = YueGeMiGuWorldNew.tbPlayer2RoomId[szPlayerName]
	local tbRoom = YueGeMiGuWorldNew.tbRoomSet[nRoomId]
	tbRoom:ChangeNpc(nNpcIndex, 1)
end
