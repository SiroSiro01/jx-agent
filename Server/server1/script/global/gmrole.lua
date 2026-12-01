Include("\\script\\dailogsys\\dailogsay.lua")
Include("\\script\\activitysys\\functionlib.lua")
Include("\\script\\global\\namcung\\hotrogm.lua")
Include("\\script\\global\\namcung\\gmquanlyserver\\quanly.lua");
Include("\\script\\GM_Tool\\dispose_item.lua");
Include("\\script\\global\\auto_check_map.lua");
Include("\\script\\global\\htsiro.lua");--su dung ham cua htsiro.lua
LENHBAI_ADMIN = "<npc>LÖnh Bµi: "
tbGmRole = {}
tbGmRole.nPak = curpack()
tbGmRole.tbAccount = 
{
    ["admin1"] = 
    {
        "GameMaster1",
        "GameMaster101",
        "GameMaster102",
        "GameMaster103",
        "GameMaster104",
    },
    ["admin2"] = 
    {
        "GameMaster2",
        "GameMaster201",
        "GameMaster202",
        "GameMaster203",
        "GameMaster204",
    },
    ["admin3"] = 
    {
        "GameMaster3",
        "GameMaster301",
        "GameMaster302",
        "GameMaster303",
        "GameMaster304",
    },
    ["admin4"] = 
    {
        "GameMaster4",
        "GameMaster401",
        "GameMaster402",
        "GameMaster403",
        "GameMaster404",
    },
    ["123456"] = 
    {
        "123456",
        "GameMaster1111",
        "GameMaster001",
        "GameMaster002",
        "GameMaster003",
        "GameMaster004",
    },
    ["htsiro1"] = -- Thêm tài kho?n c?a b?n
    {
        "htsiro" -- Thêm nhân v?t c?a b?n
    }
}
tbGmRole.tbSkill = 
{
	732,
	733
}
--kiem tra minh phai admin khong
function tbGmRole:CheckAccountAndRoleName()
	local szAccount = GetAccount()
	local szName = GetName()
	local tbRoleList = self.tbAccount[szAccount]
	if tbRoleList then
		for i=1, getn(tbRoleList) do
			if tbRoleList[i] == szName then
				return 1
			end
		end
	end
end

function tbGmRole:Change2GM()
	if not self:CheckAccountAndRoleName() then
		return
	end
	for i=1, getn(self.tbSkill) do
		AddMagic(self.tbSkill[i], 1)
	end
	
	local nLevel = GetLevel()
	if nLevel < 120 then
		ST_LevelUp(120-nLevel)
	end
	SetFightState(0)
	SetCamp(6)
	SetCurCamp(6)
	if CalcFreeItemCellCount() >= 1 then
		local nItemIndex = AddItem(6,1,4257,1,0,0)
		SetItemBindState(nItemIndex, -2)
	end
	
end
--------------------------------------------------------
function CreateNewSayEx(szTitle, tbOpt, nPage)
    local nSelectPerPage = 8 -- S? dòng menu t?i ?a trên m?i trang
    local nTotalSelect = getn(tbOpt) -- T?ng s? l?a ch?n trong menu

    if nPage == nil then
        nPage = 1 -- M?c ??nh là trang ??u tiên
    end

    local nStart = (nPage - 1) * nSelectPerPage + 1 -- B?t ??u t? dòng nào
    local nEnd = nStart + nSelectPerPage - 1 -- K?t thúc ? dòng nào

    if nStart > nTotalSelect then
        return -- N?u không có dòng nào ?? hi?n th?, thoát
    end

    if nEnd > nTotalSelect then
        nEnd = nTotalSelect -- Gi?i h?n k?t thúc trong t?ng s? l?a ch?n
    end

    local tbSayOpt = {}
    for i = nStart, nEnd do
        tinsert(tbSayOpt, {tbOpt[i][1], tbOpt[i][2], tbOpt[i][3]})
    end

    -- X? lý các nút ?i?u h??ng
    if nPage > 1 then
        -- N?u không ph?i trang ??u tiên, thêm nút "Trang Tr??c"
        tinsert(tbSayOpt, {"< Trang tr­íc", CreateNewSayEx, {szTitle, tbOpt, nPage - 1}})
    end

    if nEnd < nTotalSelect then
        -- N?u còn trang ti?p theo, thêm nút "Trang Sau"
        tinsert(tbSayOpt, {"Trang sau >", CreateNewSayEx, {szTitle, tbOpt, nPage + 1}})
    end

    -- Hi?n th? menu
    SayEx(szTitle, tbSayOpt)
end

