//Creates magical missle weapon, tailored to fit PC's feats.
//Place in OnDeath and OnOpen slots.
//For Reference:
//Shortbow +1: NW_WBWMSH002
//Sling +1: NW_WBWMSL001
//Light Crossbow +1: NW_WBWMXL002
//Heavy Crossbow +1: NW_WBWMXH002
//Longbow +1: NW_WBWMLN002
//Arrow +1: NW_WAMMAR009
//Bolt +1: NW_WAMMBO008
//Bullet +1: NW_WAMMBU008

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nRnd=Random(20)+10;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==FALSE)
  {
   if (GetHasFeat(FEAT_WEAPON_FOCUS_LONGBOW,oPC))
    {
     CreateItemOnObject("nw_wammar009",OBJECT_SELF,nRnd);  //Arrow +1
     oItem=CreateItemOnObject("nw_wbwmln002",OBJECT_SELF); //Longbow +1
     SetIdentified(oItem,FALSE);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_HEAVY_CROSSBOW,oPC))
    {
     CreateItemOnObject("nw_wammbo008",OBJECT_SELF,nRnd);  //Bolt +1
     oItem=CreateItemOnObject("nw_wbwmxh002",OBJECT_SELF); //Heavy Crossbow +1
     SetIdentified(oItem,FALSE);
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_CROSSBOW,oPC))
    {
     CreateItemOnObject("nw_wammbo008",OBJECT_SELF,nRnd);  //Bolt +1
     CreateItemOnObject("counterbow001",OBJECT_SELF);      //Countering Crossbow +1
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC))
    {
     CreateItemOnObject("nw_wammar009",OBJECT_SELF,nRnd);  //Arrow +1
     CreateItemOnObject("desertbow001",OBJECT_SELF);       //Desert Bow +1
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_SLING,oPC))
    {
     CreateItemOnObject("nw_wammbu008",OBJECT_SELF,nRnd);  //Bullet +1
     CreateItemOnObject("safesling001",OBJECT_SELF);       //Safe Distance +1
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC)
       || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
       || GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
    {
     CreateItemOnObject("nw_wammar009",OBJECT_SELF,nRnd);  //Arrow +1
     oItem=CreateItemOnObject("nw_wbwmsh002",OBJECT_SELF); //Shortbow +1
     SetIdentified(oItem,FALSE);
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_WIZARD,oPC))
    {
     CreateItemOnObject("nw_wammbo008",OBJECT_SELF,nRnd);   //Bolt +1
     oItem=CreateItemOnObject("nw_wbwmxl002",OBJECT_SELF);  //Light Crossbow +1
     SetIdentified(oItem,FALSE);
    }

   else
    {
     CreateItemOnObject("nw_wammbu008",OBJECT_SELF,nRnd);  //Bullet +1
     oItem=CreateItemOnObject("nw_wbwmsl001",OBJECT_SELF); //Sling +1
     SetIdentified(oItem,FALSE);
    }

   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
  }
}
