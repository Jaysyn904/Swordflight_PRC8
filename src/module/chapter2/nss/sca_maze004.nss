void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=125-nPenalty;

 if (nXP < 15)
  {
   nXP=15;
  }

 BlackScreen(oPC);
 GiveXPToCreature(oPC,nXP);
 GiveGoldToCreature(oPC,350);
 CreateItemOnObject("mazenote004",oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 FadeFromBlack(oPC,FADE_SPEED_SLOW);
}
