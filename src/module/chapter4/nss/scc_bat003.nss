int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nDone=GetLocalInt(oArea,"BATREWARDDONE");

 if (nDone==TRUE)
  return FALSE;

 return TRUE;
}
