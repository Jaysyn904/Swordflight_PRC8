void main()
{
 object oPC=GetPCSpeaker();
 int nMod=GetAbilityModifier(ABILITY_CONSTITUTION,oPC);
 int nReward=100+nMod+d4();

 FadeToBlack(oPC);
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 DelayCommand(1.5,FadeFromBlack(oPC,FADE_SPEED_SLOW));

 if (GetHasFeat(FEAT_WEAPON_FOCUS_GREAT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_GREAT_SWORD,oPC))
  CreateItemOnObject("antidarksword003",oPC);

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_KATANA,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_KATANA,oPC))
  CreateItemOnObject("antidarksword004",oPC);

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_LONG_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_LONG_SWORD,oPC))
  CreateItemOnObject("antidarksword001",oPC);

 else if (GetHasFeat(FEAT_WEAPON_FOCUS_SHORT_SWORD,oPC) || GetHasFeat(FEAT_IMPROVED_CRITICAL_SHORT_SWORD,oPC)
          || GetHasFeat(FEAT_WEAPON_FINESSE,oPC))
  CreateItemOnObject("antidarksword002",oPC);

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_EXOTIC,oPC))
  CreateItemOnObject("antidarksword004",oPC);

 else if (GetHasFeat(FEAT_WEAPON_PROFICIENCY_ROGUE,oPC) && !GetHasFeat(FEAT_WEAPON_PROFICIENCY_MARTIAL,oPC)
          && !GetHasFeat(FEAT_WEAPON_PROFICIENCY_ELF,oPC))
  CreateItemOnObject("antidarksword002",oPC);

 else
  CreateItemOnObject("antidarksword001",oPC);
}
