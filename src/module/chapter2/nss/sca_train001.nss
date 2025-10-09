#include "x2_inc_cutscenep"
#include "prc_class_const"

int CUTN=1; //2

void main()
{
	object oPC=GetPCSpeaker();
	
	int nLevel=GetHitDice(oPC);
	int nCombatA;
	int nCombatB;
 
	nCombatA = 	GetLevelByClass(CLASS_TYPE_FIGHTER,oPC)
				+GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)
				+GetLevelByClass(CLASS_TYPE_BLACKGUARD,oPC)
				+GetLevelByClass(CLASS_TYPE_DIVINE_CHAMPION,oPC)
				+GetLevelByClass(CLASS_TYPE_DWARVEN_DEFENDER,oPC)
				+GetLevelByClass(CLASS_TYPE_WEAPON_MASTER,oPC)
				+GetLevelByClass(CLASS_TYPE_PURPLE_DRAGON_KNIGHT,oPC);  
				+GetLevelByClass(CLASS_TYPE_KNIGHT_SACRED_SEAL, oPC);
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
				+GetLevelByClass(CLASS_TYPE_SHOU, oPC);
				+GetLevelByClass(CLASS_TYPE_SHINING_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_TEMPEST, oPC);
				+GetLevelByClass(CLASS_TYPE_ORC_WARLORD, oPC);
				+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC);
				+GetLevelByClass(CLASS_TYPE_MASTER_OF_NINE, oPC);
				+GetLevelByClass(CLASS_TYPE_ETERNAL_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_INCARNUM_BLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_WARCHIEF, oPC);
				+GetLevelByClass(CLASS_TYPE_CRUSADER, oPC);
				+GetLevelByClass(CLASS_TYPE_WARBLADE, oPC);
				+GetLevelByClass(CLASS_TYPE_KNIGHT, oPC);
				+GetLevelByClass(CLASS_TYPE_BATTLESMITH, oPC)+1;			
 
	nCombatB = 	GetLevelByClass(CLASS_TYPE_MONK,oPC)
				+GetLevelByClass(CLASS_TYPE_SWORDSAGE,oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI,oPC)				
				+GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC);					
				+GetLevelByClass(CLASS_TYPE_REAPING_MAULER, oPC);
				+GetLevelByClass(CLASS_TYPE_LASHER, oPC);
				+GetLevelByClass(CLASS_TYPE_ORDER_BOW_INITIATE, oPC);
				+GetLevelByClass(CLASS_TYPE_HALFLING_WARSLINGER, oPC);
				+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC);
				+GetLevelByClass(CLASS_TYPE_WARFORGED_JUGGERNAUT, oPC);
				+GetLevelByClass(CLASS_TYPE_PYROKINETICIST, oPC);
				+GetLevelByClass(CLASS_TYPE_PSYWAR, oPC)+1;
				
	int nXP=(4000+(nCombatA*80)+(nCombatB*40))/nLevel; //4800,100 & 50
 
	object oDummy=GetObjectByTag("combatdummy001");
	object oKor=GetObjectByTag("toradak001");
	object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 AssignCommand(oPC,ClearAllActions());
 AssignCommand(oKor,ClearAllActions());
 CutSetActiveCutscene(CUTN,CUT_DELAY_TYPE_CUMULATIVE);
 CutSetActiveCutsceneForObject(oPC,CUTN,TRUE);
 CutSetActiveCutsceneForObject(oKor,CUTN);
 CutSetActiveCutsceneForObject(oDummy,CUTN);
 CutSetCutsceneMode(0.0,oPC,TRUE,FALSE);
 CutStoreCameraFacing(0.0,oPC);
 CutBlackScreen(0.0,oPC);
 CutSetCamera(0.0,oPC,CAMERA_MODE_TOP_DOWN,0.0,5.0,75.0,CAMERA_TRANSITION_TYPE_MEDIUM);

 if (GetIsObjectValid(oWeapon) && GetWeaponRanged(oWeapon))
  {
   CutActionUnequipItem(0.0,oPC,oWeapon);
  }

 //Cutscene
 CutSetFacingPoint(0.0,oKor,"combatdummy001");
 CutFadeFromBlack(0.5,oPC,FADE_SPEED_MEDIUM);
 CutActionAttack(2.5,oPC,oDummy);
 CutSpeakString(2.0,oKor,"Your technique is terrible!");
 CutActionAttack(2.0,oPC,oDummy);
 CutSpeakString(2.0,oKor,"Don't neglect your defense when you strike!");
 CutActionAttack(2.0,oPC,oDummy);
 CutSpeakString(2.0,oKor,"Harder!");
 CutActionAttack(2.0,oPC,oDummy);
 CutClearAllActions(3.0,oPC,TRUE);
 CutDisableCutscene(CUTN,0.0,0.0,RESTORE_TYPE_NONE);

 DelayCommand(18.5,SendMessageToPC(oPC,"You have spent some time training under Toradak's guidance."));
 DelayCommand(18.5,GiveXPToCreature(oPC,nXP));
}
