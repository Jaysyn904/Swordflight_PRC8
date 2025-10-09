void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=150-nPenalty;
 int nQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_hasin");

 if (nXP < 25)
  {
   nXP=25;
  }

 if (nQuest==7)
  AddJournalQuestEntry("j_hasin",8,oPC);

 else if (nQuest==5)
  AddJournalQuestEntry("j_hasin",6,oPC);

 else
  AddJournalQuestEntry("j_hasin",4,oPC);

 CreateItemOnObject("trwardstone001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
