int StartingConditional()
{
 int nSnaj=GetLocalInt(GetModule(),"SNAJAGHDEAD");
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nSnaj==FALSE)
  return FALSE;

 if (nCount == 7)
  return TRUE;

 return FALSE;
}
