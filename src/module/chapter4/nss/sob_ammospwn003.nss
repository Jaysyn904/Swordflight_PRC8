#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem;
 int nRndA=20+Random(25);
 int nRndB=21+Random(25);
 int nRndC=22+Random(25);
 int nRndD=12+Random(11);
 int nRndE=13+Random(11);
 int nRndF=14+Random(11);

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
    nRndA=(nRndA*2)+9;
    nRndB=(nRndB*2)+8;
    nRndC=(nRndC*2)+7;
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
   {
    nRndD=(nRndD*2)+3;
    nRndE=(nRndD*2)+2;
    nRndF=(nRndD*2)+1;
   }

 CreateItemOnObject("bulletholy001",OBJECT_SELF,nRndA);
 CreateItemOnObject("boltholy001",OBJECT_SELF,nRndB);
 CreateItemOnObject("arrowholy001",OBJECT_SELF,nRndC);
 CreateItemOnObject("tboltaxe004",OBJECT_SELF,nRndD);
 CreateItemOnObject("tbolddart004",OBJECT_SELF,nRndE);
 CreateItemOnObject("tboldshrkn004",OBJECT_SELF,nRndF);
 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
