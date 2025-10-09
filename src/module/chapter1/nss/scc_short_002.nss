//Check if PC is a small creature
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nSize=GetCreatureSize(oPC);

 if (nSize==CREATURE_SIZE_SMALL || nSize==CREATURE_SIZE_TINY)
  return TRUE;

 return FALSE;
}
