#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
 
	int nArcA = GetLevelByClass(CLASS_TYPE_WIZARD,oPC)
				+GetLevelByClass(CLASS_TYPE_PALEMASTER,oPC);
 
	int nArcB = GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
					
	int nDivA = GetLevelByClass(CLASS_TYPE_CLERIC,oPC)
				+GetLevelByClass(CLASS_TYPE_DRUID,oPC)	
				+GetLevelByClass(CLASS_TYPE_ARCHIVIST, oPC)
				+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
				+GetLevelByClass(CLASS_TYPE_HEALER, oPC);
 
	int nDivB = GetLevelByClass(CLASS_TYPE_RANGER,oPC)
				+GetLevelByClass(CLASS_TYPE_PALADIN,oPC)					
				+GetLevelByClass(CLASS_TYPE_SOLDIER_OF_LIGHT, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_CHALICE, oPC)
				+GetLevelByClass(CLASS_TYPE_SOHEI, oPC)
				+GetLevelByClass(CLASS_TYPE_KNIGHT_MIDDLECIRCLE, oPC);
 
 int nUmd=GetSkillRank(SKILL_USE_MAGIC_DEVICE,oPC,TRUE);
 int nSpcft=GetSkillRank(SKILL_SPELLCRAFT,oPC,TRUE);
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nPenalty=nTry * 25;
 int nJXP=GetJournalQuestExperience("j_smnlore");
 int nXP=nJXP-nPenalty;

 if (nXP < 1)
  {
   nXP=1;
  }

 int nReward=(nArcA*4)+(nArcB*3)+(nDivA*2)+(nDivB)+nUmd+nSpcft+d10()+nXP;

 SetLocalInt(GetModule(),"SUMMONBOOST",1);
 SendMessageToPC(oPC,"You have learned much lore about Conjuration magic and improved your ability to conduct summonings.");
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
