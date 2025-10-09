#include "x0_i0_secret"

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

 SetLocked(OBJECT_SELF,FALSE);
 AssignCommand(oPC,ActionPlayAnimation(ANIMATION_LOOPING_GET_LOW));
 DelayCommand(1.0,ActionPlayAnimation(ANIMATION_PLACEABLE_OPEN));
 SetIsSecretItemOpen(OBJECT_SELF,TRUE);
 GiveXPToCreature(oPC,nXP);

 if (GetLocalInt(OBJECT_SELF,"PCTALK")==4)
  PlaySound("as_cv_ropepully1");

 else if (GetLocalInt(OBJECT_SELF,"PCTALK")==3)
  PlaySound("as_na_bushmove1");
}
