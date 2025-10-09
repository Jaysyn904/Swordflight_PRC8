//returns true if NOT a nature class.

#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();
	
	int nRng = GetLevelByClass(CLASS_TYPE_RANGER, oPC);
	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID, oPC);
	int nHth = GetLevelByClass(CLASS_TYPE_HATHRAN, oPC);
	int nTot = GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC);
	int nShf = GetLevelByClass(CLASS_TYPE_SHIFTER, oPC);
	int nSh2 = GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC);	
	int nBcM = GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC);
	int nDst = GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC);
	int nNen = GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);
	int nTrg = GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC);
	int nSha = GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
	
	
	if (nRng+nDrd+nHth+nTot+nShf+nSh2+nBcM+nDst+nNen+nTrg+nSha >= 1)
		return FALSE;

	return TRUE;
}
