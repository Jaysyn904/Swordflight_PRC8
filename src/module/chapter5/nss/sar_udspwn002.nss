void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oBonesA=GetObjectByTag("pl_golbone101");
 object oBonesB=GetObjectByTag("pl_golbone102");
 object oBonesC=GetObjectByTag("pl_golbone103");
 object oBonesD=GetObjectByTag("pl_golbone104");
 object oBonesE=GetObjectByTag("pl_golbone105");
 object oBonesF=GetObjectByTag("pl_golbone106");

 if (nDone==TRUE)
  return;

 if (nUser==150)
  {
   SignalEvent(oBonesA,EventUserDefined(100));
   SignalEvent(oBonesB,EventUserDefined(100));
   SignalEvent(oBonesC,EventUserDefined(100));
   SignalEvent(oBonesD,EventUserDefined(100));
   SignalEvent(oBonesE,EventUserDefined(100));
   SignalEvent(oBonesF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
