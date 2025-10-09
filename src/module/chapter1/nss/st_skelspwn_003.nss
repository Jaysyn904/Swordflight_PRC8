void main()
{
  object oPC=GetEnteringObject();
  int nDone=GetLocalInt(GetArea(OBJECT_SELF),"SKELSPWN");

  if (GetIsPC(oPC) && nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(150));
   SetLocalInt(GetArea(OBJECT_SELF),"SKELSPWN",TRUE);
  }
}
