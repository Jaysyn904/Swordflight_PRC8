int StartingConditional()
{
 int nQuest=GetLocalInt(GetArea(OBJECT_SELF),"COWFOUND");

 if (nQuest==1)
  return TRUE;

 return FALSE;
}
