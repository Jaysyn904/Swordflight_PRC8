void main()
{
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oBones=GetNearestObjectByTag("pl_skeleton"+sID);
 int nDoneA=GetLocalInt(OBJECT_SELF,"SIGNALDONE");
 int nDoneB=GetLocalInt(oBones,"SIGNALDONE");

 if (nDoneA==FALSE && nDoneB==FALSE)
  {
   SignalEvent(oBones,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
   SetLocalInt(oBones,"SIGNALDONE",TRUE);
  }
}
