int StartingConditional()
{
 if (GetLocalInt(OBJECT_SELF,"RESTDONE") == 1)
  return TRUE;

 return FALSE;
}
