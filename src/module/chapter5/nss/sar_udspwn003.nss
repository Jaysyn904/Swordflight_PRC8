void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oBonesA=GetObjectByTag("pl_yngobone101");
 object oBonesB=GetObjectByTag("pl_yngobone102");
 object oBonesC=GetObjectByTag("pl_yngobone103");
 object oBonesD=GetObjectByTag("pl_yngobone104");


 if (nDone==TRUE)
  return;

 if (nUser==150)
  {
   SignalEvent(oBonesA,EventUserDefined(100));
   SignalEvent(oBonesB,EventUserDefined(100));
   SignalEvent(oBonesC,EventUserDefined(100));
   SignalEvent(oBonesD,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
