int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nBD=GetLocalInt(oArea,"BACKDOWN");

 if (nBD==TRUE)
  return FALSE;

 return TRUE;
}
