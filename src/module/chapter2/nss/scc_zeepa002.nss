int StartingConditional()
{
 int nKill=GetLocalInt(GetModule(),"DRYADKILL");

 if (nKill > 1)
  return TRUE;

 return FALSE;
}
