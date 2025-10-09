void main()
{
 object oPC=GetEnteringObject();
 object oMark=GetObjectByTag("wp_darkloc001");
 int nCount=1;
 int nTrack;
 object oDark=GetNearestObjectByTag("pl_darkloc001",oMark,nCount);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;


 for (nTrack=1; nTrack < 16; nTrack++)
  {
   SignalEvent(oDark,EventUserDefined(100));
   nCount=nCount+1;
   oDark=GetNearestObjectByTag("pl_darkloc001",oMark,nCount);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
