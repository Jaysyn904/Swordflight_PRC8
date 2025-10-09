#include "NW_O2_CONINCLUDE"
/*For Reference:
NW_WAMMAR005: Ice Arrow
NW_WAMMAR006: Lightning Arrow
NW_WAMMBO005: Fire Bolt
NW_WAMMBO002: Lightning Bolt
NW_WAMMBU007: Lightning Bullet
NW_WAMMBU005: Fire Bullet*/
void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem;
 int nRndA=Random(2)+1;
 int nRndB=23+Random(77);
 int nRndC=Random(6)+1;
 int nRndD;

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC))
   nRndD=12+Random(33);

 else
  nRndD=Random(11)+1;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC))
  {
   if (nRndA==1)
    {
     oItem=CreateItemOnObject("nw_wammar005",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammar006",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

  else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
           || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
           ||GetHasFeat(FEAT_RAPID_RELOAD,oPC))
   {
    if (nRndA==1)
    {
     oItem=CreateItemOnObject("nw_wammbo002",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammbo005",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
  {
   if (nRndA==1)
    {
     oItem=CreateItemOnObject("nw_wammbu007",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammbu005",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

  else
   {
    switch(nRndC)
     {
      case 1:
      oItem=CreateItemOnObject("nw_wammar005",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 2:
      oItem=CreateItemOnObject("nw_wammar006",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 3:
      CreateItemOnObject("nw_wammbo005",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 4:
      oItem=CreateItemOnObject("nw_wammbu007",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 5:
      oItem=CreateItemOnObject("nw_wammbu005",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 6:
      CreateItemOnObject("nw_wammbo002",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;
     }
   }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
