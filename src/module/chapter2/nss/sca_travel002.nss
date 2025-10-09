#include "prc_class_const"
#include "prc_inc_util"
void main()
{
	object oPC=GetPCSpeaker();
	object oTrigA=GetObjectByTag("tg_transition301");
	object oTrigB=GetObjectByTag("tg_transition302");
	object oTalu=GetObjectByTag("talu001");
	object oSnaj=GetObjectByTag("snajagh001");
	object oBar=GetObjectByTag("barghun001");
	object oKel=GetObjectByTag("ishadin001");
	object oChel=GetObjectByTag("chelys001");
	object oZag=GetObjectByTag("zagash001");
	
	string sArea=GetTag(GetArea(OBJECT_SELF));
	
	int nDir=GetLocalInt(OBJECT_SELF,"DIRECTION");
	int nAmbush=GetLocalInt(GetModule(),"AMBUSHC");
	int nRnd=d2();
	int nWild=GetLocalInt(GetModule(),"WILDQUEST");
	int nClass;
	
	nClass = GetLevelByClass(CLASS_TYPE_DRUID,oPC)
			+GetLevelByClass(CLASS_TYPE_RANGER,oPC)
			+GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
			+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
			+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
			+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
			+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
			+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
			+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
			+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
			+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
			+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
			+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
			+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
			+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
			+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
			+GetLevelByClass(CLASS_TYPE_RUNESCARRED, oPC)
			+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
			+GetLevelByClass(CLASS_TYPE_FRE_BERSERKER, oPC)
			+GetLevelByClass(CLASS_TYPE_FROSTRAGER, oPC);

	if (nAmbush >= 5)
	{
		nRnd=d6(2);
	}

	if (nWild < 1 && nClass > 0)
	{
		AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_wildambush001")));
		SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
		DelayCommand(3.0,FloatingTextStringOnCreature("You come across something interesting while traveling to your destination.",oPC));
		SetLocalInt(GetModule(),"WILDQUEST",1);
	}

	else if (sArea != "ambushzone006" && nRnd == 2 && nDir == 1)
	{
		AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance005")));
		SetLocalInt(oTrigA,"NOGO",TRUE);
		SetLocalInt(oTrigB,"NOGO",FALSE);
		SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
	}

	else if (sArea != "ambushzone006" && nRnd == 2 && nDir == 2)
	{
		AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_ambushentrance006")));
		SetLocalInt(oTrigB,"NOGO",TRUE);
		SetLocalInt(oTrigA,"NOGO",FALSE);
		SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+1);
	}

	else
	{
		AssignCommand(oPC,JumpToObject(GetObjectByTag("wp_mirentrance001")));
		SetCalendar(GetCalendarYear(),GetCalendarMonth(),GetCalendarDay()+7);
		DelayCommand(3.0,FloatingTextStringOnCreature("After about a week of travel, you eventually reach your destination.",oPC));
		DelayCommand(3.2,PRCForceRest(oPC));

		if (GetAssociateType(oTalu)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oTalu))
			PRCForceRest(oTalu);

		if (GetAssociateType(oSnaj)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oSnaj))
			PRCForceRest(oSnaj);

		if (GetAssociateType(oBar)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oBar))
			PRCForceRest(oBar);

		if (GetAssociateType(oKel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oKel))
			PRCForceRest(oKel);

		if (GetAssociateType(oChel)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oChel))
			PRCForceRest(oChel);

		if (GetAssociateType(oZag)==ASSOCIATE_TYPE_HENCHMAN && !GetIsDead(oZag))
			PRCForceRest(oZag);
	}
}