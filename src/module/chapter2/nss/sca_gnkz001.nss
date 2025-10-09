//script for hiring a henchman.

#include "s_library002"

void main()
{
 SetPlotFlag(OBJECT_SELF, FALSE);
 SetImmortal(OBJECT_SELF, FALSE);

 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_bborcA");

 HireHench(oPC);
 GiveXPToCreature(oPC,nXP/3);
 SendMessageToPC(oPC,"You have saved Gunkruzelle from being sacrificed by the Cultists.");
}
