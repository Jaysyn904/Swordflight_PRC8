int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"PDPLGNG");

 if (nCount==4)
  return TRUE;

 return FALSE;
}
