// This and other scripts used to respawn vampires are mostly copied, with modifications,
// from the various "q3c_" scripts used in HOTU

void CreateGas(location lLoc, location lTarget)
{
 object oGas=CreateObject(OBJECT_TYPE_CREATURE,"vmprgas001",lLoc);
 SetLocalLocation(oGas,"TARGET",lTarget);
 AssignCommand(oGas,ClearAllActions());
 AssignCommand(oGas,ActionForceMoveToLocation(lTarget, TRUE, 5.0));
 DelayCommand(5.5,DestroyObject(oGas));
}

void main()
{
 int nEvent = GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oStatueA=GetObjectByTag("pl_gargstat101");
 object oStatueB=GetObjectByTag("pl_gargstat102");
 object oStatueC=GetObjectByTag("pl_gargstat103");
 object oStatueD=GetObjectByTag("pl_gargstat104");
 object oStatueE=GetObjectByTag("pl_gargstat105");
 object oStatueF=GetObjectByTag("pl_gargstat106");
 object oStatueG=GetObjectByTag("pl_gargstat107");
 object oStatueH=GetObjectByTag("pl_gargstat108");
 object oStatueI=GetObjectByTag("pl_gargstat109");
 object oStatueJ=GetObjectByTag("pl_gargstat110");
 object oStatueK=GetObjectByTag("pl_gargstat111");
 object oStatueL=GetObjectByTag("pl_gargstat112");
 object oStatueM=GetObjectByTag("pl_gargstat113");
 object oStatueN=GetObjectByTag("pl_gargstat114");
 object oStatueO=GetObjectByTag("pl_gargstat115");
 object oStatueP=GetObjectByTag("pl_gargstat116");

 if (nEvent == 100) // create gaseous form for the vampires
  {
   location lCreate=GetLocalLocation(OBJECT_SELF,"GAS_LOC");
   location lTarget=GetLocalLocation(OBJECT_SELF,"GAS_TARGET");
   DelayCommand(0.5, CreateGas(lCreate, lTarget));
  }

 if (nEvent==150 && nDone==FALSE)
  {
   SignalEvent(oStatueA,EventUserDefined(100));
   SignalEvent(oStatueB,EventUserDefined(100));
   SignalEvent(oStatueC,EventUserDefined(100));
   SignalEvent(oStatueD,EventUserDefined(100));
   SignalEvent(oStatueE,EventUserDefined(100));
   SignalEvent(oStatueF,EventUserDefined(100));
   SignalEvent(oStatueG,EventUserDefined(100));
   SignalEvent(oStatueH,EventUserDefined(100));
   SignalEvent(oStatueI,EventUserDefined(100));
   SignalEvent(oStatueJ,EventUserDefined(100));
   SignalEvent(oStatueK,EventUserDefined(100));
   SignalEvent(oStatueL,EventUserDefined(100));
   SignalEvent(oStatueM,EventUserDefined(100));
   SignalEvent(oStatueN,EventUserDefined(100));
   SignalEvent(oStatueO,EventUserDefined(100));
   SignalEvent(oStatueP,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
