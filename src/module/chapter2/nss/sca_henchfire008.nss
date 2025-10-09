//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 object oHome=GetObjectByTag("wp_jalarpt001");
 //string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();

 SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
 ClearAllActions();
 FireHenchman(oPC);
 SetPlotFlag(OBJECT_SELF,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 ActionMoveAwayFromObject(oPC,TRUE,5.0);
 DelayCommand(1.0, JumpToObject(oHome));
}
