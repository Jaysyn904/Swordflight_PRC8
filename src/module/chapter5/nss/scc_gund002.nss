int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"GUNDSTR");

 if (nCount > 0)
  return FALSE;

 return TRUE;
}
