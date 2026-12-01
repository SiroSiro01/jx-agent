-------------------------------------------------------------------------
-- FileName		:	head.lua
-- Editor		:	jxdocs.com
-- CreateTime	:	2004-12-28 13:44:25
-- Desc			:	jxser/server1/script/event/change_destiny/head.lua
-------------------------------------------------------------------------
Include("\\script\\maps\\checkmap.lua");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\lib\\file.lua");
Include("\\script\\lib\\string.lua");
Include("\\script\\global\\playerlist.lua");
IncludeLib("ITEM");
Include("\\script\\lib\\awardtemplet.lua");
IncludeLib("TONG");
Include("\\script\\tong\\tong_header.lua");
LEVEL_ALLOW = 80;
TRIEU_HOI_BANG_HOI_TASK_ID = 4003;
TRIEU_TAP_BANG_HOI_TIME_OUT =30;
function main(nItemIndex)
	local szTitle = "ThÇn hµnh phï cã thÓ ®Æt ®iÓm håi sinh, vµ còng cã thÓ ®i ®Õn n¬i thµnh thÞ trÊn nµo ®ã"

	local tbOpt =
	{
		{"§Õn Tr­êng B¹ch S¬n §«ng - Map Hßa B×nh",GoTruongBachSonDong},
		{"§Õn Tr­êng B¹ch S¬n T©y - Map Hßa B×nh",GoTruongBachSonTay},
		{"§Õn NguyÖt Ca MËt Cèc - Map Hßa B×nh",GoNguyetCaMatCoc},
		{"Xem NguyÖt Ca MËt Cèc - Map Hßa B×nh",ViewNguyetCaMatCoc},
		{"TriÖu håi bang héi.", TrieuHoiBangHoi},
		{"TriÖu håi ®éi nhãm.", TrieuHoiDoiNhom},
		--{"L­u l¹i vÞ trÝ hiÖn t¹i",LuuLaiViTriHienTai},
		--{"Quay vÒ chç cò(chç l­u gÇn ®©y).", QuayLaiViTriCu},
		--{"NhËn hç trî m¸u.", nhanmau},	
		--{"§i ®Õn vÞ trÝ kh¸c.",gopos_step2othermap},
		-- {"Duy chuyÓn nhanh ®Õn Boss §¹i Hoµng Kim." ,FindGoldBoss},
		{"Rêi khái.", no},
	}
	CreateNewSayEx(szTitle, tbOpt);
	return 1	
end

---Truong Bach Son Dong------------
function GoTruongBachSonDong() 

			

	if(CheckGotoMapFast() == 0) then
		local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
		if nItemCount < 1 then
			Msg2Player("<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>"); 
			Talk(1,"","<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>");
			return 1;
		end 
		local TL_LEVEL_REQUIRE = 80;
		if (GetLevel() < TL_LEVEL_REQUIRE) then
			Talk(1, "", "§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh");
			Msg2Player("<color=yellow>§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh.<color>"); 
			return 1;
		end

		w,x,y=GetWorldPos();
		if (w~=995) then 
			
			NewWorld(995,121*8,145*16)
		else 
			SetPos(121*8, 145*16); 
		end 
		SetRevPos(53);
		SetProtectTime(18*5)
		SetFightState(1);--Cho phÐp ®¸nh qu¸i
		SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
		ForbidChangePK(1);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
		ForbidEnmity(1);--CÊm ®å s¸t
		SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bÞ lªn PK
		
		Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Tr­êng B¹ch S¬n §«ng<color> thµnh c«ng."); 
		Msg2Player("[Th«ng b¸o]§©y lµ b¶n ®å hßa b×nh  <color=yellow>kh«ng ®å s¸t, kh«ng cõu s¸t ®­îc<color> mäi hµnh vi cè t×nh ph¸ game sÏ bÞ khãa tµi kho¶n vÜnh viÔn.");
	end

	
end 

