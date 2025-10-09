void main()
{
 int nEvent = GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oStatueA=GetObjectByTag("pl_gargstat301");
 object oStatueB=GetObjectByTag("pl_gargstat302");
 object oStatueC=GetObjectByTag("pl_gargstat303");
 object oStatueD=GetObjectByTag("pl_gargstat304");
 object oStatueE=GetObjectByTag("pl_gargstat305");
 object oStatueF=GetObjectByTag("pl_gargstat306");
 object oStatueG=GetObjectByTag("pl_gargstat307");
 object oStatueH=GetObjectByTag("pl_gargstat308");
 object oStatueI=GetObjectByTag("pl_gargstat309");
 object oStatueJ=GetObjectByTag("pl_gargstat310");
 object oStatueK=GetObjectByTag("pl_gargstat311");
 object oStatueL=GetObjectByTag("pl_gargstat312");
 object oStatueM=GetObjectByTag("pl_gargstat313");
 object oStatueN=GetObjectByTag("pl_gargstat314");
 //object oStatueO=GetObjectByTag("pl_gargstat315");
 //object oStatueP=GetObjectByTag("pl_gargstat316");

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
   //SignalEvent(oStatueO,EventUserDefined(100));
   //SignalEvent(oStatueP,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
