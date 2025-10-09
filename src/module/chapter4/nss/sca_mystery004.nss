void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"displacehide001");
 int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_orbmerch");
 int nXP=GetJournalQuestExperience("j_orbmerch");
 int nGold=90+Random(10);

 DestroyObject(oItem);
 GiveGoldToCreature(oPC,nGold);
 GiveXPToCreature(oPC,nXP/3);
 SetLocalInt(OBJECT_SELF,"DISPLACEHIDE",TRUE);

 if (nJournal==1)
  AddJournalQuestEntry("j_orbmerch",2,oPC);

 else if (nJournal==3)
  AddJournalQuestEntry("j_orbmerch",5,oPC);

 else if (nJournal==4)
  AddJournalQuestEntry("j_orbmerch",6,oPC);
}
