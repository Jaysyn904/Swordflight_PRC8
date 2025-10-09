int StartingConditional()
{
 int nActive=GetLocalInt(GetModule(),"TELACTIVEB");

 if (nActive==TRUE)
  return TRUE;

 return FALSE;
}
