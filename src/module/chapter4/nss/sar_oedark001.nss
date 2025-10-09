void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oTower=GetObjectByTag("pl_utiltower002");

 if (nDone==TRUE)
   return;

 if (!GetIsPC(oPC))
  return;

 SignalEvent(oTower,EventUserDefined(100));
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
