//Fire henchman
#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 object oMaz=GetObjectByTag("mazara001");

 SetLocalInt(oMaz,"X2_HENCH_STEALTH_MODE",0);
 AssignCommand(oMaz,ClearAllActions());
 FireHenchman(oPC,oMaz);
 SetPlotFlag(oMaz,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(oMod,"MAZARA",2);
 SetLocked(OBJECT_SELF,FALSE);
 SendMessageToPC(oPC,"You have adventured with a tanar'ri companion: an unusual experience.");
 GiveXPToCreature(oPC,250);
}
