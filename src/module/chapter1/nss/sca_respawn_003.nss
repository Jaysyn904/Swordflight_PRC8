void main()
{
 int nRspwn=GetLocalInt(GetModule(),"RESPAWN");
 int nRsleft=30-nRspwn;

 if (nRspwn==1)
  {
   SetCustomToken(66103,IntToString(nRspwn)+" time");
  }

 else
  {
   SetCustomToken(66103,IntToString(nRspwn)+" times");
  }


 if (nRsleft==1)
  {
   SetCustomToken(66104,"only once more");
  }

 else if (nRsleft==0)
  {
   SetCustomToken(66104,"no more in the immediate future.");
  }

 else
  {
   SetCustomToken(66104,IntToString(nRsleft)+" additional times");
  }

}
