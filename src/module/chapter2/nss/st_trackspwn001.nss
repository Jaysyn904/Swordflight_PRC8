#include "prc_class_const"

void main()
{
	object oPC = GetEnteringObject();
	int nLevel = GetHitDice(oPC);
	
	location lPC = GetLocation(oPC);
	
	float fAdjustA=IntToFloat(nLevel)/4.5;
		
	int nDone = GetLocalInt(OBJECT_SELF,"ONCEDONE");
	int nSpot = GetSkillRank(SKILL_SPOT,oPC);
	
	int nAdjustA = FloatToInt(fAdjustA)+1;
	int nDC=(nLevel+nAdjustA+13);

	
	int nClassBonus = GetLevelByClass(CLASS_TYPE_RANGER, oPC)
						+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
						+GetLevelByClass(CLASS_TYPE_BARBARIAN, oPC)
						+GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
						+GetLevelByClass(CLASS_TYPE_TOTEMIST, oPC)
						+GetLevelByClass(CLASS_TYPE_TOTEM_RAGER, oPC)
						+GetLevelByClass(CLASS_TYPE_HATHRAN, oPC)
						+GetLevelByClass(CLASS_TYPE_PNP_SHIFTER, oPC)
						+GetLevelByClass(CLASS_TYPE_SHIFTER, oPC)
						+GetLevelByClass(CLASS_TYPE_BLACK_BLOOD_CULTIST, oPC)
						+GetLevelByClass(CLASS_TYPE_JUSTICEWW, oPC)
						+GetLevelByClass(CLASS_TYPE_WEREWOLF, oPC)
						+GetLevelByClass(CLASS_TYPE_BLOODCLAW_MASTER, oPC)
						+GetLevelByClass(CLASS_TYPE_NENTYAR_HUNTER, oPC);
  
  	int nBonus = nSpot + nClassBonus;
	string sTrack = GetLocalString(OBJECT_SELF,"MYTRACKS");  


	if (!GetIsPC(oPC))
		return;

	if (nDone==TRUE)
		return;

	if ((d20()+nBonus) >= nDC)
	{
		CreateObject(OBJECT_TYPE_PLACEABLE,sTrack,lPC);
		FloatingTextStringOnCreature("You spot some tracks on the ground.",oPC);
		PlayVoiceChat(VOICE_CHAT_LOOKHERE,oPC);
		GiveXPToCreature(oPC,30);
		SetLocalInt(OBJECT_SELF,"ONCEDONE",1);
	}

	else
	{
		SetLocalInt(OBJECT_SELF,"ONCEDONE",nDone+1);
	}
}