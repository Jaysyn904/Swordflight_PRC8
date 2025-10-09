#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
	int nArc = GetLevelByClass(CLASS_TYPE_SORCERER, oPC)
				+GetLevelByClass(CLASS_TYPE_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_TRUENECRO, oPC)
				+GetLevelByClass(CLASS_TYPE_SUBLIME_CHORD, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCHMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_PALE_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_FMM, oPC)
				+GetLevelByClass(CLASS_TYPE_ANIMA_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_HARPERMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_RED_WIZARD, oPC)
				+GetLevelByClass(CLASS_TYPE_WILD_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCTRICK, oPC)
				+GetLevelByClass(CLASS_TYPE_BLOOD_MAGUS, oPC)
				+GetLevelByClass(CLASS_TYPE_ULTIMATE_MAGUS, oPC)
				+GetLevelByClass(CLASS_TYPE_HAVOC_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WAR_WIZARD_OF_CORMYR, oPC)
				+GetLevelByClass(CLASS_TYPE_RAGE_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_FROST_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_JADE_PHOENIX_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_MYSTIC_THEURGE, oPC)
				+GetLevelByClass(CLASS_TYPE_SPELLSWORD, oPC)
				+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER, oPC)
				+GetLevelByClass(CLASS_TYPE_ELDRITCH_KNIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_ELEMENTAL_SAVANT, oPC)
				+GetLevelByClass(CLASS_TYPE_CULTIST_SHATTERED_PEAK, oPC)
				+GetLevelByClass(CLASS_TYPE_ARCANE_DUELIST, oPC)
				+GetLevelByClass(CLASS_TYPE_ABJURANT_CHAMPION, oPC)
				+GetLevelByClass(CLASS_TYPE_OOZEMASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_SPELLDANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_WAYFARER_GUIDE, oPC)
				+GetLevelByClass(CLASS_TYPE_ALIENIST, oPC)
				+GetLevelByClass(CLASS_TYPE_BONDED_SUMMONNER, oPC)
				+GetLevelByClass(CLASS_TYPE_BLADESINGER, oPC)
				+GetLevelByClass(CLASS_TYPE_MAGEKILLER, oPC)
				+GetLevelByClass(CLASS_TYPE_ACOLYTE, oPC)
				+GetLevelByClass(CLASS_TYPE_SPELLDANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_WAYFARER_GUIDE, oPC)
				+GetLevelByClass(CLASS_TYPE_SOULCASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_NOCTUMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DIABOLIST, oPC)
				+GetLevelByClass(CLASS_TYPE_MAESTER, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_HARPER, oPC)
				+GetLevelByClass(CLASS_TYPE_THRALL_OF_GRAZZT_A, oPC)
				+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
				+GetLevelByClass(CLASS_TYPE_CEREBREMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_HAVOC_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_DISCIPLE_OF_ASMODEUS, oPC)
				+GetLevelByClass(CLASS_TYPE_WAR_WIZARD_OF_CORMYR, oPC)
				+GetLevelByClass(CLASS_TYPE_TALON_OF_TIAMAT, oPC)
				+GetLevelByClass(CLASS_TYPE_FROST_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONHEART_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
				+GetLevelByClass(CLASS_TYPE_CEREBREMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_HAVOC_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_DISCIPLE_OF_ASMODEUS, oPC)
				+GetLevelByClass(CLASS_TYPE_WAR_WIZARD_OF_CORMYR, oPC)
				+GetLevelByClass(CLASS_TYPE_TALON_OF_TIAMAT, oPC)
				+GetLevelByClass(CLASS_TYPE_FROST_MAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONHEART_MAGE, oPC);
		
 int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
 int nReward=nArc*1000;
 int nBonus=nUmd*5;

 if (nBonus > 0)
  nReward=nReward+nBonus;

 if (nReward < 1)
  nReward=25;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
