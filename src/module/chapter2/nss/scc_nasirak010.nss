#include "prc_class_const"

int StartingConditional()
{
	object oPC=GetPCSpeaker();
	
	int nJournalA=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtA");
	int nJournalB=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtB");
	int nJournalC=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ilmtC");
	int nClass = GetLevelByClass(CLASS_TYPE_MONK, oPC)
				+ GetLevelByClass(CLASS_TYPE_SOHEI, oPC);
				+ GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC);

	if (nJournalA < 8)
		return FALSE;

	if (nJournalB < 5)
		return FALSE;

	if (nJournalC < 4)
		return FALSE;

	if (nClass < 1)
		return FALSE;

	return TRUE;
}
