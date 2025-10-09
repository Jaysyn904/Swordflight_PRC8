//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 string sID=GetStringLeft(GetName(OBJECT_SELF),4);
 object oHome=GetObjectByTag("wp_"+sID+"pt001");
 //string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();

 SetLocalInt(OBJECT_SELF,"X2_HENCH_STEALTH_MODE",0);
 ClearAllActions();
 FireHenchman(oPC);
 SetPlotFlag(OBJECT_SELF,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 ActionMoveAwayFromObject(oPC,TRUE,5.0);
 DelayCommand(1.0, JumpToObject(oHome));
}
