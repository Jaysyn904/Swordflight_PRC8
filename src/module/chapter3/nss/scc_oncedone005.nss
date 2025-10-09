int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"CONVODONE");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