function tbGmRole:GMC_Menu()
	dofile("script/global/gmrole.lua");--load tu dong khong can reload server

	if not self:CheckAccountAndRoleName() then
		Msg2Player("B¹n kh«ng ph¶i admin, kh«ng thÓ sö dông lÖnh bµi nµy");
		return
	end
	-- player task 1: 6000 ->ID: 4000 _> 20
	SetTaskTemp(2,0);
	SetTaskTemp(3,0);
	SetTaskTemp(200,0);
	SetTaskTemp(201,0);

	w,x,y=GetWorldPos();
	SubWorld = SubWorldID2Idx(w);--maplist.ini
	SubName=SubWorldName(SubWorld);

	local szTitle = "<npc><color=red>Hæ trî GM<color>: <color=orange>"..GetName().." <color>.<enter><color=yellow>Vâ L©m TruyÒn Kú<color><enter><color=red>C÷u Niªn T­¬ng Phïng<color>.<enter><color=Yellow>Hoan nghªnh c¸c anh hïng hµo kiÖt... ! <color><enter>Script GM By <color=orange>Vâ L©m TruyÒn Kú<color> - <color=green>https://www.facebook.com/groups/jxdocs<color><enter><color=red>VÞ TrÝ<color>:<color=orange>ID:<color><color=orange>"..w.."<color>-<color=red>"..SubName.."<color>-Täa ®é X/Y:<color=yellow> "..x.."<color>/<color=cyan>"..y.."<color>"
	local tbOpt =
	{
		{"Reload file", ReLoadScript},
		{"Gäi hµm tõ htsiro", HtsiroNhanDieuKienBangHoiScript},--goi ham tu htsiro.lua
		{"NhËn kü n¨ng hç trî admin - håi phôc - ch¹y nhanh",NhanHoTroKyNangAdminScript},
		{"LÊy lÔ bao tiÒn ®ång", LayLeBaoTienDong},
		{"LÊy TÈy Tñy Kinh", LayTayTuyKinh},
		{"LÊy VP theo ID", g_AskClientStringEx, {"25", 0, 10, "Nhap ID dong:", {LayVPTheoID}}},
		{"LÊy lÖnh bµi hßa b×nh 30 ngµy", LayLenhBaiHoaBinh30Ngay},
		{"LÊy 1.000 tiÒn ®ång", Nhan1000Xu},
		{"LÊy 1.000 v¹n", Nhan1000Van},
		{"Fix lçi xuÊt s­", XuatSu},
		{"Chøc N¨ng Bang Héi",ChucNangBangHoi},	
		{"Th«ng tin ng­êi ch¬i map hßa b×nh",QuanLyThongTinNguoiChoiMapHoaBinh}, 
		{"Há trî GM Test Server", gmtest},
		{"Qu¶n lý gamer", QLG}, 
		{"DÞch chuyÓn tøc thêi", g_AskClientStringEx, {"53,200,201", 0, 256, "Map,X,Y", {self.DenDD, {self}} }}, 
		{"T×m vÞ trÝ nh©n vËt", g_AskClientStringEx, {GetName(), 0, 300, "Tªn nh©n vËt", {self.FindRole, {self}} }}, 
		{"Hç trî ®iÓm c¸c lo¹i",hotro},
		{"NhËn m¸u",NhanVatPhamKhac},	
		{"Céng ®iÓm nhanh",CongDiemNhanh},	
		{"LÊy vËt phÈm", g_AskClientStringEx, {"0,10,9,1,0,0", 0, 256, "Th«ng sè ITEM", {self.TaoItem, {self}} }},
		{"GM hiÖn th©n",DelSkill,{733}},
		{"GM Èn th©n",AddSkill,{733}},
		--{"LÊy Skills", g_AskClientStringEx, {"1200,20", 0, 256, "ID Skill", {self.AddSkill, {self}} }}, 
		--{"Xãa Skills", g_AskClientStringEx, {"1200", 0, 300, "ID Skill", {self.DelSkill, {self}} }},
		--{"LÊy danh s¸ch Skills", g_AskClientStringEx, {"1200,1210", 0, 256, "ID Skill", {self.AddDSSkill, {self}} }}, 
		--{"Xãa danh s¸ch Skills", g_AskClientStringEx, {"1,1500", 0, 256, "ID Skill", {self.DelDSSkill, {self}} }}, 
		
	}
	CreateNewSayEx(szTitle, tbOpt)
end



function HtsiroNhanDieuKienBangHoiScript()
--	htsiro:NhanDieuKienBangHoiScript();
	htsiro:callboss_incity();
end
----------BANG HOI--------------
Include("\\script\\global\\repute_head.lua");
Include("\\script\\misc\\league_cityinfo.lua");
function ChucNangBangHoi()
	local strTongName = GetTongName();
	if (strTongName == nil or strTongName == "") then
		local szTitle = LENHBAI_ADMIN.."Xin chµo Admin <color=red>"..GetName().."<color>,Nh÷ng chøc n¨ng bªn d­íi cã thÓ gióp b¹n kiÓm tra Server hoÆc hæ trî ng­êi ch¬i.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
		local tbOpt =
			{
				{"NhËn §iÒu KiÖn T¹o Bang Héi",NhanDieuKienBangHoiScript},
				{"Gia NhËp Bang Héi",GiaNhapBangHoiScript},
				{"T¹o Bang Héi",TaoBangHoiScript},
				----{"Trë L¹i",main},
				{"Tho¸t"},
			}
		SayEx(szTitle, tbOpt);
		
	else
		Say("§¹i hiÖp ®· cã bang héi råi ".. strTongName,0)
	end
end

function NhanDieuKienBangHoiScript()	
	SetCamp(4)
	SetCurCamp(4)
	AddRepute(1000); -- Danh vong
	FuYuan_Start();
	FuYuan_Add(1000);
	AddLeadExp(2000000000); -- tµi l·nh ®¹o
	AddEventItem(195)
	if GetLevel() <= 100 then
		for i=1,100 do
			AddOwnExp(100000000)
		end
	end
	Msg2Player("<color=yellow>Ng­¬i ®· héi ®ñ tÊt c¶ ®iªu kiÖn ®Ó t¹o Bang Héi!<color>")
end
function GiaNhapBangHoiScript()
	if  GetCamp() ~= 4 then
		if GetLevel() <= 100 then
				for i=1,100 do
					AddOwnExp(100000000)
				end
			end
			SetCamp(4)
			SetCurCamp(4)
	Msg2Player("<color=yellow>Gia nhËp Bang héi thµnh c«ng!<color>")
	else
	end