---Truong Bach Son Tay------------
function GoTruongBachSonTay() 

	if(CheckGotoMapFast() == 0) then

		local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
		if nItemCount < 1 then
			Msg2Player("<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>"); 
			Talk(1,"","<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>");
			return 1;
		end 
		
		local TL_LEVEL_REQUIRE = 80;
		if (GetLevel() < TL_LEVEL_REQUIRE) then
			Talk(1, "", "§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh");
			Msg2Player("<color=yellow>§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh.<color>"); 
			return 1;
		end


		w,x,y=GetWorldPos();
		if (w~=996) then 
			
			NewWorld(996,198*8,196*16)
		else 
			SetPos(198*8, 196*16); 
		end 
		SetRevPos(53);
		SetProtectTime(18*5);
		SetFightState(1);--Cho phÐp ®¸nh qu¸i
		SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
		ForbidChangePK(1);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
		ForbidEnmity(1);--CÊm ®å s¸t
		SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bÞ lªn PK
		
		Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Tr­êng B¹ch S¬n T©y<color> thµnh c«ng."); 
		Msg2Player("[Th«ng b¸o]§©y lµ b¶n ®å hßa b×nh  <color=yellow>kh«ng ®å s¸t, kh«ng cõu s¸t ®­îc<color> mäi hµnh vi cè t×nh ph¸ game sÏ bÞ khãa tµi kho¶n vÜnh viÔn.");
	end
end 

---Nguyet Ca Mat Coc------------
function GoNguyetCaMatCoc() 

	if(CheckGotoMapFast() == 0) then

		local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
		if nItemCount < 1 then
			Msg2Player("<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>"); 
			Talk(1,"","<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>");
			return 1;
		end 
		
		local TL_LEVEL_REQUIRE = 80;
		if (GetLevel() < TL_LEVEL_REQUIRE) then
			Talk(1, "", "§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh");
			Msg2Player("<color=yellow>§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh.<color>"); 
			return 1;
		end
		local tbRoomData ={};
		local szPlayerName = GetName()
		local w,x,y=GetWorldPos();
		local tbWorld = DynamicExecute("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguworld.lua", "getglobal", "YueGeMiGuWorldNew")
		if (w~=997) then 
			
			Msg2Player("tbWorld.nRoomCount: "..tbWorld.nRoomCount);
			Msg2Player("tbWorld.nRoomLimit: "..tbWorld.nRoomLimit);
			if tbWorld.nRoomCount >= tbWorld.nRoomLimit then
				Msg2Player("B¶n ®å ®· ®Çy ng­êi")
				return
			end
			tbWorld.nRoomCount = tbWorld.nRoomCount + 1
			local nRoomId = -1
			for i = 1, tbWorld.nRoomLimit do
				if tbWorld.tbRoomSet[i] == nil then
					nRoomId = i
					break
				end
			end
			if nRoomId <= 0 then
				tbWorld.nRoomCount = tbWorld.nRoomCount - 1
				Msg2Player("B¶n ®å ®· ®Çy ng­êi, h·y nghØ ng¬i nhÐ");
				
				return
			end
			Msg2Player("RoomID: "..nRoomId);
			
			tbWorld.tbPlayer2RoomId[szPlayerName] = nRoomId;
			local tbNpcPos = tbWorld.tbRoomCenterPos[nRoomId];
			local tbRoomClass = DynamicExecute("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegeroom.lua", "getglobal", "YueGeRoomNew");
			tbWorld.tbRoomSet[nRoomId] = tbRoomClass:New(szPlayerName, nRoomId, tbNpcPos);		
			NewWorld(997, tbNpcPos[1]/32, tbNpcPos[2]/32);
			
			--TrieuHoiDoiNhomTheoToaDo(997, tbNpcPos[1]/32, tbNpcPos[2]/32);
		else 
			local nRoomId = tbWorld.tbPlayer2RoomId[szPlayerName]
			Msg2Player("RoomID: "..nRoomId);
			
			local tbNpcPos = tbWorld.tbRoomCenterPos[nRoomId];
			
			SetPos(tbNpcPos[1]/32, tbNpcPos[2]/32); 
		end 	
		
		
		--SetLogoutRV(1);
		--SetRevPos(53);
		--SetTempRevPos(53,1614*32,3189*32);
		--SetProtectTime(18*5);
		--SetFightState(1);--Cho phÐp ®¸nh qu¸i
		--SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
		--ForbidChangePK(1);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
		--ForbidEnmity(1);--CÊm ®å s¸t
		--SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bÞ lªn PK
		--SetDeathScript("\\script\\missions\\yuegedao\\nguyetcamatcoc\\playerdeath.lua");

		Msg2Player("B¹n di chuyÓn vÒ <color=yellow>NguyÖt Ca MËt Cèc<color> thµnh c«ng."); 
		Msg2Player("[Th«ng b¸o]§©y lµ b¶n ®å hßa b×nh  <color=yellow>kh«ng ®å s¸t, kh«ng cõu s¸t ®­îc<color> mäi hµnh vi cè t×nh ph¸ game sÏ bÞ khãa tµi kho¶n vÜnh viÔn.");
		ViewNguyetCaMatCoc();
	end
