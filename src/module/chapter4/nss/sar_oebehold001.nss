void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oZapA=GetObjectByTag("pl_beholdzap001");
 object oZapB=GetObjectByTag("pl_beholdzap002");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SignalEvent(oZapA,EventUserDefined(100));
 SignalEvent(oZapB,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
