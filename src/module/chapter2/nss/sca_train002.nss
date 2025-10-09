#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 
 int nLevel=GetHitDice(oPC);
 int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oPC)
			+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
			+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)+1;
 
 int nFeat=25;
 int nCombat;
 
 nCombat =	GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
				+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
				+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC)
				+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC);  
				+GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC);
				+GetLevelByClass(CLASS_TYPE_REAPING_MAULER, oPC);
				+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oPC);
				+GetLevelByClass(CLASS_TYPE_SAMURAI, oPC);
				+GetLevelByClass(CLASS_TYPE_MARSHAL, oPC);
				+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC);
				+GetLevelByClass(CLASS_TYPE_FORSAKER, oPC);
				+GetLevelByClass(CLASS_TYPE_DUELIST, oPC);
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC);
				+GetLevelByClass(CLASS_TYPE_COC, oPC);
				+GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC);
				+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC);
				+GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oPC);
				+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oPC);
				+GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oPC);
				+GetLevelByClass(CLASS_TYPE_RAVAGER, oPC);
				+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC);
				+GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oPC);
				+GetLevelByClass(CLASS_TYPE_INCANDESCENT_CHAMPION, oPC);
				+GetLevelByClass(CLASS_TYPE_LASHER, oPC);
				+GetLevelByClass(CLASS_TYPE_ORDER_BOW_INITIATE, oPC);
				+GetLevelByClass(CLASS_TYPE_SHOU, oPC);
				+GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER, oPC);
				+GetLevelByClass(CLASS_TYPE_TEMPEST, oPC);
				+GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC);
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC);
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC);
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC);
				+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC);
				+GetLevelByClass(CLASS_TYPE_CRUSADER, oPC);
				+GetLevelByClass(CLASS_TYPE_WARBLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_KNIGHT, oPC);
				+GetLevelByClass(CLASS_TYPE_WARFORGED_JUGGERNAUT, oPC);
				+GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC);
				+GetLevelByClass(CLASS_TYPE_PYROKINETICIST, oPC);

 if (GetHasFeat(FEAT_IMPROVED_UNARMED_STRIKE,oPC))
  nFeat=1200;

 int nXP=(800+(nMonk*275)+(nCombat*10)+nFeat)/nLevel;

 FadeToBlack(oPC);
 SendMessageToPC(oPC,"You have spent some time training.");
 GiveXPToCreature(oPC,nXP);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
 DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
