void main()
{
 int nCount=GetLocalInt(GetModule(),"SUNKRUINCOUNT")+1;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nCount==7)
  {
   CreateItemOnObject("sunkruinkey001");
  }

 if (nDone==FALSE)
  {
   SetLocalInt(GetModule(),"SUNKRUINCOUNT",nCount);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);

   if (GetLocalInt(OBJECT_SELF,"SPECTREASURE")==FALSE)
    {
     ExecuteScript("x0_o2_anylow",OBJECT_SELF);
    }
  }
}
