-------------------------------------------------------------------------
-- FileName		:	NewWorldScript_H.lua
-- Author		:	LuoBaohang
-- CreateTime	:	2005-09-02
-- Desc			:  	µØÍ¼ÇÐ»»´¥·¢½Å±¾
-------------------------------------------------------------------------
Include("\\script\\lib\\string.lua")
Include("\\script\\maps\\newworldscript_h.lua")
Include("\\script\\item\\tianziyuxi.lua");	-- Ìì×ÓÓñçô
Include("\\script\\global\\systemconfig.lua");
Include("\\script\\misc\\eventsys\\type\\map.lua")
aryChangeWorldExec = {}
FRAME2TIME = 18;
TIMETASK_KICK_BA_LANG_HUYEN_ID = 115;
TIMER_KICKOUT = 10; --Thêi gian kick khái game, mÆc ®Þnh lµ 10s
TASKTEMP_KICKOUT = 1;
function PraseParam(szParam)
	if (szParam == nil) then
		return nil
	end
	if (aryChangeWorldExec[SubWorld] == nil) then	--»¹Ã»ÓÐº¯ÊýÁ´£¬·ÖÎö²ÎÊý
		aryChangeWorldExec[SubWorld] = {}
		local aryFuns = split(szParam, '|')
		local j=1;
		for i = 1,getn(aryFuns) do
			local ExecFun = aryFuncStore[aryFuns[i]]
			if (ExecFun == nil)then
				print("Error: (Ne v¹n v¹norld:%d) Ch­a ®Þnh nghÜ hµm sè%s", SubWorld, aryFuns[i])
			else
				aryChangeWorldExec[SubWorld][j] =  ExecFun;
				j = j+1;
			end	
		end
	end
	return 1;
end

function OnNewWorldDefault(szParam)
	if (PraseParam(szParam) == 1) then
		for i = 1,getn(aryChangeWorldExec[SubWorld]) do	--Ö´ÐÐº¯ÊýÁ´
			aryChangeWorldExec[SubWorld][i](1)
		end
	end
	--Xö lý cho all map
    local check_is_positive_exp = is_positive_exp();
	if(check_is_positive_exp == 1) then
		Talk(1,"","Kinh nghiÖm bÞ ©m kh«ng thÓ vµo map nµy!");
		Msg2Player("<color=yellow>Kinh nghiÖm bÞ ©m kh«ng thÓ sö dông vµo map nµy!<color>");
        --NewWorld(53, 1600, 3200); ®Èy vÒ Ba L¨ng HuyÖn
		return 1;
	end


	local mapid,x,y = GetWorldPos();	
	local szMapName = SubWorldName(SubWorldID2Idx(mapid));
	
	local nItemCount = CalcEquiproomItemCount(6,1,4380,-1);
	Msg2Player("nItemCount: "..nItemCount);
	if (mapid == 995 or mapid == 996 or mapid == 997) then 
		Msg2Player("mapid: "..mapid);
		--NÕu kh«ng cã lÖnh bµi th× sÏ bËt timer buéc vÒ ngay lËp tøc
		--jxser/server1/settings/timertask.txt 115
		if nItemCount < 1 then
			SetTimer(1*18, TIMETASK_KICK_BA_LANG_HUYEN_ID);
			SetTaskTemp(TASKTEMP_KICKOUT, GetCurServerTime());						
	
		end
	
		
	end 

	
	YuXiChangeMapMsg();
	EventSys:GetType("EnterMap"):OnPlayerEvent(SubWorldIdx2ID(SubWorld), PlayerIndex)
end

function OnLeaveWorldDefault(szParam)
	if (PraseParam(szParam) == 1) then
		for i = 1,getn(aryChangeWorldExec[SubWorld]) do	--Ö´ÐÐº¯ÊýÁ´
			aryChangeWorldExec[SubWorld][i](0)
		end
	end
	EventSys:GetType("LeaveMap"):OnPlayerEvent(SubWorldIdx2ID(SubWorld), PlayerIndex)
end