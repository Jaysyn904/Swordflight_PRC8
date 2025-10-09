int StartingConditional()
{
 object oSelf=OBJECT_SELF;
 int nClass=GetLevelByClass(CLASS_TYPE_PALADIN,oSelf);

 if (nClass >= 4)
  return TRUE;

 return FALSE;
}
