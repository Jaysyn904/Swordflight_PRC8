//Check if PC is a Divine Champoion.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
