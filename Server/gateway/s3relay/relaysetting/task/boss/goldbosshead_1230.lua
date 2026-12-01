
Include("\\RelaySetting\\Task\\boss\\GoldBossHead.lua");

function GameSvrConnected(dwGameSvrIP)
end

function GameSvrReady(dwGameSvrIP)
end

function TaskShedule()
	
	TaskName("Boss HK 1230")
	
	TaskInterval(1440)
	
	TaskCountLimit(0)
	
	
	TaskTime(12, 30);
	OutputMsg("=====> Boss Tieu Hoang Kim Xuat Hien Vao Luc :  12:30" );
	
	for i = 1, getn(tb_goldboss) do
		success = ClearRecordOnShareDB("GoldBoss", tb_goldboss[i].Sid, 0, 1, 0);
		--OutputMsg("Xoa du lieu thong tin boss Hoang Kim "..tb_goldboss[i].Sid);
	end
end

function TaskContent()
	for i = 1, getn(tb_goldboss) do
		str = tb_goldboss[i].str;
		GlobalExecute(format("dw AddLocalNews([[%s]])", str));
	end
	OutputMsg("=====> Boss Tieu Hoang Kim Xuat Hien Vao Luc :  12:30" );
	GlobalExecute("dwf \\script\\missions\\boss\\callboss_incity.lua CallBossDown_Fixure()");
end

