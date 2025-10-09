//Determines what weapon to place based on feats.
//Place in OnDeath and OnOpen slots.
//For Reference:
//Dragonslayer +2 (Bastard Sword): dragonbsword002
//Dragonslayer +2 (Longsword): dragonlsword002
//Dragonripper +2: dragonkama002
//Dragonsmasher +2: dragonmace002
//Dragonslasher +2: dragonscim002
//Lesser Oathbow: NW_WBWMSH006
//Dragon's Bane Bow: dragonxbow003
//Acid Arrows: NW_WAMMAR003
//Acid Bolts: acidbolt001

void main()
{
 object oPC=GetFirstPC();
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nRnd=d2();
 int nStack=Random(55)+44;

 if (nDone==TRUE)
  return;

 if (GetHasFeat(FEAT_WEAPON_FOCUS_BASTARD_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_BASTARD_SWORD,oPC))
  {
   CreateItemOnObject("dragonbsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
  {
   CreateItemOnObject("dragonlsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SCIMITAR,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SCIMITAR,oPC))
  {
   CreateItemOnObject("dragonscim002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LIGHT_MACE,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LIGHT_MACE,oPC))
  {
   CreateItemOnObject("dragonmace002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KAMA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KAMA,oPC))
  {
   CreateItemOnObject("dragonkama002");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MONK,oPC))
  {
   CreateItemOnObject("dragonkama002");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC) && GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   CreateItemOnObject("dragonkama002");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  {
   CreateItemOnObject("dragonbsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  {
   CreateItemOnObject("dragonmace002");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
  {
   CreateItemOnObject("dragonlsword002");
  }

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC) || GetHasFeat(FEAT_WEAPON_PROFICIENCY_DRUID,oPC))
  {
   CreateItemOnObject("dragonscim002");
  }

 else
  {
   CreateItemOnObject("dragonmace002");
  }

 if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORTBOW,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORTBOW,oPC)
     || GetHasFeat(FEAT_RAPID_SHOT,oPC) || GetLevelByClass(CLASS_TYPE_ARCANE_ARCHER,oPC) >= 1)
  {
   CreateItemOnObject("nw_wbwmsh006");
   CreateItemOnObject("nw_wammar003",OBJECT_SELF,nStack);
  }

 else
  {
   CreateItemOnObject("dragonxbow003");
   CreateItemOnObject("acidbolt001",OBJECT_SELF,nStack);
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
