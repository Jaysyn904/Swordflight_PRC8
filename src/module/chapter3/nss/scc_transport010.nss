int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");

 if (nDir==6)
  return TRUE;

 return FALSE;
}
