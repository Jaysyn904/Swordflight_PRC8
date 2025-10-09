void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_warehouse");
 int nGold=GetGold(oPC);
 object oCapt=GetObjectByTag("senther001");
 object oNote=GetObjectByTag("wp_hrbrship001");

 if (nGold < 4000)
  {
   ActionPauseConversation();
   SpeakString("Where is the gold?");
  }

 else
  {
   TakeGoldFromCreature(4000,oPC,TRUE);
   GiveXPToCreature(oPC,nXP);
   AddJournalQuestEntry("j_warehouse",5,oPC);
   AddJournalQuestEntry("j_hrbrship",1,oPC);
   SetMapPinEnabled(oNote,1);
   SetLocalInt(oCapt,"PCTALK",1);
   SetName(GetObjectByTag("sailorx101"),"Disgruntled Sailor");
   SetName(GetObjectByTag("sailorx102"),"Disgruntled Sailor");
   SetName(GetObjectByTag("sailorx103"),"Disgruntled Sailor");
   SetDescription(GetObjectByTag("sailorx101"),"This is the ringleader of the disgruntled sailors.");
   SetLocalInt(OBJECT_SELF,"PCTALK",3);
  }
}
