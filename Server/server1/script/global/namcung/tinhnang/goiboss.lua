IncludeLib("TASKSYS");
Include("\\script\\lib\\basic.lua");

function main(nItemIdx)
    if (CallBossDown_Fixure() == 1) then
        return 0;
    end
    return 1;
end

function WriteBossLog(szLog)
    WriteLog("[CALLBOSS FIXURE]\t" .. GetLocalDate("%Y-%m-%d %H:%M:%S\t") .. szLog);
end

function CallBossDown_Fixure()
    local w, x, y = GetWorldPos();
    local SubWorld = SubWorldID2Idx(w);
    local SubName = SubWorldName(SubWorld);

    Msg2Player("BOSS tieu Hoang Kim xuat hien o giang ho " .. SubName .. " x: " .. x .. " y: " .. y);

    local QY_NORMALBOSS_INFO = {
        [1]  = {n_level = 90, n_series = 1, n_npcid = 523,  n_mapid = w,   n_x = x,   n_y = y,   sz_name = "Lieu Thanh Thanh"},
       -- [2]  = {n_level = 90, n_series = 2, n_npcid = 513,  n_mapid = 13,  n_x = 285, n_y = 302, sz_name = "Dieu Nhu"},
       -- [3]  = {n_level = 90, n_series = 4, n_npcid = 511,  n_mapid = 81,  n_x = 219, n_y = 210, sz_name = "Truong Tang Chinh"},
       -- [4]  = {n_level = 90, n_series = 1, n_npcid = 1358, n_mapid = 183, n_x = 204, n_y = 214, sz_name = "Tay Vung Tu Ac"},
       -- [5]  = {n_level = 90, n_series = 2, n_npcid = 1360, n_mapid = 154, n_x = 39,  n_y = 107, sz_name = "Doan Thanh Van"},
       -- [6]  = {n_level = 90, n_series = 3, n_npcid = 1361, n_mapid = 115, n_x = 195, n_y = 205, sz_name = "Hac Y Sat Thu"},
       -- [7]  = {n_level = 90, n_series = 0, n_npcid = 1356, n_mapid = 59,  n_x = 188, n_y = 195, sz_name = "Ngao Thien Tong Quan"},
       -- [8]  = {n_level = 90, n_series = 3, n_npcid = 1362, n_mapid = 45,  n_x = 208, n_y = 202, sz_name = "Thap Phong Cuu Diet"},
       -- [9]  = {n_level = 90, n_series = 4, n_npcid = 1364, n_mapid = 131, n_x = 173, n_y = 208, sz_name = "Thanh Y Tu"},
       -- [10] = {n_level = 90, n_series = 0, n_npcid = 1355, n_mapid = 103, n_x = 180, n_y = 220, sz_name = "Tinh Thong"},
    };

    local bSpawned = 0;
    for i = 1, getn(QY_NORMALBOSS_INFO) do
        local nlvl      = QY_NORMALBOSS_INFO[i].n_level;
        local nseries   = QY_NORMALBOSS_INFO[i].n_series;
        local nid       = QY_NORMALBOSS_INFO[i].n_npcid;
        local nmap      = QY_NORMALBOSS_INFO[i].n_mapid;
        local nx        = QY_NORMALBOSS_INFO[i].n_x;
        local ny        = QY_NORMALBOSS_INFO[i].n_y;
        local szname    = QY_NORMALBOSS_INFO[i].sz_name;
        local nworldidx = SubWorldID2Idx(nmap);

        if (nworldidx >= 0) then
            local npcindex = AddNpcEx(nid, nlvl, nseries, nworldidx, nx * 32, ny * 32, 1, szname, 1);

            if (npcindex > 0) then
                bSpawned = 1;
                SetNpcDeathScript(npcindex, "\\script\\missions\\boss\\bossdeath.lua");
                local fullMessage = format("%s - ViTri: (%d, %d)", szname, nx, ny);
                AddLocalNews(fullMessage);
                WriteBossLog(format("%s:%s,%d,%d,%d", "BOSS tieu Hoang Kim", szname, nmap, nx, ny));
            end
        else
            print("khong tao duoc map " .. nmap);
        end
    end
    return bSpawned;
end;
