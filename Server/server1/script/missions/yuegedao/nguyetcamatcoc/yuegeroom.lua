Include("\\script\\missions\\basemission\\lib.lua")
Include("\\script\\lib\\timerlist.lua")
Include("\\script\\lib\\player.lua")

YueGeRoomNew = {}
YueGeRoomNew.nMapId = 997
YueGeRoomNew.tbNpcList = {
	
}

function YueGeRoomNew:RecordNpcId(nNpcIndex)
	self.nNpcId = nNpcIndex
end





function YueGeRoomNew:Init(szPlayerName, nRoomId, tbNpcPos)
	self.nRoomId = nRoomId
	self.nNpcId = nil
	self.tbNpcPos = tbNpcPos
	self.szPlayerName = szPlayerName	
	local nPlayerIndex = SearchPlayer(self.szPlayerName)
	CallPlayerFunction(nPlayerIndex, Msg2Player, "<color=yellow>Ng≠¨i c„ th” l≠u lπi Nguy÷t Ca MÀt CËc 15 phÛt, xin Æπi hi÷p h∑y næm bæt thÍi gian! <color>")
end


function YueGeRoomNew:New(szPlayerName, nRoomId, tbNpcPos)
	local tb = {}
	for key, value in self do
		tb[key] = value
	end
	tb:Init(szPlayerName, nRoomId, tbNpcPos)
	return tb
end

function YueGeRoomNew:Destroy()
	self.nRoomId = nil
	self.tbNpcPos = nil
	self.szPlayerName = nil
	if self.nNpcId ~= nil and self.nNpcId > 0 then
		DelNpc(self.nNpcId)
		self.nNpcId  = nil
	end
	
end