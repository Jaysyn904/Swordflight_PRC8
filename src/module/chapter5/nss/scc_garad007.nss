int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"GARSTR");

 if (nCount > 0)
  return FALSE;

 return TRUE;
}
