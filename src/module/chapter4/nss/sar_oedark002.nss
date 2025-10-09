void main()
{
 object oPC=GetEnteringObject();
 object oSelf=OBJECT_SELF;
 int nDone=GetLocalInt(oSelf,"ONCEDONE");
 object oTower=GetObjectByTag("pl_utiltower006");


 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 SignalEvent(oTower,EventUserDefined(100));
 SetLocalInt(oSelf,"ONCEDONE",TRUE);
}
