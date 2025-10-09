int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"DWARFWRECK");

 if (nCount >= 6)
  return TRUE;

 return FALSE;
}
