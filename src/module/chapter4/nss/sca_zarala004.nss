#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 int nXP=GetJournalQuestExperience("j_zrescue");

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);
 HireHench(oPC);
 SetLocalInt(oMod,"ZARALA",TRUE);
 SetLocalFloat(oMod,"MAINQUEST",2.4);
 GiveXPToCreature(oPC,nXP);
}
