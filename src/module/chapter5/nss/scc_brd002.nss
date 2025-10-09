//Check if PC is a Bard.
//Also includes random factor.
int StartingConditional()
{
 int nRnd=d4();

 if (nRnd >1)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_BARD,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
