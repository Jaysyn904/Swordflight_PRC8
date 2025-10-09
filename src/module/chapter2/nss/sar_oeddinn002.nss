void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_swrtrapB");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AddJournalQuestEntry("j_swrtrapB",2,oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
