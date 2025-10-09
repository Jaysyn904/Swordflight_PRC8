void main()
{
 object oPC=GetPCSpeaker();
 object oDoor=GetObjectByTag("dr_zekar001");

 FadeToBlack(oPC);
 CreateItemOnObject("zarletter001",oPC);
 SetLocked(oDoor,FALSE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 DelayCommand(2.0,FadeFromBlack(oPC));
}
