void main()
{
 object oPC=GetEnteringObject();
 object oMod=GetModule();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nXP=GetJournalQuestExperience("j_pirateB");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 AddJournalQuestEntry("j_pirateB",5,oPC);
 SendMessageToPC(oPC,"You have found an interesting new area.");
 GiveXPToCreature(oPC,nXP/8);
 SetLocalFloat(oMod,"MAINQUEST",1.3);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
