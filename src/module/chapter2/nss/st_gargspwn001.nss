void main()
{
  int nUser=GetUserDefinedEventNumber();
 object oStatueA=GetObjectByTag("gargstat101");
 object oStatueB=GetObjectByTag("gargstat102");
 object oStatueC=GetObjectByTag("gargstat103");
 object oStatueD=GetObjectByTag("gargstat104");
 object oStatueE=GetObjectByTag("gargstat105");
 object oStatueF=GetObjectByTag("gargstat106");
 object oBonesA=GetObjectByTag("pl_desbones101");
 object oBonesB=GetObjectByTag("pl_desbones102");

 if (nUser==150)
  {
   SignalEvent(oStatueA,EventUserDefined(100));
   SignalEvent(oStatueB,EventUserDefined(100));
   SignalEvent(oStatueC,EventUserDefined(100));
   SignalEvent(oStatueD,EventUserDefined(100));
   SignalEvent(oStatueE,EventUserDefined(100));
   SignalEvent(oStatueF,EventUserDefined(100));
   SignalEvent(oBonesA,EventUserDefined(100));
   SignalEvent(oBonesB,EventUserDefined(100));
  }
}
