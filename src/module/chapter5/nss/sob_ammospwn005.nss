//Supplies "Burning" ammo
#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=30+Random(16);
 int nRndB=10+Random(11);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC)
     || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
     || GetHasFeat(FEAT_RAPID_RELOAD,oPC)|| GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
   {
    nRndA=(nRndA*2)+8;
   }

  if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC) ||
      GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC) ||
      GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
    {
     nRndB=(nRndB*2)+8;
    }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
  {
   CreateItemOnObject("burnbullet001",OBJECT_SELF,nRndA); //Burning Bullet
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
           || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
           ||GetHasFeat(FEAT_RAPID_RELOAD,oPC))
  {
   CreateItemOnObject("burnbolt001",OBJECT_SELF,nRndA); //Burning Bolt
  }

 else
  {
   CreateItemOnObject("burnarrow001",OBJECT_SELF,nRndA); //Burning Arrow
  }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
  {
   CreateItemOnObject("flamestar005",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
  {
   CreateItemOnObject("firethrowaxe005",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
  {
   CreateItemOnObject("aciddart005",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  {
   CreateItemOnObject("flamestar005",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
  {
   CreateItemOnObject("firethrowaxe005",OBJECT_SELF,nRndB);
  }

 else
  {
   CreateItemOnObject("aciddart005",OBJECT_SELF,nRndB);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
