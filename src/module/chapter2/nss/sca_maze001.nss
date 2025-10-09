void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=110-nPenalty;

 if (nXP < 10)
  {
   nXP=10;
  }

 CreateItemOnObject("mazekey001",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
