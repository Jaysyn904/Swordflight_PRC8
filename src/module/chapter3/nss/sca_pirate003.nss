#include "x0_i0_henchman"

void main()
{
 object oPC=GetPCSpeaker();
 int nScale=GetModuleXPScale()-2;
 object oQrd=GetObjectByTag("quord001");
 int nXP=GetJournalQuestExperience("j_pirate");
 object oSailorA=GetObjectByTag("valksailor101");
 object oSailorB=GetObjectByTag("valksailor102");

 DestroyObject(oSailorA);
 DestroyObject(oSailorB);
 AssignCommand(oQrd,ClearAllActions());
 FireHenchman(oPC,oQrd);
 SetPlotFlag(oQrd,TRUE);
 SetModuleXPScale(nScale);
 SendMessageToPC(oPC,"XP Scale Adjusted for Removed Henchman");
 SetLocalInt(oQrd,"PCTALK",1);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
