int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (GetTag(oArea) == "firecom003")
  return FALSE;

 if (nQuest > 3)
  return TRUE;

 return FALSE;
}
