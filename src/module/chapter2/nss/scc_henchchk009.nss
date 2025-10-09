int StartingConditional()
{
 int nTal=GetLocalInt(GetModule(),"TALUDEAD");
 int nSnaj=GetLocalInt(GetModule(),"SNAJAGHDEAD");

 if (nTal==FALSE)
  return FALSE;

 if (nSnaj==FALSE)
  return FALSE;

 return TRUE;
}
