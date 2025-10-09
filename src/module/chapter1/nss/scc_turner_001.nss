//Check if player can turn undead.
#include "prc_inc_spells"

int StartingConditional()
{
	object oPC	= GetPCSpeaker();

	if(GetHasFeat(FEAT_TURN_UNDEAD, oPC) || (GetHasFeat(FEAT_OPPORTUNISTIC_PIETY_TURN, oPC)))
     return TRUE;

 return FALSE;
}
