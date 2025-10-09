#include "prc_class_const"

void main()
{
 object oPC=GetEnteringObject();
 object oArea=OBJECT_SELF;
 int nDone=GetLocalInt(oArea,"ENTERDONE");


 if (!GetIsPC(oPC))
  return;

 int nLevel=GetHitDice(oPC);
 int nReward=2000/nLevel;
 int nClass=GetLevelByClass(CLASS_TYPE_CLERIC, oPC)
			+GetLevelByClass(CLASS_TYPE_DRUID, oPC)
			+GetLevelByClass(CLASS_TYPE_PALADIN, oPC)
            +GetLevelByClass(CLASS_TYPE_RANGER, oPC)
            +GetLevelByClass(CLASS_TYPE_SHAMAN, oPC)
			+GetLevelByClass(CLASS_TYPE_FAVOURED_SOUL, oPC)
			+GetLevelByClass(CLASS_TYPE_HEALER, oPC);

 if (GetWeather(oArea)==WEATHER_RAIN && GetSkyBox(oArea)==SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_STORM,oArea);
  }

 else if (GetSkyBox(oArea) != SKYBOX_GRASS_CLEAR)
  {
   SetSkyBox(SKYBOX_GRASS_CLEAR,oArea);
  }

 if (nDone==FALSE)
  {
   GiveXPToCreature(oPC,nReward);
   SendMessageToPC(oPC,"You have traveled to a new area, making progress on your quest.");

   if (GetHasFeat(FEAT_WEAPON_FOCUS_SPEAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SPEAR,oPC))
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe102"),"holyvengspear001"),TRUE);

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_KAMA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KAMA,oPC)
       || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK))
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe103"),"holyvengkama001"),TRUE);

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe104"),"holyvengmace001"),TRUE);

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_KUKRI,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KUKRI,oPC)
       || GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC))
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe103"),"holyvengkukri001"),TRUE);

   else
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe104"),"holyvengmace001"),TRUE);

   if (nClass > 0)
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe102"),"holysymbol001"),TRUE);

   else
    SetDroppableFlag(GetItemPossessedBy(GetObjectByTag("palfoe102"),"toughamulet004"),TRUE);

   SetLocalInt(oArea,"ENTERDONE",TRUE);
  }
}
