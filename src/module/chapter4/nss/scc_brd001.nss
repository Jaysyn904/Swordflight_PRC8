//Check if PC is a Bard.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_BARD,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
