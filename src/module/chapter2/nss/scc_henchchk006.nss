int StartingConditional()
{
 object oSelf=OBJECT_SELF;
 object oArea=GetArea(oSelf);
 int nQuest=GetLocalInt(oArea,"DESERT");

 if (nQuest==TRUE)
  return TRUE;

 return FALSE;
}
