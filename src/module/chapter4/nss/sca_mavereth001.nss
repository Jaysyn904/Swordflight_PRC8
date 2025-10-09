void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"basiliskeye001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_mavitem");
 int nXP=GetJournalQuestExperience("j_mavitem");

 DestroyObject(oItem);
 TakeGoldFromCreature(4000,OBJECT_SELF,TRUE);
 GiveGoldToCreature(oPC,4000);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"BASILISKEYE",TRUE);

 if (nJournal==1)
  AddJournalQuestEntry("j_mavitem",2,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_mavitem",5,oPC);

 else if (nJournal==4)
  AddJournalQuestEntry("j_mavitem",6,oPC);
}
