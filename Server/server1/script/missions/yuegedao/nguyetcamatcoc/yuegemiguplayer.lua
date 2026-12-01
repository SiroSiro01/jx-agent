Include("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegeroom.lua");
Include("\\script\\missions\\basemission\\lib.lua");
Include("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguworld.lua");

Include("\\script\\lib\\player.lua")
YueGeMiGuPlayer = {}


function YueGeMiGuPlayer:OnEnterMap()
	local szPlayerName = GetName();
	print("YueGeMiGuPlayer:OnEnterMap " ..szPlayerName);	

	local nTeamSize = GetTeamSize();
	print("YueGeMiGuPlayer:OnDeath nTeamSize:" .. nTeamSize);

	local IsCaptainNumber = IsCaptain();
	print("YueGeMiGuPlayer:OnDeath IsCaptainNumber:"..IsCaptainNumber);

	
	SetLogoutRV(1);
	SetRevPos(53);
	SetTempRevPos(53,1614*32,3189*32);
	SetProtectTime(18*60);
	SetFightState(1);--Cho phÐp ®¸nh qu¸i
	SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
	ForbidChangePK(1);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
	ForbidEnmity(1);--CÊm ®å s¸t
	SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bÞ lªn PK
	SetDeathScript("\\script\\missions\\yuegedao\\nguyetcamatcoc\\playerdeath.lua");

	--NÕu lµ ®éi tr­ëng triÖu håi ®éi nhãm
	if (GetTeamSize() > 1 and IsCaptain() == 1) then
		local nW,nX,nY = GetWorldPos();
		local nFightMode = GetFightState();
		local nPreservedPlayerIndex = PlayerIndex;
		local nMemCount = GetTeamSize();
		if (nMemCount == 0 ) then
			Msg2Player("<color=gold>Xin lçi, ®éi nhãm ch­a thµnh lËp, kh«ng thÓ triÖu håi thµnh viªn!");
			Say("<color=gold>Xin lçi, ®éi nhãm ch­a thµnh lËp, kh«ng thÓ triÖu håi thµnh viªn!", 0);
			return 0
		end
		for i = 1, nMemCount do
			PlayerIndex = GetTeamMember( i );
			SetFightState(nFightMode);
			NewWorld(nW, nX, nY);
		end;
		PlayerIndex = nPreservedPlayerIndex;
		print("Trieu hoi doi nhom ok");
	end

end

function YueGeMiGuPlayer:OnLeaveMap()
	local szPlayerName = GetName();
	print("YueGeMiGuPlayer:OnLeaveMap "..szPlayerName);
	SetPunish(1);	
	SetTmpCamp(0);
	DisabledStall(0);
	SetFightState(0);
	SetDeathScript("");	--Reset phong
	local YueGeMiGuWorldNew = DynamicExecute("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguworld.lua", "getglobal", "YueGeMiGuWorldNew")	
	
	local nRoomId = YueGeMiGuWorldNew.tbPlayer2RoomId[szPlayerName]
	if nRoomId ~= nil then
		--NÕu ®éi tr­ëng rêi phßng th× míi tÝnh gi¶m 1 room 
		YueGeMiGuWorldNew.nRoomCount = YueGeMiGuWorldNew.nRoomCount - 1;
		if YueGeMiGuWorldNew.tbRoomSet[nRoomId] ~= nil then
			YueGeMiGuWorldNew.tbRoomSet[nRoomId]:Destroy()
			YueGeMiGuWorldNew.tbRoomSet[nRoomId] = nil
		end
	end	
	
end
function YueGeMiGuPlayer:OnDeath()
	print("YueGeMiGuPlayer:OnDeath "..szPlayerName);
	local nTeamSize = GetTeamSize();
	print("YueGeMiGuPlayer:OnDeath nTeamSize:" .. nTeamSize);

	local IsCaptainNumber = IsCaptain();
	print("YueGeMiGuPlayer:OnDeath IsCaptainNumber:"..IsCaptainNumber);
	
	if (GetTeamSize() > 1 and IsCaptain() == 1) then
		--TriÖu håi thµnh viªn vÒ hÕt khi ®éi tr­ëng chÕt
		local nW,nX,nY = GetWorldPos();
		local nFightMode = GetFightState();
		local nPreservedPlayerIndex = PlayerIndex;
		local nMemCount = GetTeamSize();
		if (nMemCount == 0 ) then
			Msg2Player("<color=gold>Xin lçi, ®éi nhãm ch­a thµnh lËp, kh«ng thÓ triÖu håi thµnh viªn!");
			Say("<color=gold>Xin lçi, ®éi nhãm ch­a thµnh lËp, kh«ng thÓ triÖu håi thµnh viªn!", 0);
			return 0
		end
		for i = 1, nMemCount do
			PlayerIndex = GetTeamMember( i );
			SetFightState(nFightMode);
			NewWorld(53, 200, 200);
		end;
		PlayerIndex = nPreservedPlayerIndex;
		print("Trieu hoi doi nhom ve ba lang huyen ok");		
	end
end
