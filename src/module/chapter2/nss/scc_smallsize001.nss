//Check if PC is small or tiny creature
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nSize=GetCreatureSize(oPC);

 if (nSize==CREATURE_SIZE_SMALL)
  return TRUE;

 if (nSize==CREATURE_SIZE_TINY)
  return TRUE;

 return FALSE;
}
