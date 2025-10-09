void main()
{
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS")+1;

 SetLocalInt(OBJECT_SELF,"ATTEMPTS",nTry);

 /*object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=125-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }

 CreateItemOnObject("machinepart001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);*/
}
