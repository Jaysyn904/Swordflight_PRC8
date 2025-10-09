int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nForm=GetAppearanceType(oPC);

 if (nForm==APPEARANCE_TYPE_ELEMENTAL_WATER  ||
     nForm==APPEARANCE_TYPE_ELEMENTAL_WATER_ELDER)
  return TRUE;

 return FALSE;
}
