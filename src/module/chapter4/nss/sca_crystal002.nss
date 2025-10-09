void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK")+1;
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=150-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }

 SendMessageToPC(oPC,"You have made progress in activating this device.");
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",nCount);
 SetLocalInt(OBJECT_SELF,"ATTEMPTS",0);
}
