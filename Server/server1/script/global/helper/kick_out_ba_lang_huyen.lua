-------------------------------------------------------------------------
-- FileName		:	kick_out_ba_lang_huyen.lua
-- Author		:	jxdocs.com
-- CreateTime	:	2005-04-06 23:17:18
-- Desc			:	jxser/server1/script/global/helper/kick_out_ba_lang_huyen.lua
-------------------------------------------------------------------------
IncludeLib("SETTING");
TIMETASK_KICK_BA_LANG_HUYEN_ID = 115;
TIMER_KICKOUT = 10; --ThÍi gian kick kh·i game, m∆c Æﬁnh lµ 10s
TASKTEMP_KICKOUT = 1;

function OnTimer()
    local nPlayerIndex = PlayerIndex or 0;
	local szName = GetName() or "";
	local szAccount = GetAccount() or "";
	local nTimerOut = GetTaskTemp(TASKTEMP_KICKOUT);
	local nTime = GetCurServerTime();
	local nTimeNow = (nTimerOut - nTime) + TIMER_KICKOUT ;
	Msg2Player("<color=gold>Nh©n vÀt kh´ng c„ l÷nh bµi hﬂa b◊nh, cﬂn "..nTimeNow.." gi©y nˆa sœ bﬁ h÷ thËng kick v“ Ba L®ng Huy÷n.");
	--Msg2PlayerDebug("nTimeNow: "..nTimeNow);
	if (nTimeNow <= 0) then
		SetTaskTemp(TASKTEMP_KICKOUT, 0)
		--OfflineLive(nPlayerIndex);
		--KickOutSelf(nPlayerIndex);
        UseTownPortal();
		print(format("[LOCKED] - Nguoi choi %s(%s) da bi kick ve BLH - Map Hoa Binh!", szName, szAccount));
		StopTimer(TIMETASK_KICK_BA_LANG_HUYEN_ID);
	end
end
