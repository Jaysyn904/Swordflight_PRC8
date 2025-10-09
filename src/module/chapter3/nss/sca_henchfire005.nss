//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 object oNierva=GetObjectByTag("nierva001");

 SetLocalInt(oNierva,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oNierva,ClearAllActions());
 FireHenchman(oPC,oNierva);
 SetPlotFlag(oNierva,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
}
