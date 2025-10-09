//Check if PC is an Assassin.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_ASSASSIN,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
