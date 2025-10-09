void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oMachine=GetObjectByTag("pl_swrmachine003");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SignalEvent(oMachine,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
