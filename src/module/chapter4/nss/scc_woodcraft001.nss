#include "prc_class_const"

int StartingConditional()
{
	object oPC = GetPCSpeaker();
 
	float fWis = IntToFloat(GetAbilityModifier(ABILITY_WISDOM,oPC));
 
	float fDrd = IntToFloat(GetLevelByClass(CLASS_TYPE_DRUID,oPC)
							+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC));
 
	float fRng = IntToFloat(GetLevelByClass(CLASS_TYPE_RANGER,oPC)
							+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC)
							+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)				
							+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
							+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC));
 
	float fBbn = IntToFloat(GetLevelByClass(CLASS_TYPE_BARBARIAN,oPC)
							+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
							+GetLevelByClass(CLASS_TYPE_STORMLORD, oPC)
							+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
							+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
							+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)				
							+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
							+GetLevelByClass(CLASS_TYPE_DEEPSTONE_SENTINEL, oPC)
							+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)); 
 
 float fNat=(fDrd*3.5)+(fRng*2.5)+(fBbn*1.5);
 float fRnd=IntToFloat((Random(100)+1));
 float fCheck=fRnd+fNat+fWis;

 if (GetHasFeat(FEAT_PLANT_DOMAIN_POWER,oPC))
  fCheck=fCheck+25.0;

 if (fCheck > 80.00)
  return TRUE;

 return FALSE;
}