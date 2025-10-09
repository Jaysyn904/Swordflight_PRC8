void main()
{
 object oSelf=OBJECT_SELF;
 int nReady=GetLocalInt(oSelf,"READY");
 int nRndA=Random(4)+2;
 int nRndB=Random(3)+1;

 if (nReady==TRUE)
  {
   CreateItemOnObject("nw_it_mpotion003",oSelf,nRndA);
   CreateItemOnObject("curesevpot001",oSelf,nRndB);
   CreateItemOnObject("nw_it_medkit003",oSelf,nRndB);
   SetLocalInt(oSelf,"READY",FALSE);
  }
}
