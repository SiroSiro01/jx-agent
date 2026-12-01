-------------------------------------------------------------------------
-- FileName		:	auto_check_map.lua
-- Editor		:	jxdocs.com
-- CreateTime	:	2004-12-28 13:44:25
-- Desc			:	jxser/server1/script/global/auto_check_map.lua
-------------------------------------------------------------------------


function check()
    QuanLyThongTinNguoiChoiMapHoaBinh();
end

function QuanLyThongTinNguoiChoiMapHoaBinh() 
	local nNum = 500; 
	for i=1,nNum do 
		
		gmidx=PlayerIndex 
		PlayerIndex=i 
		TarName=GetName();
		local mapid,x,y = GetWorldPos();		
		
		local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
		
		if (mapid == 995 or mapid == 996 or mapid == 997) then 			
			if nItemCount < 1 then
				ForceGoBLH();
				print("Back To BLH: "..nItemCount);
				Msg2Player("PlayIndex:<color=green> "..i.."<color> - Tªn:<color=green> "..TarName..""); 
			else

			end
			
		end  
		PlayerIndex=gmidx ;
		
	end 
    str = ("<color=yellow>Th«ng b¸o hÖ thèng sÏ kiÓm tra ®Şnh kú vµi phót n÷a, c¸c nh©n vËt kh«ng cã LÖnh Bµi Hßa B×nh(KTC) sÏ bŞ quay vÒ Ba L¨ng HuyÖn.<color>");
    Msg2SubWorld(str);
end

---Ve BLH------------
function ForceGoBLH() 
	w,x,y=GetWorldPos(); 
	if (w~=53) then 
		
		SetFightState(0); 
		SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
		ForbidChangePK(0);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
		ForbidEnmity(0);--CÊm ®å s¸t
		SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bŞ lªn PK 
		NewWorld(53,200*8,200*16) 
	else 
		SetFightState(0); 
		SetPKFlag(0);--0 LuyÖn c«ng, 1 chiÕn ®Êu, 2: ®å s¸t
		ForbidChangePK(0);--CÊm kh«ng cho chuyÓn tr¹ng th¸i PK
		ForbidEnmity(0);--CÊm ®å s¸t
		SetPunish(0);	-- 1: Tr¹ng th¸i chÕt sÏ mÊt exp, tiÒn v¹n, khi ®å s¸t sÏ bŞ lªn PK 
		SetPos(200*8, 200*16); 
	end 
	Msg2Player("<color=yellow>B¶n ®å hßa b×nh, nh©n vËt cÇn cã <color=gold> LÖnh Bµi Hßa B×nh<color> ®Ó tiÕp tôc train trªn map nµy, nh©n vËt sÏ ®­îc quay vÒ Ba L¨ng HuyÖn.<color>"); 
end 