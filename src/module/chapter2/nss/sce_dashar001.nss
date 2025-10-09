#include "prc_class_const"

void main()
{
	object oPC=GetPCSpeaker();
	int nCount=GetLocalInt(oPC,"PCTALK");
	object oLetter=GetItemPossessedBy(oPC,"hamadletter001");

	if (nCount <1)
	{
		if (GetIsObjectValid(oLetter))
		{
		DestroyObject(oLetter);
		}

		SetLocalInt(oPC,"PCTALK",1);
		AddJournalQuestEntry("j_fireorder",2,oPC);
	}

	if (GetLocalInt(OBJECT_SELF,"RNOTE")==TRUE &&
		GetLevelByClass(CLASS_TYPE_ROGUE, oPC) >=1 ||
		GetLevelByClass(CLASS_TYPE_NINJA, oPC) >=1 ||
		GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC) >=1 ||
		GetLevelByClass(CLASS_TYPE_BEGUILER, oPC) >=1 ||
		GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, oPC) >=1)
	{
		AddJournalQuestEntry("j_rajar",6,oPC);
		CreateItemOnObject("guardnote001",oPC);
		CreateItemOnObject("grdglmrod001",oPC);
		SetMapPinEnabled(GetObjectByTag("wp_tgdoornote001"),1);
		SetLocalInt(OBJECT_SELF,"RNOTE",FALSE);
	}

	else if (GetLocalInt(OBJECT_SELF,"RNOTE")==TRUE)
	{
		AddJournalQuestEntry("j_rajar",5,oPC);
		GiveXPToCreature(oPC,25);
		GiveGoldToCreature(oPC,150);
		SetLocalInt(OBJECT_SELF,"RNOTE",FALSE);
	}
}