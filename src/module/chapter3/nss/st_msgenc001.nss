void main()
{
 object oPC=GetEnteringObject();
 string sMessage=GetLocalString(OBJECT_SELF,"MYMESSAGE");
 int nDone=GetLocalInt(OBJECT_SELF,"MSGDONE");

 if (!GetIsPC(oPC))
  return;

 if (GetEncounterActive(OBJECT_SELF) && nDone==FALSE)
  {
   AssignCommand(oPC,SpeakString(sMessage));
   SetLocalInt(OBJECT_SELF,"MSGDONE",TRUE);
  }
}
