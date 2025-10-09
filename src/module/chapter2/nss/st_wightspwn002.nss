void main()
{
  object oPC=GetEnteringObject();
  int nDone=GetLocalInt(GetArea(OBJECT_SELF),"WIGHTSPWN");

  if (GetIsPC(oPC) && nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(150));
   AssignCommand(oPC,SpeakString("The supposed corpses around you rise up and reveal themselves for what they really are: horrid wights!"));
   SetLocalInt(GetArea(OBJECT_SELF),"WIGHTSPWN",TRUE);
  }
}
