void main()
{
 object oPC=GetPCSpeaker();
 object oBlock=GetObjectByTag("pl_rockblock104");
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=GetLocalInt(OBJECT_SELF,"MYXP");
 int nReward=nXP-nPenalty;

 if (nReward < 1)
  {
   nReward=1;
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 GiveXPToCreature(oPC,nReward);
 DestroyObject(oBlock,0.1);
}