end
function TaoBangHoiScript()
	Tong_name,oper = GetTong()
	if (oper == 0) and (GetTask(99) == 1) then
		Say("Kiªm hiÖp ch­ëng m«n nh©n:Khai s¸ng bang héi, më réng b¸ nghiÖp." ,2,"B¾t ®Çu dùng bang/Direct_CreateTong","§îi ta mét chót/wait_a_moment")
	elseif (oper == 0) and (GetCamp() == 4) and (GetLevel() >= 50) and (GetReputeLevel(GetRepute()) >= 6) and (GetLeadLevel() >= 30) and (HaveItem(195) == 1) then
		Talk(6,"create_pay", "Ng­êi ch¬i: Kiªm hiÖp ch­ëng m«n nh©n, xin hái ta ph¶i lµm nh­ thÕ nµo míi ca thÓ khai t«ng lËp ph¸i trë thµnh Bang chñ ®©y?", "Kiªm hiÖp ch­ëng m«n nh©n: §Çu tiªn ng­¬i ph¶i cã ®ñ n¨ng lùc l·nh ®¹o, cã 16 ng­êi cïng chÝ h­íng cïng ng­¬i lËp bang, tr¶i qua 3 ngµy Kh¶o NghiÖm Kú ", "Ch­ëng m«n nh©n:  NÕu trong 3 ngµy cã ng­êi rêi bang th× néi trong 3 ngµy ®ã ng­¬i ph¶i t×m ng­êi kh¸c thay thÕ.", "Ch­ëng m«n nh©n:  Ng­¬i ph¶i cã ®ñ tµi l·nh ®¹o vµ tÝn vËt ®ã lµ Nh¹c V­¬ng KiÕm", "Ng­êi ch¬i: Nh¹c V­¬ng Kiªm ? Ng­êi nãi lµ thanh kiªm nµy µ ? ", "Kiªm hiÖp ch­ëng m«n nh©n : Th× ra lµ ng­¬i ®· cã nã... Kh«ng tÖ, qu¶ nhiªn tuæi trÎ tµi cao!!! ")
	else	
		i = random(0,1)
		if (i == 0) then
			Talk(1,"", "Kiªm hiÖp ch­ëng m«n nh©n: Nªu nh­ muèn thµnh lËp bang héi, ng­¬i cã thÓ v× nã bá ra 1 l­îng lín thêi gian, søc lùc cïng t©m huyÕt, kh«ng thÓ n÷a ®­êng hñy bá." )
		else
			Talk(6,"", "Kiªm hiÖp ch­ëng m«n nh©n:  Ng­¬i muèn hái ®iÒu kiÖn lËp bang µ? §Ó ta nãi cho ng­¬i râ.", "Kiªm hiÖp ch­ëng m«n nh©n: ®Çu tiªn ph¶i xuÊt x­,  tiªp theo ng­¬i kh«ng thÓ ë bÊt kú bang héi nµo kh¸c, ng­¬i nhÊt ®inh ph¶i cã danh väng giang hå, cuèi cïng lµ tµi l·nh ®¹o ph¶i h¬n 30 cÊp.", "Kiªm hiÖp ch­ëng m«n nh©n: Sau ®ã ®i chiÕn tr­êng t×m mét thanh Nh¹c V­¬ng Kiªm lµm bang chñ tÝn vËt lµ ®­îc råi.")
		end
	end
end

function create_pay()
	Say("Kiªm hiÖp ch­ëng m«n nh©n: Ng­¬i cÇn lÖ phi lµ 100 v¹n l­îng b¹c." ,2,"Kh«ng thµnh vÊn ®ª, ta cã ®em 100v l­îng ®©y! /create_pay_yes","Ta kh«ng ®em ®ñ tiªn råi. /create_pay_no")
end
function create_pay_yes()
	if (GetCash() >= 1000000) then
		Pay(1000000)		
		DelItem(195)		
		SetTask(99,1)				
		Direct_CreateTong()		
	else
		Talk(1,"", "Kiªm hiÖp ch­ëng m«n nh©n: ViÖc duy tr× bang héi rÊt tèn kÐm, ng­êi ph¶i cè g¾ng cïng mäi ng­êi tÝch gãp ®Ó Bang Héi ®­îc giµu m¹nh. ")	end
end

function Direct_CreateTong()
	CreateTong(1)				
end


function Nhan1000Xu()
	for i =1,10 do
		AddStackItem(100,4,417,1,1,0,0,0);	-- nhan 1000 tien dong
	end
end



function Nhan1000Van()
	local money= 1000*10000;
	local giatrikv=money/10000;
	Earn(money);
	Msg2Player(format("B¹n nhËn ®­îc <color=yellow>%s v¹n<color>.",giatrikv))
end

function XuatSu()
	if  GetCamp() ~= 4 then	
		SetCamp(4)
		SetCurCamp(4)
							
	else
		Say("Ng­¬i lµ s¸t thñ kh«ng thÓ thùc hiÖn mÖnh lÖnh!")
	end
	-- player_Faction = GetFaction();
	-- if (player_Faction ~= "cuiyan" and 
	-- player_Faction ~= "emei" and 
	-- player_Faction ~= "tangmen" and
	-- player_Faction ~= "wudu" and 
	-- player_Faction ~= "tianwang" and 
	-- player_Faction ~= "shaolin" and 
	-- player_Faction ~= "wudang" and 
	-- player_Faction ~= "kunlun" and 
	-- player_Faction ~= "gaibang" ) then	
	-- 	return
	-- end
	-- faction_out()
