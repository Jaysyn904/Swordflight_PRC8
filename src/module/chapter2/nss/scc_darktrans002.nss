int StartingConditional()
{
 int nCave=GetLocalInt(GetArea(OBJECT_SELF),"DARKCAVE");

 if (nCave==TRUE)
  return TRUE;

 return FALSE;
}
