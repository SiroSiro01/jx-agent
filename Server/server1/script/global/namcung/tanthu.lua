IncludeLib("SETTING");
Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\activitysys\\functionlib.lua");
Include("\\script\\lib\\log.lua");
Include("\\script\\lib\\awardtemplet.lua");
Include("\\script\\global\\fuyuan.lua");
Include("\\script\\global\\gmrole.lua");
Include("\\script\\global\\namcung\\hotrogm.lua");
Include("\\script\\global\\namcung\\xephang\\top10_all.lua");
Include("\\script\\task\\partner\\education\\swordking_people.lua");
Include("\\script\\global\\namcung\\hotrotanthu\\doiraclayvk.lua");
Include("\\script\\GM_Tool\\dispose_item.lua");

local tbGMAccount = {"123456", "admin1", "admin2", "admin3", "admin4"}

function main()
	dofile("script/global/namcung/tanthu.lua");		
		str = "Chµo mõng c¸c b¹n ®· tham gia thÕ giíi <color=red>Vâ L©m TruyÒn Kú<color> ®­îc ph¸t triÓn bëi <color=green>Vâ L©m TruyÒn Kú<color> mäi chi tiÕt xin liªn hÖ <color=green>https://www.facebook.com/groups/jxdocs<color> ®Ó nhËn ®­îc sù hæ trî khi cÇn thiÕt."
		AddGlobalCountNews(str, 1);
	local szAccount = GetAccount();
	
	--	Talk(1, "", "<color=yellow>Vâ L©m TruyÒn Kú<color><enter><color=red>C÷u Niªn T­¬ng Phïng<color>.<enter>Hoan nghªnh c¸c anh hïng hµo kiÖt... ! <enter>Script GM By <color=green>Vâ L©m TruyÒn Kú<color> clbgamesvn.com")
		str = "Chµo mõng c¸c b¹n ®· tham gia thÕ giíi <color=red>Vâ L©m TruyÒn Kú<color> ®­îc ph¸t triÓn bëi <color=green>Vâ L©m TruyÒn Kú<color> mäi chi tiÕt xin liªn hÖ <color=green>https://www.facebook.com/groups/jxdocs<color> ®Ó nhËn ®­îc sù hæ trî khi cÇn thiÕt."
		AddGlobalCountNews(str, 2)
		local szTitle = "<npc><color=red>Hæ trî GM<color>.<enter><color=yellow>Vâ L©m TruyÒn Kú<color><enter><color=red>C÷u Niªn T­¬ng Phïng<color>.<enter>Hoan nghªnh c¸c anh hïng hµo kiÖt... ! <enter>Script GM By <color=green>Vâ L©m TruyÒn Kú<color> clbgamesvn.com"
		local tbOptt =
		{
			{"T¨ng cÊp 150", level_up_to150},
			{"Hñy trang bÞ khãa", deltem},
			{"Tho¸t"},
		}
		CreateNewSayEx(szTitle, tbOptt)	
			
end

function level_up_to150()
	local nCurLevel = GetLevel()
	if nCurLevel >= 150 then
		if ST_IsTransLife() == 1 then
			Talk(1, "", "Ng­¬i ®· ®¹t cÊp 150 råi.")
		else
			Talk(1, "", "§i chuyÓn sinh tr­íc ®i råi trë l¹i th¨ng cÊp.")
		end
		return
	end
	local nAddLevel = 150 - nCurLevel
	ST_LevelUp(nAddLevel)
end