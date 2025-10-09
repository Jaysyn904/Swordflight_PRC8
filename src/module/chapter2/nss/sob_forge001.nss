void main()
{
 object oPC=GetLastOpenedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_smithmaterial");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AddJournalQuestEntry("j_smithmaterial",2,oPC);
   GiveXPToCreature(oPC,nXP*2);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
