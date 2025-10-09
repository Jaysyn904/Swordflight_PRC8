#include "prc_class_const"

void main()
{
 object oPC=GetPCSpeaker();
	int nThief = GetLevelByClass(CLASS_TYPE_ROGUE, oPC)
				+GetLevelByClass(CLASS_TYPE_ASSASSIN, oPC)
				+GetLevelByClass(CLASS_TYPE_NINJA, oPC)
				+GetLevelByClass(CLASS_TYPE_PSYCHIC_ROGUE, oPC)
				+GetLevelByClass(CLASS_TYPE_SHADOWLORD, oPC)				
				+GetLevelByClass(CLASS_TYPE_SHADOW_THIEF_AMN, oPC);

	int nStealth = GetLevelByClass(CLASS_TYPE_BARD, oPC)
					+GetLevelByClass(CLASS_TYPE_RANGER, oPC)
					+GetLevelByClass(CLASS_TYPE_MONK, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWDANCER, oPC)
					+GetLevelByClass(CLASS_TYPE_ARCTRICK, oPC)
					+GetLevelByClass(CLASS_TYPE_NINJA_SPY, oPC)
					+GetLevelByClass(CLASS_TYPE_NIGHTSHADE, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBLADE, oPC)
					+GetLevelByClass(CLASS_TYPE_BFZ, oPC)
					+GetLevelByClass(CLASS_TYPE_GHOST_FACED_KILLER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOW_SUN_NINJA, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWMIND, oPC)
					+GetLevelByClass(CLASS_TYPE_SLAYER_OF_DOMIEL, oPC)
					+GetLevelByClass(CLASS_TYPE_HANDOTWM, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_INQUISITOR, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWBANE_STALKER, oPC)
					+GetLevelByClass(CLASS_TYPE_UNSEEN_SEER, oPC)
					+GetLevelByClass(CLASS_TYPE_SHADOWSMITH, oPC)
					+GetLevelByClass(CLASS_TYPE_SCOUT, oPC)
					+GetLevelByClass(CLASS_TYPE_FACTOTUM, oPC)
					+GetLevelByClass(CLASS_TYPE_HARPER, oPC); 

 int nReward=nThief*1000;
 int nBonus=nStealth*10;

 if (nBonus > 0)
  nReward=nReward+nBonus;

 if (nReward < 1)
  nReward=25;

 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetTime(GetTimeHour()+1,GetTimeMinute(),GetTimeSecond(),GetTimeMillisecond());
}
