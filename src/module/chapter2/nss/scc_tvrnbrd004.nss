int StartingConditional()
{
 int nBard=GetLocalInt(OBJECT_SELF,"TAVERNBARD");

 if (nBard==4)
  return TRUE;

 return FALSE;
}
