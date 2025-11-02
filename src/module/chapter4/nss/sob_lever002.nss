void main()
{
 object oPC=GetLastUsedBy();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nActive=GetLocalInt(OBJECT_SELF,"ACTIVATED");

 if (nActive==TRUE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(101));
   PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
   SpeakString("The noxious clouds of gas in the nearby room begin to dissipate and soon disappear.");
  }

 else
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   PlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   SpeakString("Noxious clouds of gas begin to pour into the nearby room!");
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,100);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
