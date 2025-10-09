int StartingConditional()
{
 int nQuest=GetLocalInt(GetArea(OBJECT_SELF),"COWFOUND");

 if (nQuest==2)
  return TRUE;

 return FALSE;
}
