void main()
{
 object oPC=GetEnteringObject();
 object oKad=GetObjectByTag("kadigar001");
 object oZapA=GetNearestObjectByTag("pl_heal001",oKad,1);
 object oZapB=GetNearestObjectByTag("pl_heal001",oKad,2);
 object oZapC=GetNearestObjectByTag("pl_heal001",oKad,3);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SignalEvent(oZapA,EventUserDefined(100));
 SignalEvent(oZapB,EventUserDefined(100));
 SignalEvent(oZapC,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
