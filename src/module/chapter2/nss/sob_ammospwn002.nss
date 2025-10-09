#include "NW_O2_CONINCLUDE"
/*For Reference:
aciddart001: Acid Dart +2
firethrowaxe001: Fire Axe +2
flamestar002: Flaming Star +2
*/

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRndA=6+Random(18);
 int nRndB=18+Random(33);

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
  {
   CreateItemOnObject("flamestar002",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
  {
   CreateItemOnObject("firethrowaxe001",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
  {
   CreateItemOnObject("aciddart001",OBJECT_SELF,nRndB);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  {
   CreateItemOnObject("flamestar002",OBJECT_SELF,nRndA);
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
  {
   CreateItemOnObject("aciddart001",OBJECT_SELF,nRndA);
  }

 else if (d2() > 1)
  {
   CreateItemOnObject("firethrowaxe001",OBJECT_SELF,nRndA);
  }

 else
  {
   CreateItemOnObject("aciddart001",OBJECT_SELF,nRndA);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
