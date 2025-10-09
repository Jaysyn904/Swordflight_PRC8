//Check if PC is not a paladin
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
  return FALSE;

 return TRUE;
}
