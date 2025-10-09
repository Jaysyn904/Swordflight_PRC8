int StartingConditional()
{
 object oArea=GetArea(OBJECT_SELF);
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 if (GetTag(oArea) == "ratcenter001" && nQuest < 4)
  return TRUE;

 return FALSE;
}
