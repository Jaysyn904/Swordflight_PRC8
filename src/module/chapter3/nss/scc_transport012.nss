int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");

 if (nDir==8)
  return TRUE;

 return FALSE;
}
