int StartingConditional()
{
 int nSpy=GetLocalInt(GetModule(),"KHACHSPY");

 if (nSpy==1)
  return TRUE;

 return FALSE;
}
