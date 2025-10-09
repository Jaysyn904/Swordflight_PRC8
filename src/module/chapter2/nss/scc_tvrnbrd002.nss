int StartingConditional()
{
 int nBard=GetLocalInt(OBJECT_SELF,"TAVERNBARD");

 if (nBard==2)
  return TRUE;

 return FALSE;
}
