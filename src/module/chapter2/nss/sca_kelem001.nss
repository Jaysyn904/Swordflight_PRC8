//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_ilmt");
 //string sTag=GetTag(OBJECT_SELF);
 //object oMod=GetModule();

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 HireHench(oPC);
 GiveXPToCreature(oPC,nXP/5);
 SendMessageToPC(oPC,"You have rescued Kel Ishadin.");
 AddJournalQuestEntry("j_ilmtA",5,oPC);
}
