void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oGargA=GetNearestObjectByTag("pl_gargstat101");
 object oGargB=GetNearestObjectByTag("pl_gargstat102");
 object oGargC=GetNearestObjectByTag("pl_gargstat103");
 object oGargD=GetNearestObjectByTag("pl_gargstat104");
 object oGargE=GetNearestObjectByTag("pl_gargstat105");
 object oGargF=GetNearestObjectByTag("pl_gargstat106");
 object oGargG=GetNearestObjectByTag("pl_gargstat107");
 object oGargH=GetNearestObjectByTag("pl_gargstat108");
 object oGargI=GetNearestObjectByTag("pl_gargstat109");
 object oGargJ=GetNearestObjectByTag("pl_gargstat110");

 if (nUser==150)
  {
   SignalEvent(oGargA,EventUserDefined(100));
   SignalEvent(oGargB,EventUserDefined(100));
   SignalEvent(oGargC,EventUserDefined(100));
   SignalEvent(oGargD,EventUserDefined(100));
   SignalEvent(oGargE,EventUserDefined(100));
   SignalEvent(oGargF,EventUserDefined(100));
   SignalEvent(oGargG,EventUserDefined(100));
   SignalEvent(oGargH,EventUserDefined(100));
   SignalEvent(oGargI,EventUserDefined(100));
   SignalEvent(oGargJ,EventUserDefined(100));
  }
}
