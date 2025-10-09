//Check if PC is a half-orc & NPC is not, plus random factor

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRnd=d4();

 if (nRnd > 1)
  return FALSE;

 if (MyPRCGetRacialType(OBJECT_SELF)==RACIAL_TYPE_HALFORC)
  return FALSE;

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_HALFORC)
  return TRUE;

 return FALSE;
}
