int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nTry=GetLocalInt(oArea,"TRACKDONE");

 if (nTry==TRUE)
  return TRUE;

 return FALSE;
}
