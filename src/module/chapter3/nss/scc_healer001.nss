//Check if PC has ability to innately cast Remove Disease Spell. For simplicity, some special cases (e.g. bards) not included.

#include "prc_class_const"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 
	int nClassA=GetLevelByClass(CLASS_TYPE_CLERIC,oPC);
	int nClassB=GetLevelByClass(CLASS_TYPE_DRUID,oPC);
	int nClassC=GetLevelByClass(CLASS_TYPE_PALADIN,oPC);
	int nClassD=GetLevelByClass(CLASS_TYPE_RANGER,oPC);
	int nClassE=GetLevelByClass(CLASS_TYPE_HEALER,oPC);
	int nClassF=GetLevelByClass(CLASS_TYPE_SHAMAN,oPC);
	
	int nWis=GetAbilityScore(oPC,ABILITY_WISDOM,TRUE);

 if (nClassC > 2)
  return TRUE;

 if (nClassA > 4 && nWis > 12)
  return TRUE;

 if (nClassB > 4 && nWis > 12)
  return TRUE;

 if (nClassD > 11 && nWis > 12)
  return TRUE;

 if (nClassE > 4 && nWis > 12)
  return TRUE;

 if (nClassF > 4 && nWis > 12)
  return TRUE;

 return FALSE;
}
