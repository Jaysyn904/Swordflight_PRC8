void main()
{
 object oPC=GetEnteringObject();
 object oSet=GetObjectByTag("pl_udcaveset001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SignalEvent(oSet,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
