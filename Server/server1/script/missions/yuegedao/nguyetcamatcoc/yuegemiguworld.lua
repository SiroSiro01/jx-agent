Include("\\script\\missions\\tianchimijing\\floor_templet\\game.lua")

YueGeMiGuWorldNew = Game:new()
YueGeMiGuWorldNew.nRoomCount = 0
YueGeMiGuWorldNew.nRoomLimit = 1
YueGeMiGuWorldNew.tbRoomSet = {}
YueGeMiGuWorldNew.tbPlayer2RoomId = {}
YueGeMiGuWorldNew.tbRoomCenterPos = {
	{51040, 139424},
}
YueGeMiGuWorldNew.szRoomCenterPosFilePath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\daozhu.txt"
YueGeMiGuWorldNew.szMapType = "NguyÖt Ca §¶o" --¸Ä±äµØÍ¼±íÊ¾

YueGeMiGuWorldNew.tbForbitItemType = --ÖØÔØ Î¥½ûµÀ¾ß
{
	"TRANSFER","MATE"
}

YueGeMiGuWorldNew.Player = {
	szPath = "\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguplayer.lua",
	szClassName = "YueGeMiGuPlayer",
}

YueGeMiGuWorldNew.PlayerEnterTrapTime = {
}

YueGeMiGuWorldNew.tbNpcTypeList = --npcµÄÀàÐÍ
{
	["NguyÖt Ca §¶o Chñ"] = 
	{
		nNpcId = 1849,
		szName = "NguyÖt Ca §¶o Chñ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\yuegedaozhu.txt",
		szScriptPath = "\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegedaozhu.lua",
	},
	["KiÕm Si"] = 
	{
		nNpcId = 1853,
		szName = "KiÕm Si",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\jianchi.txt",
	},
	["KiÕm Cuång"] = 
	{
		nNpcId = 1854,
		szName = "KiÕm Cuång",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\jiankuang.txt",
	},
	["Vâ l©m nh©n sÜ"] = 
	{
		nNpcId = 1855,
		szName = "Vâ l©m nh©n sÜ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\shenzhibuqingdewulingrenshi.txt",
	},
	["§ao Phñ"] = 
	{
		nNpcId = 1856,
		szName = "§ao Phñ",
		nLevel = 95,
		bNoRevive = 0,
		szPosPath = "\\settings\\maps\\yuegedao\\nguyetcamatcoc\\daozhu.txt",
	},

}
YueGeMiGuWorldNew.tbTrapList = 
{
--	["A1"] =
--	{
--		szPosPath = "",--TrapµãµÄ×ø±êÎÄ¼þ
--		szTrapFile = "",--Trap½Å±¾µÄÂ·¾¶
--	},
}

function YueGeMiGuWorldNew:AddRoomCenterPos()
	local szPosPath = self.szRoomCenterPosFilePath
	if (TabFile_Load(szPosPath, szPosPath) == 0) then
		print("Load TabFile Error!"..szPosPath)
		return 0
	end
	
	local nRowCount = TabFile_GetRowCount(szPosPath)
	for nRow=2, nRowCount do
		local nX = TabFile_GetCell(szPosPath, nRow, 1)
		local nY = TabFile_GetCell(szPosPath, nRow, 2)
		self.tbRoomCenterPos[nRow-1] = {nX, nY}
	end
	self.nRoomLimit = nRowCount - 1
end

function YueGeMiGuWorldNew:AddAllNpc()
	for key, value in self.tbNpcTypeList do
		self:AddANpc(key, value.szPosPath)
	end
end

function YueGeMiGuWorldNew:Start()
	print("YueGeMiGuWorldNew start");
	self:RegAll()
	self:AddAllTrap()
	self:AddAllNpc()
	self:AddRoomCenterPos()
end

YueGeMiGuWorldNew:AssociateMap(997)
YueGeMiGuWorldNew:SetForbitItem()

