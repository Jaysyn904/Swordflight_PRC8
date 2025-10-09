#include "prc_inc_util"
void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK")+1;
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nXP=150-nPenalty;
 object oOrb=GetObjectByTag("pl_arcquest002");
 int nCountB=GetLocalInt(oOrb,"SPELLCOUNT");

 if (nXP < 25)
  {
   nXP=25;
  }

 SetLocalInt(OBJECT_SELF,"PCTALK",nCount);
 PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
 SendMessageToPC(oPC,"The device has been activated.");
 GiveXPToCreature(oPC,nXP);

 if (nCountB==5)
  SignalEvent(oOrb,EventUserDefined(100));
}
