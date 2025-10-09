//Check if PC is a Barbarian.
//Also includes random factor.
int StartingConditional()
{
 int nRnd=d4();

 if (nRnd >1)
  return FALSE;

 if (GetLevelByClass(CLASS_TYPE_BARBARIAN,GetPCSpeaker()) >= 1)
  return TRUE;

 return FALSE;
}
