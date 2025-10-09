#include "NW_O2_CONINCLUDE"
/*Creates some ammunition in a container. Some randomness as to quantity and type but guided by relevant feats of PC.
For Reference:
NW_WAMMAR004: Piercing Arrow
NW_WAMMBO004: Bolt of Piercing
NW_WAMMBU004: Bullet of Smiting
NW_WAMMBU002: Bullet of Screaming
vmprarrow001 & vmprbolt001: Arrow & Bolt of the Vampire
aciddart002: Acid Dart +3
firethrowaxe002: Fire Axe +3
flamestar003: Flaming Star +3
*/
void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 object oItem;
 int nRndA=Random(2)+1;
 int nRndB=33+Random(67); //23+Random(77)
 int nRndC=Random(6)+1;
 int nRndD;
 int nRndE=6+Random(18);
 int nRndF=35+Random(16); //18+Random(36)

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_POINT_BLANK_SHOT,oPC) || GetHasFeat(FEAT_ZEN_ARCHERY,oPC))
   nRndD=Random(33)+44; //Random(33)+22

 else
  nRndD=Random(11)+11;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC)
     || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONGBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC))
  {
   if (nRndA==1)
    {
     oItem=CreateItemOnObject("vmprarrow001",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammar004",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

  else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC)
           || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_CROSSBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_HEAVY_CROSSBOW,oPC)
           ||GetHasFeat(FEAT_RAPID_RELOAD,oPC))
   {
    if (nRndA==1)
    {
     oItem=CreateItemOnObject("vmprbolt001",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammbo004",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SLING,oPC))
  {
   if (nRndA==1)
    {
     oItem=CreateItemOnObject("nw_wammbu002",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }

   else
    {
     oItem=CreateItemOnObject("nw_wammbu004",OBJECT_SELF,nRndB);
     SetIdentified(oItem,FALSE);
    }
   }

  else
   {
    switch(nRndC)
     {
      case 1:
      oItem=CreateItemOnObject("vmprarrow001",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 2:
      oItem=CreateItemOnObject("nw_wammar004",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 3:
      CreateItemOnObject("vmprbolt001",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 4:
      oItem=CreateItemOnObject("nw_wammbu002",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 5:
      oItem=CreateItemOnObject("nw_wammbu004",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;

      case 6:
      CreateItemOnObject("nw_wammbo004",OBJECT_SELF,nRndD);
      SetIdentified(oItem,FALSE);
      break;
     }
   }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHURIKEN,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHURIKEN,oPC))
  {
   CreateItemOnObject("flamestar003",OBJECT_SELF,nRndF);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_THROWING_AXE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_THROWING_AXE,oPC))
  {
   CreateItemOnObject("firethrowaxe002",OBJECT_SELF,nRndF);
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_DART,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_DART,oPC))
  {
   CreateItemOnObject("aciddart002",OBJECT_SELF,nRndF);
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  {
   CreateItemOnObject("flamestar003",OBJECT_SELF,nRndE);
  }

 else if (!GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
  {
   CreateItemOnObject("aciddart002",OBJECT_SELF,nRndE);
  }

 else if (nRndA==1)
  {
   CreateItemOnObject("firethrowaxe002",OBJECT_SELF,nRndE);
  }

 else
  {
   CreateItemOnObject("aciddart002",OBJECT_SELF,nRndE);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
