int StartingConditional()
{
	object oPC = GetPCSpeaker();
	//int nClass = GetLevelByClass(CLASS_TYPE_DRUID,oPC)+GetLevelByClass(CLASS_TYPE_RANGER,oPC);
	object oVictim = OBJECT_SELF;
	
	int nSick = GetLocalInt(oVictim,"DISEASED");
	effect eVictim = GetFirstEffect(oVictim);
	int nCheck = 0;
	int nCount = GetLocalInt(OBJECT_SELF,"PCTALK");

	while (GetIsEffectValid(eVictim) && nCheck==0)
	{
		if (GetEffectType(eVictim)==EFFECT_TYPE_DISEASE)
			nCheck = 1;

		eVictim = GetNextEffect(oVictim);
	}

	if (nCheck==1)
	return FALSE;

	if (nSick==FALSE)
	return FALSE;

	if (nCount==1)
	return TRUE;

	return FALSE;
}