#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItemA;
 object oItemB;
 object oItemC;
 object oItemD;
 int nRndA=22+Random(25);
 int nRndB=35+Random(16);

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
    nRndA=(nRndA*2)+7;
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
  {
   oItemA=CreateItemOnObject("nw_wammbu005",OBJECT_SELF,nRndA); //Fire Bullet
   SetIdentified(oItemA,FALSE);
   oItemB=CreateItemOnObject("nw_wammbu006",OBJECT_SELF,nRndA); //Ice Bullet
   SetIdentified(oItemB,FALSE);
   oItemC=CreateItemOnObject("nw_wammbu007",OBJECT_SELF,nRndA); //Lightning Bullet
   SetIdentified(oItemC,FALSE);
   oItemD=CreateItemOnObject("nw_wammbu003",OBJECT_SELF,nRndA); //Farel's Gold
   SetIdentified(oItemD,FALSE);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
           || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
           ||GetHasFeat(FEAT_RAPID_RELOAD,oPC))
  {
   oItemA=CreateItemOnObject("nw_wammbo005",OBJECT_SELF,nRndA); //Fire Bolt
   SetIdentified(oItemA,FALSE);
   oItemB=CreateItemOnObject("nw_wammbo001",OBJECT_SELF,nRndA); //Ice Bolt
   SetIdentified(oItemB,FALSE);
   oItemC=CreateItemOnObject("nw_wammbo002",OBJECT_SELF,nRndA); //Lightning Bolt
   SetIdentified(oItemC,FALSE);
   oItemD=CreateItemOnObject("acidbolt001",OBJECT_SELF,nRndA); //Acid Bolt
   SetIdentified(oItemD,FALSE);
  }

 else
  {
   oItemA=CreateItemOnObject("nw_wammar003",OBJECT_SELF,nRndA); //Acid Arrow
   SetIdentified(oItemA,FALSE);
   oItemB=CreateItemOnObject("nw_wammar002",OBJECT_SELF,nRndA); //Fire Arrow
   SetIdentified(oItemB,FALSE);
   oItemC=CreateItemOnObject("nw_wammar005",OBJECT_SELF,nRndA); //Ice Arrow
   SetIdentified(oItemC,FALSE);
   oItemD=CreateItemOnObject("nw_wammar006",OBJECT_SELF,nRndA); //Lightning Arrow
   SetIdentified(oItemD,FALSE);
  }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
  {
   CreateItemOnObject("tboldshrkn004",OBJECT_SELF,nRndB);
  }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
  {
   CreateItemOnObject("tboltaxe004",OBJECT_SELF,nRndB);
  }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
  {
   CreateItemOnObject("tbolddart004",OBJECT_SELF,nRndB);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
