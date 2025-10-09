//Check if PC is a dwarf & NPC is not, plus random factor

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRnd=d4();

 if (nRnd > 1)
  return FALSE;

 if (MyPRCGetRacialType(OBJECT_SELF)==RACIAL_TYPE_DWARF)
  return FALSE;

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  return TRUE;

 return FALSE;
}
