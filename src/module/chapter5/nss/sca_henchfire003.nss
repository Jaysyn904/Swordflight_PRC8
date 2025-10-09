//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 object oHench=GetObjectByTag("zarala001");
 int nScale=GetModuleXPScale()-1;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();

 if (GetAssociateType(oHench) != ASSOCIATE_TYPE_HENCHMAN)
  return;

 SetLocalInt(oHench,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oHench,ClearAllActions());
 FireHenchman(oPC,oHench);
 SetPlotFlag(oHench,TRUE);

 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
}
