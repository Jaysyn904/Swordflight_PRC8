void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 50;
 int nXP=GetJournalQuestExperience("j_toy");
 int nReward=nXP-nPenalty;

 if (nReward < 25)
  {
   nReward=25;
  }

 CreateItemOnObject("toy003",oPC);
 GiveXPToCreature(oPC,nReward);
}
