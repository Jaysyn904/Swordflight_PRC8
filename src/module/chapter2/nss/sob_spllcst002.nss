void main()
{
	int nSpell 	= GetLastSpell();
	object oPC 	= GetLastSpellCaster();
	int nXP		= 0;

	if (!GetLocked(OBJECT_SELF))
		return;

	if (GetIsPC(oPC))
	{
		nXP=75;
	}

	if (nSpell == SPELL_GHOUL_TOUCH)
	{
		SetLocked(OBJECT_SELF, FALSE);
		PlaySound("gui_picklockopen");
		SpeakString("The chest is unlocked by this spell.");
		GiveXPToCreature(oPC, nXP);
	}

	else
	{
		SpeakString("This spell seems to have no effect on the chest. Perhaps you should try something else.");
	}
}