int StartingConditional()
{
 int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");

 if (nDir==1)
  return TRUE;

 return FALSE;
}
