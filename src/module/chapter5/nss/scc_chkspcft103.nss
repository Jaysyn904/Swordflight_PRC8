//Check to see if character does NOT have access to the Turn Undead ability.

int StartingConditional()
{
	object oPC = GetPCSpeaker();

	int nBonus = GetSkillRank(SKILL_SPELLCRAFT,oPC);
	int nLevel = GetHitDice(oPC);

	float fAdjustA = IntToFloat(nLevel)/2.0;
	//float fAdjustB = IntToFloat(nLevel)/7.5; //4.5, 5.5

	int nAdjustA = FloatToInt(fAdjustA);
	int nAdjustB = d3();//FloatToInt(fAdjustB)+1;

	int nDC=(nAdjustA+nAdjustB+18);
	
	if (GetHasFeat(FEAT_TURN_UNDEAD, oPC))
		return FALSE;

/* 	if(GetLevelByClass(CLASS_TYPE_CLERIC,oPC) >= 1)
	return FALSE;
	if(GetLevelByClass(CLASS_TYPE_PALADIN,oPC) >= 3)
	return FALSE;
	if(GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC) >= 3)
	return FALSE; */

	if ((d20()+nBonus) >= nDC)
		return TRUE;

	return FALSE;
}
