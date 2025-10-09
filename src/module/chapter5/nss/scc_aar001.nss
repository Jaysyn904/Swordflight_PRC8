//Check if PC is an arcane archer
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC))
  return TRUE;

 return FALSE;
}
