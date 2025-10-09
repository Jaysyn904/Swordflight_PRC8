#include "prc_class_const"

void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR, PLAYER_CHAR_IS_PC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 float fSearch=IntToFloat(GetReflexSavingThrow(OBJECT_SELF));
 int nDC=GetWillSavingThrow(OBJECT_SELF);
 float fDist=GetDistanceBetween(OBJECT_SELF,oPC);
 int nClass=GetLevelByClass(CLASS_TYPE_BARD,oPC)
			 +GetLevelByClass(CLASS_TYPE_SORCERER,oPC)
			 +GetLevelByClass(CLASS_TYPE_WIZARD,oPC) 
			+GetLevelByClass(CLASS_TYPE_BEGUILER,oPC)
			+GetLevelByClass(CLASS_TYPE_DREAD_NECROMANCER,oPC)
			+GetLevelByClass(CLASS_TYPE_DUSKBLADE,oPC)
			+GetLevelByClass(CLASS_TYPE_HEXBLADE,oPC)
			+GetLevelByClass(CLASS_TYPE_WARMAGE,oPC)
			+GetLevelByClass(CLASS_TYPE_SHADOWCASTER,oPC)
			+GetLevelByClass(CLASS_TYPE_WARLOCK,oPC)
			+GetLevelByClass(CLASS_TYPE_DRAGONFIRE_ADEPT,oPC);

 int nSkill=GetSkillRank(SKILL_SPELLCRAFT,oPC);
 int nCheck=nSkill+d20();
 string sNote=GetLocalString(OBJECT_SELF,"MYNOTE");
 string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 location lSelf=GetLocation(OBJECT_SELF);
 effect eVis=EffectVisualEffect(VFX_DUR_GLOW_LIGHT_GREEN);
 object oDoor;

 if (nDone==TRUE)
  return;

 if (nClass < 1)
  return;

 if (fDist > fSearch)
  return;

 if (nCheck >= nDC)
  {
   oDoor=CreateObject(OBJECT_TYPE_PLACEABLE,"dr_slimelab001",lSelf,TRUE);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eVis,oDoor,15.0);
   PlayVoiceChat(VOICE_CHAT_LOOKHERE,oPC);
   SetMapPinEnabled(GetObjectByTag(sNote),1);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   FloatingTextStringOnCreature("[Spellcraft: Success] Your knowledge of the arcane reveals to you a secret door hidden by illusionary magic.",oPC);
   GiveXPToCreature(oPC,nDC*3);
  }
}
