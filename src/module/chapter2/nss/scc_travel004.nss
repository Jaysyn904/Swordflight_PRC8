int StartingConditional()
{
 string sTag=GetTag(GetArea(OBJECT_SELF));
 int nQuest=GetLocalInt(GetModule(),"SWAMPQUEST");

 if (sTag=="xspiderswamp001")
  return FALSE;

 if (nQuest < 2)
  return FALSE;

 return TRUE;
}
