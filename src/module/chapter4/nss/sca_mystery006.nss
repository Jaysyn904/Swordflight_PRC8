void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"NW_IT_GEM005");
 int nStack=GetItemStackSize(oItem);
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_orbmerch");
 int nXP=GetJournalQuestExperience("j_orbmerch");
 int nGold=90+Random(10);

 if (nStack > 1)
  SetItemStackSize(oItem,nStack-1);

 else
  DestroyObject(oItem);

 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"DIAMOND",TRUE);

 if (nJournal==1)
  AddJournalQuestEntry("j_orbmerch",4,oPC);

 else if (nJournal==2)
  AddJournalQuestEntry("j_orbmerch",6,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_orbmerch",7,oPC);
}