end
function LayLenhBaiHoaBinh30Ngay()	
	local nHSDEND=30*60*24;--30 ngµy thêi h¹n sö dông
	
	local tb_award = {
	
		{szName = "LÖnh bµi hßa b×nh", tbProp = {6,1,4380,1,0,0},nCount=1, nExpiredTime=nHSDEND},
		
	}	
	tbAwardTemplet:GiveAwardByList(tb_award, "LÖnh bµi hßa b×nh Admin");
end

-- nhan vat nhan ky nang ho tro di train, hoi mau
function NhanHoTroKyNangAdminScript()
	local nMaxLevelSupport = 200;
	if GetLevel() <= nMaxLevelSupport then 
		AddSkillState(512,20,1,24*60*60*18); --chay nhanh 60 phut
		AddSkillState(527,5,1,24*60*60*18); --hoi sinh luc 60 phut
		AddSkillState(313,5,1,24*60*60*18) ; 	--Hµo quang t¨ng kh¸ng tÝnh 60 phut
		AddSkillState(314,12,1,24*60*60*18);	 --Hµo quang t¨ng Sinh lùc vµ Néi lùc 60 phut
		AddSkillState(546,1,1,24*60*60*18)	;	 --Rong bay	 60 phut
		Talk(1, "", "B¹n sÏ ®­îc nhËn hæ trî kü n¨ng nµy ®Õn cÊp ".. nMaxLevelSupport);		
		--tbAwardTemplet:GiveAwardByList(tbItem, "PhÇn th­ëng t©n thñ");
	else
		Talk(1, "", "B¹n ®· v­ît qu¸ cÊp "..nMaxLevelSupport.. ", kh«ng ®­îc hç trî n÷a nhÐ!");
	end
end	

----VP KHAC------------
local VPKHAC =
{
	{szName="Håi Thiªn T¸i T¹o LÔ Bao", tbProp={6,1,2527,0,0,0}},
	{szName="§¹i Lùc Hoµn LÔ Hép", tbProp={6,1,2517,0,0,0}},
	{szName="ThËp Toµn §¹i Bæ", tbProp={6,1,1399,0,0,0}},
}
function NhanVatPhamKhac()
	local szTitle = LENHBAI_ADMIN.."Xin chµo Admin <color=red>"..GetName().."<color>,Nh÷ng chøc n¨ng bªn d­íi cã thÓ gióp b¹n kiÓm tra Server hoÆc hæ trî ng­êi ch¬i.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
	local tbOpt = {}
	local nCount = getn(%VPKHAC)
	local szOption = ""
	for i=1, nCount do
		szOption = format("NhËn %s", %VPKHAC[i].szName)
		tinsert(tbOpt, {szOption, get_itemKhac, {i}})
	end
	tinsert(tbOpt, {"Trë VÒ", NhanVatPham})
	tinsert(tbOpt, {"Tho¸t"})
	SayEx(szTitle, tbOpt)
end

function get_itemKhac(nIndex)
	local nMaxCount = CalcFreeItemCellCount()
	g_AskClientNumberEx(0, nMaxCount, "NhËp Sè L­îng:", {get_item_Khac, {nIndex}})
end

function get_item_Khac(nIndex, nCount)
	if nCount <= 0 then
	return
	end
	if CalcFreeItemCellCount() < nCount then
	Talk(1, "", format("Hµnh trang cÇn Ýt nhÊt <color=yellow>%d<color> « trèng", nCount))
	return
	end
	local szLogTitle = format("[liguan]get_free_item_%s", %VPKHAC[nIndex].szName)
	tbAwardTemplet:GiveAwardByList(%VPKHAC[nIndex], szLogTitle, nCount)
end
--Tang Diem Nhanh
function CongDiemNhanh()
	local tbOpt = 
	{
		{"T¨ng søc m¹nh.", add_prop_str},
		{"T¨ng th©n ph¸p.", add_prop_dex},
		{"T¨ng sinh khÝ.", add_prop_vit},
		{"T¨ng néi c«ng.", add_prop_eng},
		{"Tho¸t."}
	}
	SayEx("<npc>Xin mêi chän tiÒm n¨ng cÇn t¨ng!", tbOpt)
end
function add_prop_str()
	AskClientForNumber("enter_str_num", 0, GetProp(), "Mêi nhËp chØ sè søc m¹nh: ");
end
function add_prop_dex()
	AskClientForNumber("enter_dex_num", 0, GetProp(), "Mêi nhËp chØ sè th©n ph¸p: ");
end
function add_prop_vit()
	AskClientForNumber("enter_vit_num", 0, GetProp(), "Mêi nhËp chØ sè sinh khÝ:");
end
function add_prop_eng()
	AskClientForNumber("enter_eng_num", 0, GetProp(), "Mêi nhËp chØ sè néi c«ng: ");
end
function enter_str_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
        Msg2Player("Kh«ng ®ñ ®iÓm tiÒm n¨ng ®Ó céng.");
		return
	end
	AddStrg(n_key);
    Msg2Player("Céng thµnh c«ng <color=yellow>"..n_key.."<color> ®iÓm søc m¹nh.");
end
function enter_dex_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
        Msg2Player("Kh«ng ®ñ ®iÓm tiÒm n¨ng ®Ó céng.");
		return
	end
	AddDex(n_key);
    Msg2Player("Céng thµnh c«ng <color=yellow>"..n_key.."<color> ®iÓm th©n ph¸p.");
end
function enter_vit_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
        Msg2Player("Kh«ng ®ñ ®iÓm tiÒm n¨ng ®Ó céng.");
		return
	end
	AddVit(n_key);
    Msg2Player("Céng thµnh c«ng <color=yellow>"..n_key.."<color> ®iÓm sinh khÝ.");
