void main()
{
 int nDone=GetLocalInt(OBJECT_SELF,"GARGSPWN");

 if (nDone==FALSE)
  {
   SignalEvent(OBJECT_SELF,EventUserDefined(100));
   SetLocalInt(OBJECT_SELF,"GARGSPWN",TRUE);
  }
}
