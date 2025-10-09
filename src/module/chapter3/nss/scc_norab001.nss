int StartingConditional()
{
 int nMaz=GetLocalInt(GetModule(),"MAZARA");

 if (nMaz != 2)
  return TRUE;

 return FALSE;
}
