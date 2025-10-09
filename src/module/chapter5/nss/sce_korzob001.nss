#include "s_library002"

int nFtr (object oPC)
 {
  if (GetHasFeat(FEAT_BARBARIAN_RAGE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BASTARD_SWORD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_BATTLE_AXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_CLUB,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DAGGER,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DART,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DIRE_MACE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DOUBLE_AXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_DWAXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_AXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_GREAT_SWORD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HALBERD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HAND_AXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_CROSSBOW,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_HEAVY_FLAIL,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KAMA,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KATANA,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_KUKRI,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_CROSSBOW,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_FLAIL,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_HAMMER,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LIGHT_MACE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONG_SWORD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_LONGBOW,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_MORNING_STAR,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_RAPIER,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCIMITAR,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SCYTHE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORT_SWORD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHORTBOW,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SHURIKEN,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SICKLE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SLING,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_SPEAR,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_STAFF,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_THROWING_AXE,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TRIDENT,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_TWO_BLADED_SWORD,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WAR_HAMMER,oPC))
  return TRUE;

  else if (GetHasFeat(FEAT_WEAPON_SPECIALIZATION_WHIP,oPC))
  return TRUE;

  else
   return FALSE;
 }

void main()
{
 object oSelf=OBJECT_SELF;
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nHench=GetLocalInt(oMod,"HENCHMAN3");
 float fQuest=GetLocalFloat(oMod,"MAINQUEST");
 int nXP=GetJournalQuestExperience("j_candlekeep");
 location lRubbleA=GetLocation(GetObjectByTag("wp_tombb001"));
 location lRubbleB=GetLocation(GetObjectByTag("wp_tombb002"));
 location lRubbleC=GetLocation(GetObjectByTag("wp_tombb003"));
 object oTrig=GetObjectByTag("tg_tombb001");

 if (nHench < 1)
  {
   SetPlotFlag(oSelf,FALSE);
   SetImmortal(oSelf,FALSE);

   HireHench(oPC);
   DelayCommand(1.25,ExecuteScript("sca_henchset001",oSelf));
   SetLocalInt(oMod,"HENCHMAN3",2);
   SetLocalFloat(oMod,"MAINQUEST",fQuest+0.1);
   AddJournalQuestEntry("j_candlekeep",9,oPC);
   GiveXPToCreature(oPC,nXP/6);

   if (nFtr(oPC)==FALSE)
    {
     CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bigrubble001",lRubbleA);
     CreateObject(OBJECT_TYPE_PLACEABLE,"pl_bigrubble001",lRubbleB);
     CreateObject(OBJECT_TYPE_PLACEABLE,"x0_cityrubble1",lRubbleC);
     SetLocalInt(oTrig,"MSGREADY",TRUE);
    }
  }
}
