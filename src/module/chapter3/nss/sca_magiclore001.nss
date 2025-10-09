#include "prc_class_const"

void main()
{
 object oPC = GetPCSpeaker();
 int nSpcft = GetSkillRank(SKILL_SPELLCRAFT, oPC);
 int nUmd = GetSkillRank(SKILL_USE_MAGIC_DEVICE, oPC);
 
	int nWiz = GetLevelByClass(CLASS_TYPE_WIZARD, oPC);
 
	int nSorc = GetLevelByClass(CLASS_TYPE_BARD, oPC)
				+GetLevelByClass(CLASS_TYPE_SORCERER, oPC)	 
				+GetLevelByClass(CLASS_TYPE_BEGUILER, oPC)
				+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER, oPC)
				+GetLevelByClass(CLASS_TYPE_DUSKBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_HEXBLADE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARMAGE, oPC)
				+GetLevelByClass(CLASS_TYPE_WARLOCK, oPC)
				+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWCASTER, oPC);
 
	int nDrd = GetLevelByClass(CLASS_TYPE_DRUID, oPC)
				+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
				+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC);
			
 int nRng = GetLevelByClass(CLASS_TYPE_RANGER,oPC);
 
 int nClass=nWiz+nSorc+nDrd;
 int nXP=GetJournalQuestExperience("j_lichlore");

 if (nSpcft < 1)
  nSpcft=1;

 if (nUmd < 1)
  nUmd=1;

 int nReward=(nSpcft*4)+(nUmd*2)+nXP;

 SendMessageToPC(oPC,"You have learned some important magical lore.");
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(GetModule(),"FAMILIARBOOST",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 if (nClass >= 1)
  AddJournalQuestEntry("j_lichlore",1,oPC);

 else if (nRng >= 6)
  AddJournalQuestEntry("j_lichlore",1,oPC);
}