end 

---Truong Bach Son Tay------------
function ViewNguyetCaMatCoc() 

	

	local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
	if nItemCount < 1 then
		Msg2Player("<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>"); 
		Talk(1,"","<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh bµi hßa b×nh<color> ®Ó cã thÓ train trªn map nµy.<color>");
		return 1;
	end 
	
	local TL_LEVEL_REQUIRE = 80;
	if (GetLevel() < TL_LEVEL_REQUIRE) then
		Talk(1, "", "§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh");
		Msg2Player("<color=yellow>§¼ng cÊp nh©n vËt trªn "..TL_LEVEL_REQUIRE.." cÊp míi cã thÓ lªn map hßa b×nh.<color>"); 
		return 1;
	end
	local tbRoomData ={};

	local tbWorld = DynamicExecute("\\script\\missions\\yuegedao\\nguyetcamatcoc\\yuegemiguworld.lua", "getglobal", "YueGeMiGuWorldNew")
	Msg2Player("tbWorld.nRoomCount: "..tbWorld.nRoomCount);
	Msg2Player("tbWorld.nRoomLimit: "..tbWorld.nRoomLimit);
	if tbWorld.nRoomCount >= tbWorld.nRoomLimit then
		Msg2Player("B¶n ®å ®· ®Çy ng­êi")
		return
	end
	
	local nRoomId = -1
	for i = 1, tbWorld.nRoomLimit do
		if tbWorld.tbRoomSet[i] == nil then
			nRoomId = i
			--Msg2Player("RoomID: "..i);
		else
			nRoomId = i
			Msg2Player("RoomID: "..i.."-"..tbWorld.tbRoomSet[nRoomId].szPlayerName);
		end
		

	end
		
		
	
end 

function CheckGotoMapFast()
	local nTaskTemp = GetTaskTemp(20);
	--Msg2Player("nTaskTemp: "..nTaskTemp);
	local curtime = tonumber(GetLocalDate("%H"))*60 + tonumber(GetLocalDate("%S"));
	local nextround = nTaskTemp - curtime;
	--Msg2Player("nextround: "..nextround);
	if nextround > 0 and nextround <= 10 then 
		Talk(1,"","Thao t¸c qu¸ nhanh <enter>Cßn l¹i : <color=yellow>"..nextround.." gi©y.");
		return 1;
	else
		SetTaskTemp(20,0);
		
	end

	
	local curtime = tonumber(GetLocalDate("%H"))*60 + tonumber(GetLocalDate("%S")) + 10;
	SetTaskTemp(20,curtime);
	return 0;
end


