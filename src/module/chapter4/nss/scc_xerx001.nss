int StartingConditional()
{
 int nXerx=GetLocalInt(GetModule(),"XERXBEGUN");

 if (nXerx==2)
  return TRUE;

 return FALSE;
}
