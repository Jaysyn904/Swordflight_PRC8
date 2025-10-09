//Check if PC is a sorcerer
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetLevelByClass(CLASS_TYPE_SORCERER,oPC))
  return TRUE;

 return FALSE;
}
