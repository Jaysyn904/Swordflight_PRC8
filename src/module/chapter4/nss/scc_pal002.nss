//Check if PC is a Paladin.
//Also includes random factor.
int StartingConditional()
{
 int nRnd=d6();

 if (nRnd >1)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_PALADIN,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
