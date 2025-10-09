int StartingConditional()
{
 int nQuest=GetLocalInt(GetArea(OBJECT_SELF),"CONVODONE");

 if (nQuest==TRUE)
  return FALSE;

 return TRUE;
}
