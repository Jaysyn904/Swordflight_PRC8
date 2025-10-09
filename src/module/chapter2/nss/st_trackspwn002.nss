#include "prc_class_const"

void main()
{
	object oPC=GetEnteringObject();
	object oMod=GetModule();
	
	int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
	int nJournal=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_seltemple");
	
	location lTrackA=GetLocation(GetObjectByTag("wp_seltquest005"));
	location lTrackB=GetLocation(GetObjectByTag("wp_seltquest006"));
	
	int nDir=GetLocalInt(oMod,"SELTDIR");
	int nSpot=GetSkillRank(SKILL_SPOT,oPC);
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

	 int nLevel = GetHitDice(oPC);
	float fAdjustA = IntToFloat(nLevel)/4.5;						
	int nAdjustA = FloatToInt(fAdjustA)+1;
	int nDC = (nLevel+nAdjustA+13);
	int nBonus = nSpot+nClassBonus;	

	if (!GetIsPC(oPC))
		return;

	if (nDone==TRUE)
		return;

	if (nJournal < 2)
		return;

	if ((d20()+nBonus) >= nDC)
	{
		if (nDir==1)
			CreateObject(OBJECT_TYPE_PLACEABLE,"chasetracks001",lTrackA);

		else
			CreateObject(OBJECT_TYPE_PLACEABLE,"chasetracks001",lTrackB);

			FloatingTextStringOnCreature("You spot some tracks on the ground.",oPC);
			PlayVoiceChat(VOICE_CHAT_LOOKHERE,oPC);
			GiveXPToCreature(oPC,30);
			SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}

	else
	{
		SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
	}
}