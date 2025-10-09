int StartingConditional()
{
 int nTal=GetLocalInt(GetModule(),"TALUDEAD");

 if (nTal==TRUE)
  return TRUE;

 return FALSE;
}
