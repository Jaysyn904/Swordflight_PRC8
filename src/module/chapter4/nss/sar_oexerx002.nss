#include "prc_inc_util"
void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ENTRANCE");
 int nLevel=GetHitDice(oPC);
 int nXP=2000/nLevel;
 object oLich=GetObjectByTag("xerxkatun001");

 if (nLevel < 24)
  nXP=nXP*2;

 if (nLevel > 25)
  nXP=nXP/2;

 if (!GetIsPC(oPC))
  return;

 if (nDone < 1)
  {
   SendMessageToPC(oPC,"You have discovered an especially important lair of Xerxkatun.");
   GiveXPToCreature(oPC,nXP);
  }

 if (!GetIsDead(oLich) && nDone > 0)
  PRCForceRest(oLich);

 SetLocalInt(OBJECT_SELF,"ENTRANCE",nDone+1);
}
