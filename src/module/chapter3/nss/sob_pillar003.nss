#include "X0_I0_SPELLS"

void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");

 if (nActive==TRUE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(101));
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("The Clouds of Acid about begin to dissipate and soon disappear.");
  }

 else
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SpeakString("Burning Clouds of Acid pour out of small apertures in the floor!");
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
