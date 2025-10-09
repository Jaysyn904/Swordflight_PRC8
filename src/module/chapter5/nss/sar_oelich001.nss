void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oUtil=GetObjectByTag("pl_lichaoe001");
 object oZapA=GetObjectByTag("pl_lichzap001");
 object oZapB=GetObjectByTag("pl_lichzap002");
 location lAlignA=GetLocation(GetObjectByTag("pl_alignpillar001"));
 location lAlignB=GetLocation(GetObjectByTag("pl_alignpillar002"));
 location lAlignC=GetLocation(GetObjectByTag("pl_alignpillar003"));
 location lAlignD=GetLocation(GetObjectByTag("pl_alignpillar004"));

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(OBJECT_SELF,"PCHERE",TRUE);

 if (nDone==FALSE)
  {
   SignalEvent(oUtil,EventUserDefined(100));
   SignalEvent(oZapA,EventUserDefined(100));
   SignalEvent(oZapB,EventUserDefined(100));
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignA,FALSE,"pl_lichlight001");
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignB,FALSE,"pl_lichlight001");
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignC,FALSE,"pl_lichlight001");
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignD,FALSE,"pl_lichlight001");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
