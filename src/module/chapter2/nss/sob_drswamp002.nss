void main()
{
 object oPC=GetFirstPC();
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_swamp");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 GiveXPToCreature(oPC,(nXP*3)/nLevel);
 AddJournalQuestEntry("j_swamp",5,oPC);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
