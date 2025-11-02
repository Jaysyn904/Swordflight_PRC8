#include "s_library002"

void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oMod=GetModule();
 //int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nLevel=GetHitDice(oPC);
 int nXPA=500/nLevel;
 object oArea=GetArea(oPC);
 int nXPB=GetJournalQuestExperience("j_illusion");
 int nXPC=GetJournalQuestExperience("j_zrescue");
 location lJump=GetLocation(GetObjectByTag("wp_illusion002"));

 if (GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_recapA") < 2)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   //SetLocalInt(oMod,"ZARALA",TRUE);
   AddJournalQuestEntry("j_recapA",2,oPC);
   AddJournalQuestEntry("j_recapB",2,oPC);
   AddJournalQuestEntry("j_recapC",1,oPC);
   DelayCommand(1.25,ExecuteScript("sca_henchset001",oSelf));
   SendMessageToPC(oPC,"You have rejoined Zarala and are now ready to continue your quest.");
   GiveXPToCreature(oPC,nXPA);
   DelayCommand(0.75,OpenInventory(oSelf,oPC));
  }

 if (GetLocalInt(oArea,"ILLUSION")==2)
  {
   AddJournalQuestEntry("j_illusion",2,oPC);
   GiveXPToCreature(oPC,nXPB/3);
   SetLocalInt(oArea,"ILLUSION",3);
   AssignCommand(oPC,JumpToLocation(lJump));
  }

 if (GetLocalFloat(oMod,"MAINQUEST")==2.3)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);
   HireHench(oPC);
   SetLocalInt(oMod,"ZARALA",TRUE);
   SetLocalFloat(oMod,"MAINQUEST",2.4);
   AddJournalQuestEntry("j_zrescue",4,oPC);
   GiveXPToCreature(oPC,nXPC);
  }

 //WalkWayPoints();
}
