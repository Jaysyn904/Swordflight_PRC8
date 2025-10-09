void main()
{
 int nCount=GetLocalInt(OBJECT_SELF,"COUNTDOWN");

 if (nCount > 20)
  return;

 if (nCount==20)
  SignalEvent(OBJECT_SELF,EventUserDefined(100));

 else
  SetLocalInt(OBJECT_SELF,"COUNTDOWN",nCount+1);
}
