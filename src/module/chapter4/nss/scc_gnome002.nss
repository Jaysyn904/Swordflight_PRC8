//Check if PC is a gnome & NPC is not, plus random factor

#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nRnd=d4();

 if (nRnd > 1)
  return FALSE;

 if (MyPRCGetRacialType(OBJECT_SELF)==RACIAL_TYPE_GNOME)
  return FALSE;

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  return TRUE;

 return FALSE;
}
