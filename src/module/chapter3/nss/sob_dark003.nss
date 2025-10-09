void main()
{
 location lPortA=GetLocation(GetNearestObjectByTag("wp_negport001",OBJECT_SELF));
 location lPortB=GetLocation(GetNearestObjectByTag("wp_negport002",OBJECT_SELF));
 int nState=GetLocalInt(OBJECT_SELF,"PORTREADY");
 int nRndA=d2();
 int nRndB=d4();

 if (nRndA==1)
  return;

 if (nState==FALSE)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_negport001",lPortA);
   CreateObject(OBJECT_TYPE_PLACEABLE,"pl_negport002",lPortB);
   SetLocalInt(OBJECT_SELF,"PORTREADY",TRUE);
  }

 else if (nState==TRUE && nRndB < 3)
  {
   DestroyObject(GetNearestObjectByTag("pl_negport001"));
   DestroyObject(GetNearestObjectByTag("pl_negport002"));
   SetLocalInt(OBJECT_SELF,"PORTREADY",FALSE);
  }
}
