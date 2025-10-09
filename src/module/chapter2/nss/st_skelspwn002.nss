void main()
{
  object oPC=GetEnteringObject();
  int nDone=GetLocalInt(GetArea(OBJECT_SELF),"SKELSPWN");

  if (GetIsPC(oPC) && nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(150));
   AssignCommand(oPC,SpeakString("The piles of bones about suddenly coalesce into animated armed skeletons!"));
   SetLocalInt(GetArea(OBJECT_SELF),"SKELSPWN",TRUE);
  }
}
