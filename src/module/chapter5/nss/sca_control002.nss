void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=175-nPenalty;

 if (nXP < 25)
  {
   nXP=25;
  }

 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