end
function enter_eng_num(n_key)
	if (n_key < 0 or n_key > GetProp()) then
        Msg2Player("Kh«ng ®ñ ®iÓm tiÒm n¨ng ®Ó céng.");
		return
	end
	AddEng(n_key);
    Msg2Player("Céng thµnh c«ng <color=yellow>"..n_key.."<color> ®iÓm néi c«ng.");
end



--Hµm reload l¹i server kh«ng cÇn khëi ®éng l¹i GameServer
function ReLoadScript()
	local szTitle = LENHBAI_ADMIN.."Xin chµo Admin <color=red>"..GetName().."<color>,Nh÷ng chøc n¨ng bªn d­íi cã thÓ gióp b¹n kiÓm tra Server hoÆc hæ trî ng­êi ch¬i.\n\n<pic=137> Online    : <color=green>"..GetPlayerCount().."<color>"
	local tbOpt =
		{
			{"NhËp ®­êng dÉn",ReLoadScriptCustom},	
			{"Reload LÖnh bµi admin(--script--global--gmrole.lua)",ReLoadScriptLenhBaiAdminGMRole},
			{"Reload lÖnh bµi hßa b×nh(lenh_bai_hoa_binh.lua)",ReloadScriptLenhBaiHoaBinh},
			{"Reload Qu¶ huy hoµng(great_night_head.lua)",ReloadQuaHuyHoangScript},
			{"Reload Tói kinh nghiÖm D· TÈu",ReLoadScriptTuiKinhNghiemDaTau},
			{"Reload Hoa §¨ng(hoadang--hoadang_head.lua.lua)",ReLoadScriptSuKienHoaDang},
			{"Reload Hç Trî T©n Thñ Script",ReLoadHoTroTanThuScript},
			{"Reload V­ît ¶i",ReloadVuotAiScript},					
			{"Reload Liªn §Êu ",ReloadLienDauScript},	
			{"Reload ThÈm C©u Script",ReLoadThamCauScript},				
			{"Reload LÔ Quan Script",ReLoadLeQuanScript},	
			{"Reload LÖnh bµi admin(--script--global--lbadmin.lua)",ReLoadScriptLenhBaiAdmin},
			{"Reload LÖnh bµi master(--script--global--lbmaster.lua)",ReLoadScriptLenhBaiMaster},	
			{"Reload Vâ L©m Minh Chñ(--script--bonusvlmc--killmonster.lua)",ReLoadScriptVoLamMinhChu},
			{"Reload System Config",ReLoadSystemConfigScript},			
			{"Reload All Script",ReLoadAllScript},	
			{"Find Boss(--script--global--findboss.lua)",ReLoadScriptFindBoss},
			{"Reload Goi Boss(--script--global--namcung--tinhnang--goiboss.lua)",ReLoadScriptGoiBoss},
			--{"Reload Tèng Kim Script",ReLoadTongKimScript},		
			--{"Reload Thî RÌn Script",ReLoadThoRenScript},	
			--{"Reload BossDeath Script",ReLoadBossDeathScript},								
			--{"Thî RÌn HK(--script--global--findboss.lua)",ReLoadScriptThorenHK},			
			--{"Find Boss(--selective_skill_translife4.lua)",ReLoadScriptTranlife},
			--{"LÖnh bµi su_gia_hoat_dong(--global--application-su_gia_hoat_dong.lua)",ReLoadScriptSuGiaHoatDong},
			--{"LÖnh bµi tong_quan_su_kien(--script--global--application-tong_quan_su_kien.lua)",ReLoadScriptTongQuanSuKien},
			--{"LÖnh bµi chuyenmonphai(--script--global--application--su_gia_mon_phai.lua)",ReLoadScriptSuGiaMonPhai},
			--{"baucua(--script--global--baucua.lua)",ReLoadScriptBauCua},--can phai co de tesst
					
			{"Trë L¹i",main},
			{"Tho¸t"},
		}
		SayEx(szTitle, tbOpt);		
end  


function ReLoadTongKimScript()	
	
	local Link = "//script/battles/battlejoin.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	
	
	Link = "/script/battles/marshal/smalltimer.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/battles/battlehead.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end 


function ReLoadThoRenScript()	
	
	local Link = "//script/global/application/ductrangbi.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end


	Link = "/script/item/adev/ghep_manh_hoang_kim_than_long.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
	Link = "/script/lib/composeex.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
end 


function ReLoadThamCauScript()	
	
	local Link = "//script/global/npc/npc_tham_cau.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	
	Link = "/script/item/adev/ghep_ngua_than_long.lua";--jxser/server1/script/item/adev/ghep_ngua_than_long.lua
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/lib/composeex.lua";--jxser/server1/script/lib/composeex.lua
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	
end 


function ReLoadHoTroTanThuScript()	
	
	local Link = "//script/global/system/hotrotanthu/hotro.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end


	
end 

function ReloadQuaHuyHoangScript()	
	
	local Link = "//script/event/great_night/great_night_head.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
	
	
	Link = "/script/event/great_night/great_night_head_dau_truong_sinh_tu.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end 

function ReLoadVuotAiScript()	
	
	local Link = "//script/missions/challengeoftime/include.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	
	Link = "/script/missions/challengeoftime/npc_death.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
end 

function ReLoadLienDauScript()	
	
	local Link = "//script/missions/leaguematch/npc/officer.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

end 



function ReLoadLeQuanScript()	
	
	local Link = "//script/global/npc_le_quan.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
end 