--Hµm reload l¹i server kh«ng cÇn khëi ®éng l¹i GameServer
function GoMapRanomMenu()

	local szTitle = LENHBAI_ADMIN.."Xin chµo Admin <color=red>"..GetName().."<color>,Nh÷ng chøc n¨ng bªn d­íi cã thÓ gióp b¹n kiÓm tra Server hoÆc hæ trî ng­êi ch¬i.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
	local tbOpt =
		{
			{"NhËp ®­êng dÉn",GoMapRandom},	
			{"Ba L¨ng HuyÖn",GoBLH},	
			{"NguyÖt Ca §¶o",GoNguyetCaDao},
			{"§Õn Tr­êng B¹ch S¬n §«ng - Map Hßa B×nh",GoTruongBachSonDong},
			{"§Õn Tr­êng B¹ch S¬n T©y - Map Hßa B×nh",GoTruongBachSonTay},
			--{"§Õn Tr­êng B¹ch S¬n §«ng - Map Hßa B×nh", GoToAllMapRandomScript, {"Tr­êng B¹ch S¬n §«ng", 995,121,145}},
			--{"§Õn Tr­êng B¹ch S¬n T©y - Map Hßa B×nh", GoToAllMapRandomScript, {"Tr­êng B¹ch S¬n T©y", 996,197,197}},
			{"§Õn BÕn ThuyÒn PLD",GoPLD},
			{"§Õn BÕn ThuyÒn PLD 1",GoPLDBenThuyen1},
			{"§Õn BÕn ThuyÒn PLD 2",GoPLDBenThuyen2},
			{"§Õn BÕn ThuyÒn PLD 3",GoPLDBenThuyen3},
			{"§Õn MÆc B¾c Th¶o Nguyªn",GoMBTN},
			{"§Õn Vi S¬n §¶o",GoMapViSonDao},
			{"§Õn ChiÕn Long §éng",GoMapChienLongDong},
			{"§Õn Ngän nói Tr­êng B¹ch", GoToAllMapRandomScript, {"Ngän nói Tr­êng B¹ch", 934,193,197}},
			{"§Õn Khu vùc chuÈn bÞ", GoToAllMapRandomScript, {"Khu vùc chuÈn bÞ", 963,200,200}},
			{"§Õn V« Danh MËt C¶nh", GoToAllMapRandomScript, {"V« Danh MËt C¶nh", 967,204,201}},
			{"§Õn NguyÖt Ca §¶o", GoToAllMapRandomScript, {"NguyÖt Ca §¶o", 968,198,198}},
			{"§Õn NguyÖt Ca MËt Cèc", GoToAllMapRandomScript, {"NguyÖt Ca §¶o", 969,199,199}},----969, 1597, 3198  NguyÖt Ca MËt Cèc
			{"§Õn NguyÖt Ca MËt Cèc 2", GoToAllMapRandomScript, {"NguyÖt Ca §¶o", 969,216,212}},----969, 1597, 3198  NguyÖt Ca MËt Cèc
			----{"Trë L¹i",ChucNangAdmin},
			{"Tho¸t"},
		}
	

		
	--local tbGoToMapData = new(KTabFile,"/settings/item/chengshidahongbao_demo.txt","tbGoToMapData");

	--Msg2Player("Count: " .. tbGoToMapData:getRow());
	--for i=1,tbGoToMapData:getRow() do
	--	local name = tbGoToMapData:getCell("Name",i);
	--	local nW = tbGoToMapData:getCell("W",i);
	--	local nX = tbGoToMapData:getCell("X",i);
	--	local nY = tbGoToMapData:getCell("Y",i);
		
	--	Msg2Player("<color=green>name: <color><color=gold>" .. name);
	--	tinsert(tbOpt, {"§Õn ".. name, GoToAllMapRandomScript})
		
	--end
	--tbGoToMapData:release();

	SayEx(szTitle, tbOpt);	
end  


---Tham sè truyÒn vµo gåm Tªn Map, ID Map, X, Y------------
function GoToAllMapRandomScript(name, nW, nX, nY) 
	w,x,y=GetWorldPos();
	if (w~=nW) then 
		SetFightState(1)
		NewWorld(nW,nX*8,nY*16)
	else 
		SetPos(nX*8, nY*16); 
	end 

	
	Msg2Player("<color=green>B¹n di chuyÓn ®Õn <color=gold>"..name.."<color> thµnh c«ng."); 
end 


---Ve BLH------------
function GoBLH() 
	FixLoiThanHanhPhu();
	w,x,y=GetWorldPos();
	if (w~=53) then 
		SetFightState(0);
		NewWorld(53,200*8,200*16);
	else 
		SetPos(203*8, 199*16); 
	end 

	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Ba L¨ng HuyÖn<color> thµnh c«ng."); 
end 


