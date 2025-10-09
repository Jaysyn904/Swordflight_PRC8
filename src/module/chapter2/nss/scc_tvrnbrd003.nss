int StartingConditional()
{
 int nBard=GetLocalInt(OBJECT_SELF,"TAVERNBARD");

 if (nBard==3)
  return TRUE;

 return FALSE;
}
