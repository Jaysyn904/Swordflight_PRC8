void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 if (nXP < 1)
  {
   nXP=1;
  }

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
