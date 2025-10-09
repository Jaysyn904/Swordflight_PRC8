#include "prc_feat_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();

	if (GetHasFeat(FEAT_TURN_UNDEAD, oPC))
		return TRUE;

	if (GetHasFeat(FEAT_OPPORTUNISTIC_PIETY_TURN, oPC))
		return TRUE;			

	return FALSE;
}
