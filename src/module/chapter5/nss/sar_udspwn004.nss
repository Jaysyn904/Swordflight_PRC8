void main()
{
 int nUser=GetUserDefinedEventNumber();
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 object oBonesA=GetObjectByTag("pl_yngocorpse101");
 object oBonesB=GetObjectByTag("pl_yngocorpse102");
 object oBonesC=GetObjectByTag("pl_yngocorpse103");
 object oBonesD=GetObjectByTag("pl_yngocorpse104");
 object oBonesE=GetObjectByTag("pl_yngocorpse105");
 object oBonesF=GetObjectByTag("pl_yngocorpse106");
 object oBonesG=GetObjectByTag("pl_yngocorpse107");
 object oBonesH=GetObjectByTag("pl_yngocorpse108");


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
   SignalEvent(oBonesG,EventUserDefined(100));
   SignalEvent(oBonesH,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
