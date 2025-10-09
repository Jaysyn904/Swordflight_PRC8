//Check if PC is a Blackguard.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_BLACKGUARD,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
