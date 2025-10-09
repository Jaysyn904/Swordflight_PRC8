void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nPenalty=nTry*10;
 int nReward=nXP-nPenalty;

 if (nReward < 10)
  nReward=10;

 GiveXPToCreature(oPC,nReward);
}
