//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHench=GetObjectByTag("schnella001");
 int nScale=GetModuleXPScale()-2;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();

 SetLocalInt(oHench,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oHench,ClearAllActions());
 FireHenchman(oPC,oHench);
 SetPlotFlag(oHench,TRUE);

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
}
