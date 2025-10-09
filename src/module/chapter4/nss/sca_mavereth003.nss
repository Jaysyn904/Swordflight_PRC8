void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"devrbrain001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_mavitem");
 int nXP=GetJournalQuestExperience("j_mavitem");

 DestroyObject(oItem);
 TakeGoldFromCreature(4000,OBJECT_SELF,TRUE);
 GiveGoldToCreature(oPC,4000);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"DEVRBRAIN",TRUE);

 if (nJournal==1)
  AddJournalQuestEntry("j_mavitem",4,oPC);

 else if (nJournal==2)
  AddJournalQuestEntry("j_mavitem",6,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_mavitem",7,oPC);
}
