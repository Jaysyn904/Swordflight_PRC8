void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 int nLevel=GetHitDice(oPC);
 int nQuestA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_escapeA");
 int nQuestB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_escapeB");
 //int nBase=12000/nLevel;
 int nDiff=40-nLevel;
 int nBase=nDiff*50;
 int nMdfy;

 if (nLevel < 30)
  nMdfy=4;

 else if (nLevel < 32)
  nMdfy=3;

 else
  nMdfy=2;

 int nXP=(nBase*nMdfy);

 if (nXP < 100)
  nXP=100;

 if (nDone==FALSE)
  {
   if (nQuestA==2)
    AddJournalQuestEntry("j_escapeA",4,oPC);

   if (nQuestB==2)
    AddJournalQuestEntry("j_escapeB",4,oPC);

   SendMessageToPC(oPC,"You have found a way out of the Underdark.");
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
