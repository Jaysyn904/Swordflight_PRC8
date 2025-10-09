int StartingConditional()
{
 int nXerx=GetLocalInt(GetModule(),"XERXBEGUN");

 if (nXerx==1)
  return TRUE;

 return FALSE;
}
