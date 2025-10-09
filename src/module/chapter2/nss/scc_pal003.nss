//Check if PC has paladin levels, current alignment irrelevant
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 1)
  return TRUE;

 return FALSE;
}