function FixLoiThanHanhPhu()
	local PlayerIndex = GetTaskTemp(246);
	CallPlayerFunction(PlayerIndex, DisabledUseTownP, 0);
	DisabledUseTownP(0);
	return CallPlayerFunction(PlayerIndex, Say, "B¹n ®· ®­îc Fix lçi ThÇn Hµnh Phï, h·y kiÓm tra l¹i b¹n nhÐ !", 0);
end
function GoNguyetCaDao() 
	w,x,y=GetWorldPos();
	if (w~=968) then 
		SetFightState(1)
		NewWorld(968,198*8,198*16)
	else 
		SetPos(198*8, 198*16); 
	end 

	
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Ba L¨ng HuyÖn<color> thµnh c«ng."); 
end 
---Ve BLH------------
function GoPLD() 
	w,x,y=GetWorldPos(); 
	if (w~=336) then 		
		NewWorld(336,144*8,189*16);
	else 
		SetPos(144*8, 189*16); 
	end 
	--FixLoiThanHanhPhu();
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Phong L¨ng §é<color> thµnh c«ng."); 
end 

---Ve BLH------------
function GoPLDBenThuyen1() 
	w,x,y=GetWorldPos(); 
	if (w~=337) then 		
		NewWorld(337,200*8,200*16);
	else 
		SetPos(200*8, 200*16); 
	end 
	--FixLoiThanHanhPhu();
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>BÕn ThuyÒn Phong L¨ng §é 1<color> thµnh c«ng."); 
end 

function GoPLDBenThuyen2() 
	w,x,y=GetWorldPos(); 
	if (w~=338) then 		
		NewWorld(338,200*8,200*16);
	else 
		SetPos(200*8, 200*16); 
	end 
	--FixLoiThanHanhPhu();
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>BÕn ThuyÒn Phong L¨ng §é 2<color> thµnh c«ng."); 
end 


function GoPLDBenThuyen3() 
	w,x,y=GetWorldPos(); 
	if (w~=339) then 		
		NewWorld(339,200*8,200*16);
	else 
		SetPos(200*8, 200*16); 
	end 
	--FixLoiThanHanhPhu();
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>BÕn ThuyÒn Phong L¨ng §é 2<color> thµnh c«ng."); 
end 
---Ve MÆc B¾c Th¶o Nguyªn------------
function GoMBTN() 
	w,x,y=GetWorldPos(); 
	if (w~=341) then 
		SetFightState(0) ;
		local tbPos = {
			{1265,2493},
			{1281,2502},
			{1291,2546},
			{1289,2482},
		};
		local nrand = random(getn(tbPos));
		NewWorld(341, tbPos[nrand][1], tbPos[nrand][2]);
		
	else 
	

		local tbPos = {
			{1265,2493},
			{1281,2502},
			{1291,2546},
			{1289,2482},
		};
		local nrand = random(getn(tbPos));
		SetPos( tbPos[nrand][1], tbPos[nrand][2]) 
	end 
	--FixLoiThanHanhPhu();
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>MÆc B¾c Th¶o Nguyªn<color> thµnh c«ng."); 
end 

---Ve BLH------------
function GoMapViSonDao() 
	w,x,y=GetWorldPos() 
	if (w~=342) then 		
		
		NewWorld(342, 1178, 2412);
	else 
		SetPos(1182, 2416) ;
	end 
	SetFightState(1); 
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>Vi S¬n §¶o<color> thµnh c«ng."); 
end 
function GoMapChienLongDong()
	local TB_ENTER_POS_MAP = 
    {
    	{959,1690,3154},
    	{959,1427,2995},
    	{959,1552,2988},
    };
	
	local nCount = getn(TB_ENTER_POS_MAP);
	local nRand = random(1,nCount);
	if nRand >= 1 and nRand <= nCount then
		NewWorld(unpack(TB_ENTER_POS_MAP[nRand]));
		SetFightState(1);
		SetProtectTime(18*3);
		AddSkillState(963, 1, 0, 18*3);
	end

