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
   SpeakString("The walls of fire in this room die down and disappaer.");
  }

 else
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SpeakString("Walls of fire spring up nearby!");
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,25);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
