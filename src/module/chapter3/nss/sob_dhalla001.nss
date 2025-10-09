void main()
{
 object oPC=GetFirstPC();
 int nXP=GetJournalQuestExperience("j_swrtrs");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nDone==TRUE)
  return;

 AddJournalQuestEntry("j_swrtrs",3,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
