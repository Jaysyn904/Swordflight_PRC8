#include "prc_class_const"
#include "prc_feat_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
	
	float fWis=IntToFloat(GetAbilityModifier(ABILITY_WISDOM,oPC));
	
	float fDrd =	IntToFloat(GetLevelByClass(CLASS_TYPE_DRUID, oPC));
	float fRng = 	IntToFloat(GetLevelByClass(CLASS_TYPE_RANGER, oPC));
	float fBbn = 	IntToFloat(GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC));
	float fHath = 	IntToFloat(GetLevelByClass(CLASS_TYPE_HATHRAN, oPC));
	float fJWW = 	IntToFloat(GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC));
	float fShm = 	IntToFloat(GetLevelByClass(CLASS_TYPE_SHAMAN, oPC));
	
	float fNat =	(fDrd*3.5)+(fRng*2.5)+(fBbn*1.5)+(fHath*2.5)+(fShm*3.5)+(fJWW*1.5);
	float fRnd =	IntToFloat((Random(100)+1));
	float fCheck =	fRnd+fNat+fWis;

	if (GetHasFeat(FEAT_PLANT_DOMAIN_POWER, oPC))
		fCheck = fCheck+15.0;

	if (GetHasFeat(FEAT_PLANT, oPC))
		fCheck = fCheck+15.0;

	if (fCheck > 66.66)
		return TRUE;

	return FALSE;
}
