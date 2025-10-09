#include "s_library001"

void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 10;
 int nXP=80-nPenalty;
 object oJump=GetObjectByTag("wp_catdrop002");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nXP < 10)
  {
   nXP=10;
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }

 FullJump(oPC,GetLocation(oJump));
 DelayCommand(2.0,FloatingTextStringOnCreature("You reach the bottom of the shaft!",oPC));
}