end
function GoMapRandom()
	--969, 1597, 3198  NguyÖt Ca MËt Cèc
	local nPreItemId = GetTaskTemp(SYSCFG_PREVIOUS_GO_MAP_SELECT_VALUE);
	local nStrHint = "342,1178,2412";--"Thiªn Phô S¬n"
	if(nPreItemId == nil or nPreItemId == 0) then
		nStrHint = "342,1178,2412";--"Thiªn Phô S¬n"
	else 
		nStrHint = nPreItemId..",1178,2412";
	end
	--Msg2Player(nPreItemId);	

	--g_AskClientStringEx(nDefaultString, nMinLen, nMaxLen, szTitle, pData)
	g_AskClientStringEx(nStrHint,1,9000,"NhËp Code:",{GoMapRandomScript}) ;
end

function GoMapRandomScript(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);--so thanh phan chuoi

	if (n ~= 3) then 
		Talk(1, "", format("Sai Item Code. ThiÕu tr­êng yªu cÇu <color=yellow>%s<color>",n)); 
		return 
	end
	

	local nW = tonumber(szICode[1]); --921
	local nX = tonumber(szICode[2]); --1560
	local nY = tonumber(szICode[3]); --3104
	
	NewWorld(nW, nX, nY);

	SetTaskTemp(SYSCFG_PREVIOUS_GO_MAP_SELECT_VALUE, nW + 1);	
end
---Ve BLH------------
function GoMapLuyenSkill() 
	local tbUseOnlyInMap = 
	{
		--586,587,588,589,590,591,592,593,594,595,596,597,598,599,600,601,602,603,604,
		2	
	}
	w,x,y=GetWorldPos() 
	nRandomMapIndex = random(1, getn(tbUseOnlyInMap));
	if (w~=nRandomMapIndex) then 		
		NewWorld(tbUseOnlyInMap[nRandomMapIndex],326*8,224*16) 
	else 
		SetPos(326*8, 224*16) 
	end 
	Msg2Player("B¹n di chuyÓn vÒ <color=yellow>B¶n ®å luyÖn skill<color> thµnh c«ng.".. nRandomMapIndex); 
end 


function TrieuHoiDoiNhom() 

	if (GetTeamSize() > 1 and IsCaptain() ~= 1) then
		Say("<color=gold>Xin lçi, cÇn ph¶i lµ ®éi tr­ëng míi cã thÓ triÖu håi thµnh viªn!", 0);
		Msg2Player("<color=gold>Xin lçi, cÇn ph¶i lµ ®éi tr­ëng míi cã thÓ triÖu håi thµnh viªn!");
		return 0
	end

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
	return 0
end



function TrieuHoiDoiNhomTheoToaDo(nW,nX,nY) 

	if (GetTeamSize() > 1 and IsCaptain() ~= 1) then
		Say("<color=gold>Xin lçi, cÇn ph¶i lµ ®éi tr­ëng míi cã thÓ triÖu håi thµnh viªn!", 0);
		Msg2Player("<color=gold>Xin lçi, cÇn ph¶i lµ ®éi tr­ëng míi cã thÓ triÖu håi thµnh viªn!");
		return 0
	end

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
	return 0
end

