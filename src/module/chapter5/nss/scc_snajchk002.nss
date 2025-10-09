int StartingConditional()
{
 int nSnaj=GetLocalInt(GetModule(),"SNAJAGHDEAD");

 if (nSnaj==TRUE)
  return TRUE;

 return FALSE;
}
