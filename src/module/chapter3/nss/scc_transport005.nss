int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");

 if (nDir==2)
  return TRUE;

 return FALSE;
}