function TrieuHoiBangHoi()
	local nW,nX,nY = GetWorldPos();-- vÞ trÝ hiÖn t¹i cña bang chñ

	local nFightMode = GetFightState();
	--Msg2Player("nFightMode: ".. nFightMode);
	local nPreservedPlayerIndex = PlayerIndex;
	local myTong = GetTong();
	--Msg2Player("myTong: ".. myTong);
	local nBuildFund = 5000
	local _, nTongID = GetTongName();

	--Msg2Player("nW: ".. nW);
	if(nW == 246) then
		Msg2Player("<color=gold>§ang ë §¶o TÈy Tñy, kh«ng thÓ sö dông tÝnh n¨ng nµy.");
		return 1
	end

	--Msg2Player("nTongID: ".. nTongID);
	if(nTongID == 0) then
		Msg2Player("<color=gold>Ch­a gia nhËp bang héi, kh«ng thÓ sö dông tÝnh n¨ng nµy.");
		return 1
	end
	
	
	local figure = TONGM_GetFigure(nTongID, GetName());
	local nCurDateTime = tonumber(GetLocalDate("%d%H%M%S"));
	local nPreDateTime = tonumber(GetTask(TRIEU_HOI_BANG_HOI_TASK_ID));
	
	Msg2Player("nCurDateTime: ".. nCurDateTime);
	Msg2Player("nPreDateTime: ".. nPreDateTime);
	local nDistanceDateTime = nCurDateTime - nPreDateTime;
	Msg2Player("nDistanceDateTime: ".. nDistanceDateTime .. " gi©y");
	if(nDistanceDateTime < TRIEU_TAP_BANG_HOI_TIME_OUT and nDistanceDateTime >= 0 ) then
		Msg2Player("<color=yellow>Bang Chñ kh«ng thÓ sö dông tÝnh n¨ng nµy liªn tôc, chê "..(TRIEU_TAP_BANG_HOI_TIME_OUT - nDistanceDateTime) .." gi©y.");
		return 1;
	end

	--Msg2Player("myTong: ".. myTong);
	--Msg2Player("nTongID: ".. nTongID);
	--Msg2Player("nCurDateTime: ".. nCurDateTime);
	if (figure == TONG_MASTER)then--nÕu lµ bang chñ míi sö dông ®­îc

		SetTask(TRIEU_HOI_BANG_HOI_TASK_ID,nCurDateTime);--l­u thêi gian gÇn nhÊt sö dông tÝnh n¨ng

		for nPlayerIndex, player in PlayerList.m_Map do
			if nPlayerIndex ~= nPreservedPlayerIndex then

				PlayerIndex = nPlayerIndex;
				local tTong = GetTong();-- lÊy tªn bang héi cña ng­êi ch¬i
				local ntTongID = GetTongName();
				if tTong == myTong and ntTongID ~= "" and ntTongID ~= nil then
					--Msg2Player("tTong: ".. tTong);
					local szTitle = format("<color=green>Th«ng b¸o: Bang chñ ra lÖnh triÖu håi %s tham gia ho¹t ®éng, b¹n cã <color=yellow>%d gi©y<color> ®Ó chÊp nhËn", GetName(), TRIEU_TAP_BANG_HOI_TIME_OUT);
					Msg2Player(szTitle);
					local tbOpt =
					{		
						{"ChÊp nhËn lÖnh triÖu håi", TrieuHoiBangHoiAccept, {nCurDateTime, nTongID,nW,nX,nY,nFightMode}},
						{"Ta ®ang bËn, ®Ó sau ®i.", TrieuHoiBangHoiDeny},	
						
					}
					CreateNewSayEx(szTitle, tbOpt);
				end

				--SetTimer(TIMER_FRAME2TIME,MISSION_WAITTIMER);
		
			else 
				Msg2Player("<color=Gold>B¶ng chñ ®· ra lÖnh triÖu tËp trong "..TRIEU_TAP_BANG_HOI_TIME_OUT.." gi©y! B¶ng chñ h¹n chÕ duy chuyÓn ®Ó lÖnh triÖu tËp hoµn tÊt"); 
			end;		


		end
		PlayerIndex = nPreservedPlayerIndex;
		return 0;
	else
		Msg2Player("ChØ cã bang chñ míi sö dông ®­îc chøc n¨ng nµy.");
		return 1;
	end	
end

function TrieuHoiBangHoiAccept(nCurDateTime, nTongID,nW,nX,nY,nFightMode)
	
	--Msg2Player("nCurDateTime: ".. nCurDateTime);
	local nCurDateTimeNow = tonumber(GetLocalDate("%d%H%M%S"));
	--Msg2Player("nCurDateTimeNow: ".. nCurDateTimeNow);
	local nDistance = nCurDateTimeNow - nCurDateTime;
	
	--Msg2Player("nDistance: ".. nDistance .. " gi©y");

	--Msg2Player("nTongID: ".. nTongID);
	if(nDistance < TRIEU_TAP_BANG_HOI_TIME_OUT) then
		
		--Msg2Player("nPlayerTongID: ".. nPlayerTongID);
		SetFightState(nFightMode);
		NewWorld(nW, nX, nY);
	else

		Msg2Player("<color=yellow> Qu¸ "..TRIEU_TAP_BANG_HOI_TIME_OUT.." gi©y, triÖu tËp v« hiÖu.");
		return 1;
	end
	
	
end

function TrieuHoiBangHoiDeny()
	
end