//Check if PC is small or tiny creature
#include "prc_inc_spells"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nSize=PRCGetCreatureSize(oPC);

 if (nSize==CREATURE_SIZE_SMALL)
  return TRUE;

 if (nSize==CREATURE_SIZE_TINY)
  return TRUE;

 return FALSE;
}
