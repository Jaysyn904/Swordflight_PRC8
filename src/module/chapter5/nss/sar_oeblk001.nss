void main()
{
 object oPC=GetEnteringObject();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oUtil=GetObjectByTag("pl_blkaoe001");
 location lAlignA=GetLocation(GetObjectByTag("pl_alignpillar005"));
 location lAlignB=GetLocation(GetObjectByTag("pl_alignpillar006"));

 if (!GetIsPC(oPC))
  return;

 SetLocalInt(OBJECT_SELF,"PCHERE",TRUE);

 if (nDone==FALSE)
  {
   SignalEvent(oUtil,EventUserDefined(100));
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignA,FALSE,"pl_lichlight001");
   CreateObject(OBJECT_TYPE_PLACEABLE,"solpurple001",lAlignB,FALSE,"pl_lichlight001");
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
