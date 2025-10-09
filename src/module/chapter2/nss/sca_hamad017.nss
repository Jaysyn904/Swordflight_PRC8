void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_swamp");

 int nLevel=GetHitDice(oPC);

 if (nLevel < 14)
  {
   nXP=nXP*3;
  }

 else if (nLevel < 15)
  {
   nXP=nXP*2;
  }

 SendMessageToPC(oPC,"You have reported to Hamad on the results of your activities in the Spider Swamp.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
