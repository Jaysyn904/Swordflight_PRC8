void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");

 if (nActive==TRUE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(101));
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SpeakString("Sounds of burning flame and clashing blades coming from the main part of the ruin die down.");
  }

 else
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("You hears sounds of burning flame and clashing blades begin in the main part of the ruin.");
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,100);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
