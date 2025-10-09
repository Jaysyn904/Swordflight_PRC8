#include "prc_inc_racial"
#include "prc_class_const"

void main()
{
 object oPC=GetEnteringObject();
 location lPC=GetLocation(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 string sTrack=GetLocalString(OBJECT_SELF,"MYTRACKS");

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
 int nLevel=GetHitDice(oPC);
 //float fAdjustA=IntToFloat(nLevel)/7.5;
 //int nAdjustA=FloatToInt(fAdjustA)+1;
 int nDiff=GetLocalInt(OBJECT_SELF,"BASEDC");
 int nDC=(nLevel+nDiff); //+nAdjustA
 int nBonus=nSpot+nClassBonus;

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  return;

 if (MyPRCGetRacialType(oPC)==RACIAL_TYPE_DWARF && GetIsAreaAboveGround(GetArea(OBJECT_SELF))==AREA_UNDERGROUND)
  {
   nDC=nDC-2;
  }

 if ((d20()+nBonus) >= nDC)
  {
   CreateObject(OBJECT_TYPE_PLACEABLE,sTrack,lPC);
   //CreateObject(OBJECT_TYPE_WAYPOINT,"wp_mapnote002",lPC);
   CreateObject(OBJECT_TYPE_PLACEABLE,"sparkmark001",lPC);
   FloatingTextStringOnCreature("You spot some tracks on the ground.",oPC);
   PlayVoiceChat(VOICE_CHAT_LOOKHERE,oPC);
   GiveXPToCreature(oPC,30+(nDiff*2));
   SetLocalInt(OBJECT_SELF,"ONCEDONE",1);
  }

 else
  {
   SetLocalInt(OBJECT_SELF,"ONCEDONE",nDone+1);
  }

}
