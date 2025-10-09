#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 //int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 //int nPenalty=nTry * 10;
 //int nXP=80-nPenalty;
 int nXP=75;
 object oJump=GetObjectByTag("wp_bandit007");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 /*if (nXP < 10)
  {
   nXP=10;
  }*/

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 FullJump(oPC,GetLocation(oJump));
 DelayCommand(2.0,FloatingTextStringOnCreature("You reach the top of the fortress!",oPC));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
