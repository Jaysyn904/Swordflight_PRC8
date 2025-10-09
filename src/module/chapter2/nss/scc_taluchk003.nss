int StartingConditional()
{
 int nTal=GetLocalInt(GetModule(),"TALUDEAD");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTal==FALSE)
  return FALSE;

 if (nCount == 7)
  return TRUE;

 return FALSE;
}
