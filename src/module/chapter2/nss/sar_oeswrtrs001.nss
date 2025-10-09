void main()
{
 object oPC=GetEnteringObject();
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_sewergold");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP/nLevel);
   AddJournalQuestEntry("j_sewergold",2,oPC);
   FloatingTextStringOnCreature("You have found a hidden area beneath the sewers.",oPC);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
