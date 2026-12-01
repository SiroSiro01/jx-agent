Include("\\script\\dailogsys\\dailogsay.lua");
Include("\\script\\missions\\boss\\callboss_incity.lua");

function hello()
    local nGiaTriSo = 1;
    Msg2Player("<color=yellow>nGiaTriSo<color>".. nGiaTriSo)
    local nGiaTriChuoi = "123456";--config o day, code duoi kia khong doi
    local tbValues1 = {11, 22, 55, 77};--tbValues[0] = 11, tbValues[1] = 22, tbValues[2] = 55, tbValues[3] = 77
    local tbValues2 = {
        {11, 22, 55, 77},--tbValues[1][1] = 11, tbValues[1][2] = 22, tbValues[1][3] = 55, tbValues[1][4] = 77
        {14, 88, 66, 44}--tbValues[2][1] = 11, tbValues[1] = 22, tbValues[2] = 55, tbValues[3] = 77
    };
	Say("HTSiro siro xin chµo" .. nGiaTriChuoi,0);
end;

--port 814 ham jx
htsiro = {}
htsiro.nPak = curpack()
function htsiro:NhanDieuKienBangHoiScript()
    Say("NhanDieuKienBangHoiScript",0);
    hello();
end

function htsiro:callboss_incity()
    print("callboss_incity");
    CallBossDown_Fixure();
end

function CallBossAtPlayerLocation(bossid, bosslvl, series, bossname)
    -- L?y thông tin b?n ?? và v? trí hi?n t?i c?a nhân v?t
    local mapid, x, y = GetWorldPos()
    local mapidx = SubWorldID2Idx(mapid)

    -- Ki?m tra xem b?n ?? có h?p l? không
    if (mapidx < 0) then
        print("B?n ?? không h?p l?!")
        return
    end

    -- T?o v? trí ng?u nhiên trong ph?m vi xung quanh nhân v?t
    local randomOffsetX = random(-10, 10) * 32 -- Ph?m vi ng?u nhiên ±10 ô
    local randomOffsetY = random(-10, 10) * 32 -- Ph?m vi ng?u nhiên ±10 ô
    local posx = x + randomOffsetX
    local posy = y + randomOffsetY

    -- G?i boss t?i v? trí ng?u nhiên
    local npcindex = AddNpcEx(bossid, bosslvl, series, mapidx, posx, posy, 1, bossname, 1)
    if (npcindex > 0) then
        -- Gán script x? lý khi boss ch?t
        SetNpcDeathScript(npcindex, "\\script\\missions\\boss\\bossdeath.lua")

        -- Thông báo h? th?ng
        local message = format("Boss %s ?ã xu?t hi?n t?i b?n ?? %d, v? trí (%d, %d)!", bossname, mapid, posx / 32, posy / 32)
        AddGlobalNews(message)

        -- Ghi log
        WriteLog(format("[CALLBOSS] Boss %s (ID: %d) xu?t hi?n t?i b?n ?? %d, v? trí (%d, %d)", bossname, bossid, mapid, posx / 32, posy / 32))
    else
        print("Không th? g?i boss!")
    end
end