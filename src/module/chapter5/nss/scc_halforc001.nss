//Check if PC is a Half-orc (by process of elimination, so may not work for a player employing customized races)
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_QUICK_TO_MASTER,oPC))
  return FALSE;

 if (GetHasFeat(FEAT_HARDINESS_VERSUS_ENCHANTMENTS,oPC))
  return FALSE;

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  return FALSE;

 if (GetHasFeat(FEAT_GOOD_AIM,oPC))
  return FALSE;

 if (GetHasFeat(FEAT_STONECUNNING,oPC))
  return FALSE;

 return TRUE;
}
