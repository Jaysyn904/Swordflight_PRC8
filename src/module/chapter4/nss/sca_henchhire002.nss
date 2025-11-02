//script for hiring a henchman.

#include "s_library002"

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 string sTag=GetTag(OBJECT_SELF);
 object oMod=GetModule();
 int nLevel=GetHitDice(oPC);
 int nXP=500/nLevel;

 SetPlotFlag(oSelf,FALSE);
 SetImmortal(oSelf,FALSE);

 HireHench(oPC);
 //SetLocalInt(oMod,"ZARALA",TRUE);
 AddJournalQuestEntry("j_recapA",2,oPC);
 AddJournalQuestEntry("j_recapB",2,oPC);
 AddJournalQuestEntry("j_escapeC",1,oPC);
 DelayCommand(1.25,ExecuteScript("sca_henchset001",oSelf));
 SendMessageToPC(oPC,"You have rejoined Zarala and are now ready to continue your quest.");
 GiveXPToCreature(oPC,nXP);
}
