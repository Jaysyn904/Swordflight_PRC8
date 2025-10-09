void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nLevel=GetHitDice(oPC);
 int nXP=GetJournalQuestExperience("j_rajar");
 int nReward=nXP/nLevel;

 if (GetIsPC(oPC) && nDone==FALSE)
  {
   AddJournalQuestEntry("j_rajar",2,oPC);
   SendMessageToPC(oPC,"You have found Rajar's Hideout.");
   GiveXPToCreature(oPC,nReward);
   SetLocalInt(GetModule(),"SWRHIDEOUTAREA",TRUE);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
