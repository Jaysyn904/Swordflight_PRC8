int StartingConditional()
{
 int nRest=GetLocalInt(OBJECT_SELF,"RESTDONE");

 if (nRest > 1)
  return FALSE;

 return TRUE;
}
