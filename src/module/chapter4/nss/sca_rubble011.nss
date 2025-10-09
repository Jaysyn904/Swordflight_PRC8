void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=75;
 int nReward=nXP-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 GiveXPToCreature(oPC,nReward);
 CreateItemOnObject("woodstake001",oPC);
 CreateItemOnObject("woodstake001",oPC);
 CreateItemOnObject("woodstake001",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
