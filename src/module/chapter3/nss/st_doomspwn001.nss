void main()
{
  object oPC=GetEnteringObject();
  int nCount=GetLocalInt(GetArea(OBJECT_SELF),"DOOMSPWN");
  int nID=GetLocalInt(OBJECT_SELF,"ID");

  if (GetIsPC(oPC) && nCount != nID)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(150));
   AssignCommand(oPC,SpeakString("The bones around you rise up and form into hostile skeletons!"));
   SetLocalInt(GetArea(OBJECT_SELF),"DOOMSPWN",nCount+1);
  }
}

