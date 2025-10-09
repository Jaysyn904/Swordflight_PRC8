//Check if PC is a Dwarven Defender.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
