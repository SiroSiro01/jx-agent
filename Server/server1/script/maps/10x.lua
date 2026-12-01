Include("\\script\\maps\\newworldscript_default.lua")
Include("\\script\\global\\systemconfig.lua");
function OnNewWorld(szParam)
  
    local check_is_positive_exp = is_positive_exp();
	if(check_is_positive_exp == 1) then
		Talk(1,"","Kinh nghi÷m bﬁ ©m kh´ng th” vµo map nµy!");
		Msg2Player("<color=yellow>Kinh nghi÷m bﬁ ©m kh´ng th” sˆ dÙng vµo map nµy!<color>");
        --NewWorld(53, 1600, 3200); Æ»y v“ Ba L®ng Huy÷n
		return 1;
	end
    OnNewWorldDefault(szParam);
end

