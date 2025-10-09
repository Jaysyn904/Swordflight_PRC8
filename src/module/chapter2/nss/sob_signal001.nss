void main()
{
 int nDone=GetLocalInt(OBJECT_SELF,"SIGNALDONE");

 if (nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"SIGNALDONE",TRUE);
  }
}
