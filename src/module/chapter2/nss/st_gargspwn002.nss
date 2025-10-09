void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"GARGSPWN");

  if (GetIsPC(oPC) && nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(150));
   AssignCommand(oPC,SpeakString("The statues surrounding you suddenly reveal themselves to be vicious gargoyles!"));
   SetLocalInt(GetArea(OBJECT_SELF),"GARGSPWN",TRUE);
  }
}
