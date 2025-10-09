void main()
{
 int nEvent = GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oStatueA=GetObjectByTag("pl_gargstat201");
 object oStatueB=GetObjectByTag("pl_gargstat202");
 object oStatueC=GetObjectByTag("pl_gargstat203");
 object oStatueD=GetObjectByTag("pl_gargstat204");
 object oStatueE=GetObjectByTag("pl_gargstat205");
 object oStatueF=GetObjectByTag("pl_gargstat206");
 object oStatueG=GetObjectByTag("pl_gargstat207");
 object oStatueH=GetObjectByTag("pl_gargstat208");
 object oStatueI=GetObjectByTag("pl_gargstat209");
 object oStatueJ=GetObjectByTag("pl_gargstat210");
 object oStatueK=GetObjectByTag("pl_gargstat211");
 object oStatueL=GetObjectByTag("pl_gargstat212");
 object oStatueM=GetObjectByTag("pl_gargstat213");
 object oStatueN=GetObjectByTag("pl_gargstat214");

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
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
