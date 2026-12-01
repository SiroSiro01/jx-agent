-------------------------------------------------------------------------
-- FileName		:	auto_check_map.lua
-- Editor		:	jxdocs.com
-- CreateTime	:	2004-12-28 13:44:25
-- Desc			:	jxser/gateway/s3relay/relaysetting/task/auto_check_map.lua
-------------------------------------------------------------------------
function TaskShedule()
    TaskName( "auto_check_map" );
    local nMinIndex = random(10, 60);-- NgÉu nhiªn 1 - 60 phót sÏ kiÓm tra mét lÇn, tr¸nh tr­êng hîp ®o¸n
    TaskInterval(nMinIndex);--10 phót check  1 lÇn
    TaskCountLimit( 0 );--Kh«ng giíi h¹n sè lÇn lÆp l¹i 
    OutputMsg( "=================auto_check_map: "..nMinIndex.." minute =================" );
end

function TaskContent()
    OutputMsg( "======"..date("%Y_%m_%d %H:%M:%S") .. "===========auto_check_map_run=================" );
    GlobalExecute("dwf \\script\\global\\auto_check_map.lua check()");--call to script server
end

function GameSvrConnected(dwGameSvrIP)
end;
function GameSvrReady(dwGameSvrIP)
end
