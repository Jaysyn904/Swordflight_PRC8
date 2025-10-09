int StartingConditional()
{
 int nKill=GetLocalInt(GetModule(),"FARMKILL");

 if (nKill > 2)
  return TRUE;

 return FALSE;
}
