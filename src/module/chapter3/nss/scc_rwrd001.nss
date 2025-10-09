int StartingConditional()
{
 int nDone=GetLocalInt(GetArea(OBJECT_SELF),"REWARDDONE");

 if (nDone==TRUE)
  return TRUE;

 return FALSE;
}
