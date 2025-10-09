//Script gives experience upon reading of book.
//Lower level players get more XP.

#include "x2_inc_switches"
#include "prc_class_const"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
 {
  oPC   = GetItemActivator();
  oItem = GetItemActivated();
  int nLevel=GetHitDice(oPC);
  
  int nMonk = GetLevelByClass(CLASS_TYPE_MONK, oPC)
					+GetLevelByClass(CLASS_TYPE_SWORDSAGE, oPC)
					+GetLevelByClass(CLASS_TYPE_INITIATE_DRACONIC, oPC)
					+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
					+GetLevelByClass(CLASS_TYPE_SACREDFIST, oPC)
					+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
					+GetLevelByClass(CLASS_TYPE_HENSHIN_MYSTIC, oPC)
					+GetLevelByClass(CLASS_TYPE_DRUNKEN_MASTER, oPC)
					+GetLevelByClass(CLASS_TYPE_FIST_OF_ZUOKEN, oPC)
					+GetLevelByClass(CLASS_TYPE_ENLIGHTENEDFIST, oPC)
					+GetLevelByClass(CLASS_TYPE_FIST_DAL_QUOR, oPC)
					+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)+1;
  int nFeat=100;
  
  int nCombat=GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
				+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
				+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC)  
				+GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC)
				+GetLevelByClass(CLASS_TYPE_SERENE_GUARDIAN, oPC)
				+GetLevelByClass(CLASS_TYPE_SAMURAI, oPC)
				+GetLevelByClass(CLASS_TYPE_MARSHAL, oPC)
				+GetLevelByClass(CLASS_TYPE_SWASHBUCKLER, oPC)
				+GetLevelByClass(CLASS_TYPE_FORSAKER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUELIST, oPC)
				+GetLevelByClass(CLASS_TYPE_RED_AVENGER, oPC)
				+GetLevelByClass(CLASS_TYPE_COC, oPC)
				+GetLevelByClass(CLASS_TYPE_JUDICATOR, oPC)
				+GetLevelByClass(CLASS_TYPE_SPINEMELD_WARRIOR, oPC)
				+GetLevelByClass(CLASS_TYPE_LEGENDARY_DREADNOUGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_IAIJUTSU_MASTER, oPC)
				+GetLevelByClass(CLASS_TYPE_CW_SAMURAI, oPC)
				+GetLevelByClass(CLASS_TYPE_RAVAGER, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_SOULKNIFE, oPC)
				+GetLevelByClass(CLASS_TYPE_THAYAN_KNIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_INCANDESCENT_CHAMPION, oPC)
				+GetLevelByClass(CLASS_TYPE_SHOU, oPC)
				+GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_TEMPEST, oPC)
				+GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC)
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC)
				+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC)
				+GetLevelByClass(CLASS_TYPE_CRUSADER, oPC)
				+GetLevelByClass(CLASS_TYPE_WARBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC)+1;

  if (GetHasFeat(FEAT_IMPROVED_UNARMED_STRIKE,oPC))
   nFeat=4000;

  int nXP=1200+(nMonk*800)+(nCombat*400)+nFeat;
  int nReward=nXP/nLevel;

  GiveXPToCreature(oPC,nReward);

  if (nMonk > 1)
   FloatingTextStringOnCreature("The book contains much information that will prove useful to you as a Monk.",oPC);

  else if (GetHasFeat(FEAT_IMPROVED_UNARMED_STRIKE,oPC))
   FloatingTextStringOnCreature("The book contains much information that will prove useful to you as a specialist in Unarmed combat.",oPC);

  else if (nCombat > 1)
   FloatingTextStringOnCreature("While of questionable relevance to you, this book does contain some information that might be adapted to be of use to conventional warriors such as you.",oPC);

  else
   FloatingTextStringOnCreature("While occasionally interesting, most of the information in this book is not relevant to someone who is not a specialist in unarmed combat, or even a conventional warrior.",oPC);
 }
}
