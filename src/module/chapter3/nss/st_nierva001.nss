void main()
{
 object oPC=GetEnteringObject();
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");
 object oNierva=GetObjectByTag("nierva001");
 int nAsc=GetAssociateType(oNierva);

 if (!GetIsPC(oPC))
  return;

 if (nAsc != ASSOCIATE_TYPE_HENCHMAN)
  return;

 if (nQuest==9)
  {
   SetLocalInt(oNierva,"PCTALK",4);
   AddJournalQuestEntry("j_dark",10,oPC);
   DelayCommand(3.0,AssignCommand(oPC,SpeakString("You have returned to Nierva's camp. Speak with her to bring this quest to an end.")));
  }
}
