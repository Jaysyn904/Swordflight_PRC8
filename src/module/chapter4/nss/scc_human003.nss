//See if PC is human or half-human
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 /*if (GetHasFeat(FEAT_QUICK_TO_MASTER,oPC))
  return TRUE;

 if (GetHasFeat(FEAT_PARTIAL_SKILL_AFFINITY_SPOT,oPC))
  return TRUE;*/

 if (GetHasFeat(FEAT_KEEN_SENSE,oPC)) //Elf
  return FALSE;

 if (GetHasFeat(FEAT_STONECUNNING,oPC)) //Dwarf
  return FALSE;

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC)) //Gnome
  return FALSE;

 if (GetHasFeat(FEAT_GOOD_AIM,oPC)) //Halfling
  return FALSE;

 return TRUE;
}
