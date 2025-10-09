int StartingConditional()
{
 int nBard=GetLocalInt(OBJECT_SELF,"TAVERNBARD");

 if (nBard==1)
  return TRUE;

 return FALSE;
}
