int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");

 if (nDir==3)
  return TRUE;

 return FALSE;
}