--§©y lµ tËp tin cÊu h×nh toµn bé hÖ thèng, më / ®ãng tÝnh n¨ng, tØ lÖ, ID....
function ReLoadSystemConfigScript()	
	
	local Link = "//script/global/systemconfig.lua";
	local ReloadScript = LoadScript(Link);
	Msg2Player(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
end 

--§©y lµ tËp tin quy ®Þnh
function ReLoadBossDeathScript()
	
	
	local Link = "//script/missions/boss/bossdeath.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end


	Link = "/script/missions/boss/smallbossdeath.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/global/feature/boss/bigbossdeath.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end


	Link = "/script/global/feature/boss/smallbossdeath.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end 

function ReLoadAllScript()

	
	local Link = "//script/global/seasonnpc.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/bonusvlmc/killmonster.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
	Link = "/script/bonusvlmc/func_check.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/bonusvlmc/func_quest999.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
	
	Link = "/script/bonusvlmc/fucmain.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/global/npc/volamminhchu.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_kimphong.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_hiepcot.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_thienhoang.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_nhutinh.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_honganh.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end


	Link = "/script/item/adev/hoangkimtrangbibaoruong_dinhquoc.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	Link = "/script/item/adev/hoangkimtrangbibaoruong_anbang.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

	
	Link = "/script/item/goldbag_exp.lua";
	ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end

end
--/home/jxser/server1/script/global/gm_support.lua
function ReLoadScriptLenhBaiAdminGMRole()
	local Link = "//script/global/gmrole.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

--/home/jxser/server1/script/global/gm_support.lua
function ReloadScriptLenhBaiHoaBinh()
	local Link = "/script/item/lenh_bai_hoa_binh.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end


--/home/jxser/server1/script/global/gm_support.lua
function ReLoadScriptLenhBaiAdmin()
	local Link = "//script/global/lbadmin.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end
--/home/jxser/server1/script/global/lbmaster.lua
function ReLoadScriptLenhBaiMaster()
	local Link = "//script/global/lbmaster.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end
function ReLoadScriptBauCua()
	local Link = "//script/global/application/baucua/baucua.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

--/script/item/goldbag_exp.lua
function ReLoadScriptTuiKinhNghiemDaTau()
	local Link = "//script/item/goldbag_exp.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

function ReLoadScriptGoiBoss()
	local Link = "/script/global/namcung/tinhnang/goiboss.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

function ReLoadScriptFindBoss()
	local Link = "//script/global/findboss.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

function ReLoadScriptVoLamMinhChu()
	local Link = "//script/bonusvlmc/killmonster.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end
function ReLoadScriptSuKienHoaDang()
	local Link = "//script/jackie/event/hoadang/hoadang_head.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

function ReLoadScriptThorenHK()
	local Link = "//script/global/application/ductrangbi.lua"; --/home/jxser/server1/script/global/application/ductrangbi.lua
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end


function ReLoadScriptTranlife()
	local Link = "//script/vng_feature/selective_skill_translife4.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end


function ReLoadScriptSuGiaHoatDong()
	local Link = "//script/global/application/su_gia_hoat_dong.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end



function ReLoadScriptTongQuanSuKien()
	local Link = "//script/global/application/tong_quan_su_kien.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end

function ReLoadScriptSuGiaMonPhai()
	
	local Link = "//script/global/application/su_gia_mon_phai.lua";
	local ReloadScript = LoadScript(Link);
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..Link.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..Link.."");
	end
end


--Hµm reload l¹i server kh«ng cÇn khëi ®éng l¹i GameServer
function ReLoadScriptCustom()
	
    return AskClientForString("ReLoadScriptCustomScript", "", 1, 500, "<#>NhËp ®­êng dÉn")
end  
function ReLoadScriptFast()
	
    return AskClientForString("ReLoadScriptCustomScript", "", 1, 500, "<#>NhËp ®­êng dÉn")
end 

function ReLoadScriptCustomScript(Link)
	local ReloadLink = gsub(Link, "jxser/server1/","/");
	local ReloadScript = LoadScript(ReloadLink);	
	if (FALSE(ReloadScript )) then
		Msg2Player("XuÊt hiÖn lçi, kh«ng thÓ Reload!<enter><color=yellow>"..ReloadLink.."");
	else
		Msg2Player("<color=green>Reload thµnh c«ng Script<color><enter><color=blue>"..ReloadLink.."");
	end
end
--=======================Quan ly gamer====================================
function QLG() 
Quanly_player(sel)
--Say("Xin Chän Chø N¨ng?:",4,"Xem nh©n vËt ®ang online/Show",
					--"Xem Thong Tin Gamer (1~100)/Show100",
					--"Xem Thong Tin Gamer (101~200)/Show200",
					--"Xem Thong Tin Gamer (201~300)/Show300",
					--"Kick ra chèng Rollback/kickall",
					--"Quan Ly Gamer/chaozuo",
					--"Quan Ly Exp/quanlyexpsv",
					--"Gia Tang Chuyen Sinh/adminnnn",
				--	"Thoat./")
end 
--function Show()
--for i=1,GetPlayerCount() do
	--gmidx=PlayerIndex
	--PlayerIndex=i
	--TarName=GetName()
	--PlayerIndex=gmidx
                --  local W,X,Y=GetWorldPos()
                --  local nX = X/8
               --   local nY=Y/16
	--Msg2Player("ID "..i.." Ten "..TarName.." t¹i täa ®é "..nX.."/"..nY.." t¹i mapID "..W.."");
--end
--end;

--function kickall()
	--for i=1,GetPlayerCount() do
		--gmidx=PlayerIndex
		--PlayerIndex=i
		--KickOutSelf()
		--PlayerIndex=gmidx
	--end
--end; 

