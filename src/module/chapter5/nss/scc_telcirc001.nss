int StartingConditional()
{
 int nActive=GetLocalInt(GetModule(),"TELACTIVEB");

 if (nActive==FALSE)
  return TRUE;

 return FALSE;
}
