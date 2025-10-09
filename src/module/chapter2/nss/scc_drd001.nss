//Check if PC is a Druid.
int StartingConditional()
{
 if (GetLevelByClass(CLASS_TYPE_DRUID,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
