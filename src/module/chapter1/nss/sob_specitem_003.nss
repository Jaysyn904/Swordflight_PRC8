//Creates various magical melee weapons, tailored to fit PC's feats.
//Place in OnDeath and OnOpen slots.

#include "NW_O2_CONINCLUDE"

void main()
{
 object oPC=GetLastOpener();
 int nAsc=GetAssociateType(oPC);
 object oItem;
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");

 if (nAsc != ASSOCIATE_TYPE_NONE)
  {
   oPC=GetMaster(oPC);
  }

 if (nDone==FALSE)
  {
   /*
   //Consider using customized Sandstorm Greataxe.
   if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_AXE,oPC))
    {
     oItem=CreateItemOnObject("sandaxe001",OBJECT_SELF);

    }*/

   if (GetHasFeat(FEAT_WEAPON_FOCUS_SICKLE,oPC))
    {
     oItem=CreateItemOnObject("desertsickle001",OBJECT_SELF); //Desert Sun Sickle
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_KAMA,oPC))
    {
     oItem=CreateItemOnObject("nw_wspmka006",OBJECT_SELF); //Empty Fields (kama)
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC))
    {
     oItem=CreateItemOnObject("calishsword102",OBJECT_SELF); //Calishite Bastard Sword +1
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC))
    {
     oItem=CreateItemOnObject("calishsword202",OBJECT_SELF); //Calishite Shortsword +1
    }

   else if (GetHasFeat(FEAT_WEAPON_FOCUS_DAGGER,oPC))
    {
     oItem=CreateItemOnObject("nw_wswmdg006",OBJECT_SELF); //Tagget's Talon
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
    {
     oItem=CreateItemOnObject("nw_wspmka006",OBJECT_SELF); //Empty Fields (kama)
    }

   else if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC)
            && GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
    {
     oItem=CreateItemOnObject("nw_wspmka006",OBJECT_SELF); //Empty Fields (kama)
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
    {
     oItem=CreateItemOnObject("calishsword102",OBJECT_SELF); //Calishite Bastard Sword +1
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_SIMPLE,oPC)
            || GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC))
    {
     oItem=CreateItemOnObject("desertsickle001",OBJECT_SELF); //Desert Sun Sickle
    }

   else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC)
            || GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC))
    {
     oItem=CreateItemOnObject("calishsword202",OBJECT_SELF); //Calishite Shortsword +1
    }

   else
    {
     oItem=CreateItemOnObject("nw_wswmdg002",OBJECT_SELF); //Dagger +1
    }

   SetIdentified(oItem,FALSE);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
