void main()
{
 object oPC=GetPCSpeaker();
 object oArea=GetArea(oPC);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetJournalQuestExperience("j_illusion");
 int nReward=(nXP/2)-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(oArea,"ILLUSION",2);
}
