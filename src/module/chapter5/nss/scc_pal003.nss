//Check if PC is a Paladin, without chekcing current alignment
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_PALADIN,oPC) < 1)
  return FALSE;

 return TRUE;
}
