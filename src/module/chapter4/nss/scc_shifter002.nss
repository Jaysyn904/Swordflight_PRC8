//check if PC is a Shifter who can transform into Azer
int StartingConditional()
{
 object oPC=GetPCSpeaker();

 if (GetHasFeat(FEAT_EPIC_OUTSIDER_SHAPE,oPC))
  return TRUE;

 return FALSE;
}
