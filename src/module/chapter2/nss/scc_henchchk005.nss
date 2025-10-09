int StartingConditional()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 int nQuest=GetLocalInt(oArea,"DESERT");

 if (GetTag(GetArea(oSelf))=="spiderswamp007")
  return FALSE;

 if (nQuest==TRUE)
  return FALSE;

 return TRUE;
}
