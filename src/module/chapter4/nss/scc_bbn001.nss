//Check if PC is a Barbarian.
//Also includes random factor.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_BARBARIAN,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
