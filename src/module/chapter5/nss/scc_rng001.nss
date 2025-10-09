//Check if PC is a Ranger
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_RANGER,oPC) < 1)
  return FALSE;

 return TRUE;
}
