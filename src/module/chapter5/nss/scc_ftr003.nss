//Check if PC is a fighter.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_FIGHTER,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
