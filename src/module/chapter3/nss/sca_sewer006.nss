void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_zemquin");
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zemquin");
 int nCount=GetLocalInt(OBJECT_SELF,"FIX");
 object oMachine=GetNearestObjectByTag("pl_swrmachine002");
 object oItem=GetItemPossessedBy(oPC,GetLocalString(OBJECT_SELF,"MYITEM"));

  if (oItem==OBJECT_INVALID)
   {
    ActionPauseConversation();
    SpeakString("Where is it?");
   }

 else
  {
   DestroyObject(oItem);
   SetLocalInt(oMachine,"FIX",1);
   SetLocalInt(OBJECT_SELF,"FIX",nCount+1);
   GiveXPToCreature(oPC,nXP/4);

   if (nQuest==1)
    AddJournalQuestEntry("j_zemquin",5,oPC);

   else if (nQuest==2)
    AddJournalQuestEntry("j_zemquin",8,oPC);

   else if (nQuest==3)
    AddJournalQuestEntry("j_zemquin",10,oPC);

   else if (nQuest==4)
    AddJournalQuestEntry("j_zemquin",11,oPC);

   else if (nQuest==6)
    AddJournalQuestEntry("j_zemquin",13,oPC);

   else if (nQuest==7)
    AddJournalQuestEntry("j_zemquin",14,oPC);

   else if (nQuest==9)
    AddJournalQuestEntry("j_zemquin",15,oPC);
  }
}
