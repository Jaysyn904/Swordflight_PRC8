//Check if PC is NOT a gnome.
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_BATTLE_TRAINING_VERSUS_REPTILIANS,oPC))
  return FALSE;

 return TRUE;
}
