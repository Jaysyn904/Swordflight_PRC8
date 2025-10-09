int StartingConditional()
{
 int nShan=GetLocalInt(OBJECT_SELF,"SHANDAR");

 if (nShan==1)
  return TRUE;

 return FALSE;
}