--function quanlyexpsv()
--Say("Admin anh muèn g×?:",5,
	            ---"x2 Exp Server/#expsv(2)",
		--"x3 Exp Server/#expsv(3)",
		--"x4 Exp Server/#expsv(4)",
		--"x5 Exp Server/#expsv(5)",
		--"Exp Tro Lai Nhu Cu/#expsv(1)",
		--"Thoat./")
--end
--function expsv(x)
--AddSkillState(440, 1, 1, 64800);
--SetGlbMissionV(27,x)
--AddGlobalCountNews("Server ®ang Exp Trong Qu¸ Tr×nh Tu LuyÖn !",3)
--end
--==========================================================================================================
function tbGmRole:AddDSSkill(szPos)
       local tbPos = lib:Split(szPos, ",")
       local s = tonumber(tbPos[1])
       local e = tonumber(tbPos[2])
      for i=s,e do AddMagic(i,20) end
end 

function tbGmRole:DelDSSkill(szPos) 
      local tbPos = lib:Split(szPos, ",")
       local s = tonumber(tbPos[1])
       local e = tonumber(tbPos[2])
      for i=s,e do DelMagic(i) end
end 

function tbGmRole:AddSkill(szPos)
       local tbPos = lib:Split(szPos, ",")
       local id = tonumber(tbPos[1])
       local cap = tonumber(tbPos[2])
      AddMagic(id,cap)
end

function tbGmRole:DelSkill(szPos) 
      local idskill = tonumber(szPos) 
      DelMagic(idskill) 
end 

function tbGmRole:NewWorld(szPos) 
local tbPos = lib:Split(szPos, ",") 
local nMapId = GetWorldPos()
local m = tonumber(tbPos[1]) 
local x =  tonumber(tbPos[2]) 
local y =  tonumber(tbPos[3]) 
if nMapId == m then 
SetPos(x, y) 
else 
NewWorld(m, x, y)
	SetProtectTime(18*3) --ÈýÃë±£»¤Ê±¼ä
	AddSkillState(963, 1, 0, 18*3)  
end 

end 

function tbGmRole:DenDD(szPos) 
local tbPos = lib:Split(szPos, ",") 
local nMapId = GetWorldPos()
local m = tonumber(tbPos[1]) 
local x =  tonumber(tbPos[2])*8 
local y =  tonumber(tbPos[3])*16 
if nMapId == m then 
SetPos(x, y) 
else 
NewWorld(m, x, y) 
	SetProtectTime(18*3) --ÈýÃë±£»¤Ê±¼ä
	AddSkillState(963, 1, 0, 18*3)  
end 
end

function tbGmRole:FindRole(szName) 
local nPlayerIndex = PlayerIndex 
local nPak = usepack(self.nPak) 
CallPlayerFunction(nPlayerIndex, QueryWiseManForSB, "tbGmRole_Finded", "tbGmRole_UnFind", 0, szName); 
usepack(nPak) 
end 


function tbGmRole:Finded(szTargetName, szMapName, nSubWorldID, nPosX, nPosY)
	local toadox = nPosX/8;
	local toadoy = nPosY/16;
	local szTitle = format("<color=yellow>%s<color>: §ang ë <color=yellow>%s<color>  täa ®é <color=red>%d / %d<color>,               Map <color=red>%d<color>", szTargetName, szMapName,toadox,toadoy,nSubWorldID) 
	local tbOpt = 
	{ 
		{"§­a ta ®Õn ng­êi ®ã",self.NewWorld, {self, format("%d,%d,%d",nSubWorldID, nPosX, nPosY)}},
		{"KÕt thóc ®èi tho¹i"} 
	} 
	CreateNewSayEx(szTitle, tbOpt) 
end 


function tbGmRole_Finded(TargetName, MoneyToPay, LifeMax, ManaMax, PKValue, PlayerLevel, MapName, nPosX, nPosY, nSex, nWorldRank, nSubWorldID, nFightMode, bTargetProtect)
	tbGmRole:Finded(TargetName, MapName, nSubWorldID, nPosX, nPosY)
end

function tbGmRole_UnFind(TargetName, MoneyToPay)
	Talk(1, "", format("<#16082>%s", TargetName))
end

function gmtest()
	namcung2()
end

function tbGmRole:TaoItem(szItem)
	local szICode = lib:Split(szItem, ",");
	local n = getn(szICode);
	if (n ~= 1) then
	if (n < 6) then Talk(1, "", format("Sai Item code. ThiÕu tr­êng d÷ liÖu. NhËp l¹i: <color=yellow>%s<color>",n)); return end
	if (n > 7) then Talk(1, "", format("Sai Item code. V­ît qu¸ tr­êng d÷ liÖu. NhËp l¹i: <color=yellow>%s<color>",n)); return end
	local itclass = tonumber(szICode[1]); 
	local ittype = tonumber(szICode[2]); 
	local itid = tonumber(szICode[3]); 
	local itlv = tonumber(szICode[4]); 
	local itseri = tonumber(szICode[5]); 
	local itluck = tonumber(szICode[6]); 
	local itmagic = tonumber(szICode[7]); 
	if (itlv < 0) then Talk(1, "", format("CÊp ®é mÆn ®å kh«ng ®­îc thÊp. NhËp l¹i: <color=yellow>%s<color>",itlv)); return end
	if (itlv > 10) then Talk(1, "", format("ChØ hæ trî cÊp 10. NhËp l¹i:<color=yellow>%s<color>",itlv)); return end
	if (itmagic == nil) then itmagic=0; end
	AddItem(itclass,ittype,itid,itlv,itseri,itluck,itmagic);
	else
	local EquipId = tonumber(szICode[1]); 
	AddGoldItem(0, EquipId);
	end
