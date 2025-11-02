void main()
{
  object oPC=GetFirstPC();
  object oArea=GetArea(OBJECT_SELF);
  int nDone=GetLocalInt(oArea,"UNDEADSPWN");
  object oTrigger=GetObjectByTag("tg_undeadspwn001");

  if (nDone==FALSE)
  {
   SignalEvent(oTrigger,EventUserDefined(150));
   AssignCommand(oPC,SpeakString("The bones and corpses around you rise up as undead!"));
   SetLocalInt(oArea,"UNDEADSPWN",TRUE);
  }
}
