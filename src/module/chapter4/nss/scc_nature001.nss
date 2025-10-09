 //Check if PC is a Druid or Ranger of at least 4 level (i.e. able to cast spells).
 
 #include "prc_class_const"
 
int StartingConditional()
{
	object oPC = GetPCSpeaker();

	if (GetLevelByClass(CLASS_TYPE_DRUID,oPC) >= 1)
	return TRUE;

	if (GetLevelByClass(CLASS_TYPE_SHAMAN,oPC) >= 1)
	return TRUE;

	if (GetLevelByClass(CLASS_TYPE_JUSTICEWW,oPC) >= 1)
	return TRUE;

	if (GetLevelByClass(CLASS_TYPE_RANGER,oPC) >=4)
	return TRUE;

	return FALSE;
}

