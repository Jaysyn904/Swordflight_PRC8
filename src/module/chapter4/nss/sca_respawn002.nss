void main()
{
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nLimit=GetLocalInt(GetModule(),"BASERSPWNLIMIT");
 int nRsleft=nLimit-nRspwn;

 if (nRspwn==1)
  {
   SetCustomToken(66101,IntToString(nRspwn)+" time");
  }

 else
  {
   SetCustomToken(66101,IntToString(nRspwn)+" times");
  }


 if (nRsleft==1)
  {
   SetCustomToken(66102,"only once more");
  }

 else
  {
   SetCustomToken(66102,IntToString(nRsleft)+" additional times");
  }

}