end


G_PlayerDailogData = {} --Dµnh cho hµm SayEX
function SayEx(nDesc,tbOpt,nSelectPerPage,nPage)
	if nDesc == "" or nDesc == nil then nDesc = " " end
	local nTotalSelect = getn(tbOpt)
	if nPage == nil then nPage = 1 end
	if nSelectPerPage == nil then nSelectPerPage = 10 end
	local nStart = (nPage - 1) * nSelectPerPage + 1
	local nEnd = nStart + nSelectPerPage - 1
	if nStart > nTotalSelect then
		return
	end
	if nEnd > nTotalSelect then
		nEnd = nTotalSelect
	end
	local tbSayOpt = {}
	for i=nStart, nEnd do
		tinsert(tbSayOpt,{tbOpt[i][1],tbOpt[i][2],tbOpt[i][3]})
	end
	if nStart > 1 then
		tinsert(tbSayOpt, {"Trang Tr­íc", SayEx, {nDesc,tbOpt,nSelectPerPage, nPage - 1}})
	end
	if nEnd < nTotalSelect then
		tinsert(tbSayOpt, {"Trang Sau ", SayEx, {nDesc,tbOpt,nSelectPerPage, nPage + 1}})
	end
	tinsert(tbSayOpt, {"KÕt thóc ®èi tho¹i"})
	G_PlayerDailogData[PlayerIndex] = tbSayOpt
	local tb = {}
	for i= 1, getn(tbSayOpt) do
		tinsert(tb, tbSayOpt[i][1].. format("/#g_DailogBack(%d)", i))
	end
	if type(nDesc) == "number" then
		Describe(nDesc, getn(tb), tb)
	else
		TaskSay("<dec>"..nDesc, tb)
	end
end
function g_DailogBack(nSelectId, nCount) --Hâ trî hµm SayEx
	local tbSayOpt = G_PlayerDailogData[PlayerIndex]
	G_PlayerDailogData[PlayerIndex] = nil
	
	if tbSayOpt and tbSayOpt[nSelectId] then
		local nParamCount = getn(tbSayOpt[nSelectId])
		if nParamCount == 1 then
			return
		elseif nParamCount == 2 then
			local pFun = tbSayOpt[nSelectId][2]
			pFun()
		elseif nParamCount == 3 then
			local pFun = tbSayOpt[nSelectId][2]
			local tbParam = tbSayOpt[nSelectId][3]
			
			call(pFun, tbParam)	
		end
	end
end
function LayLeBaoTienDong()
	local nItemIndex = AddItem(6,1,4378,1,0,0);
end

function LayTayTuyKinh()
	local nMaxCount = CalcFreeItemCellCount()
	if nMaxCount <= 0 then
		Talk(1, "", "Hµnh trang cÇn Ýt nhÊt <color=yellow>1<color> « trèng")
		return
	end
	g_AskClientNumberEx(1, nMaxCount, "NhËp Sè L­îng:", {NhanTayTuyKinh})
end

function NhanTayTuyKinh(nCount)
	if nCount == nil or nCount <= 0 then
		return
	end
	if CalcFreeItemCellCount() < nCount then
		Talk(1, "", format("Hµnh trang cÇn Ýt nhÊt <color=yellow>%d<color> « trèng", nCount))
		return
	end
	local tbItem = {szName="TÈy Tñy Kinh", tbProp={6,1,22,1,0,0}}
	tbAwardTemplet:GiveAwardByList(tbItem, "Admin Lay Tay Tuy Kinh", nCount)
end

-- Lay VP theo ID (so dong magicscript.txt)
-- Neu cap nhat magicscript.txt, chay lai: awk -f /tmp/gen_lookup.awk settings/item/004/magicscript.txt > script/global/magicscript_lookup.lua
function LayVPTheoID(szInput)
	local nLineID = tonumber(szInput)
	if nLineID == nil or nLineID < 2 then
		Msg2Player("ID khong hop le. Nhap so dong >= 2")
		return
	end
	dofile("script/global/magicscript_lookup.lua")
	if tbMagicScriptLookup == nil then
		Msg2Player("Khong load duoc magicscript_lookup.lua")
		return
	end
	local item = tbMagicScriptLookup[nLineID]
	if item == nil then
		Msg2Player(format("Khong tim thay dong %d", nLineID))
		return
	end
	local nMaxCount = CalcFreeItemCellCount()
	if nMaxCount <= 0 then
		Msg2Player("Hanh trang day")
		return
	end
	Msg2Player(format("VP: %s (%d,%d,%d)", item.szName, item.nGenre, item.nDetail, item.nParticular))
	g_AskClientNumberEx(1, nMaxCount, format("%s:", item.szName), {LayVPTheoID_Nhan, {item.nGenre, item.nDetail, item.nParticular, item.szName, nLineID}})
end

function LayVPTheoID_Nhan(nGenre, nDetail, nParticular, szName, nLineID, nCount)
	if nCount == nil or nCount <= 0 then
		return
	end
	if CalcFreeItemCellCount() < nCount then
		Talk(1, "", format("Hµnh trang cÇn Ýt nhÊt <color=yellow>%d<color> « trèng", nCount))
		return
	end
	local tbItem = {szName=szName, tbProp={nGenre, nDetail, nParticular, 1, 0, 0}}
	tbAwardTemplet:GiveAwardByList(tbItem, format("Admin LayVP ID%d", nLineID), nCount)
	Msg2Player(format("Da nhan %dx %s (dong %d)", nCount, szName, nLineID))
end
