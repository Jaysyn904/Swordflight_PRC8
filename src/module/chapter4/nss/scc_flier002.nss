//Check if PC is polymorphed into a form capable of flight, and not too large.
int StartingConditional()
{
 object oPC=GetPCSpeaker();
 int nForm=GetAppearanceType(oPC);

 if (nForm==APPEARANCE_TYPE_WYRMLING_BLACK ||
     nForm==APPEARANCE_TYPE_WYRMLING_BLUE  ||
     nForm==APPEARANCE_TYPE_WYRMLING_GREEN ||
     nForm==APPEARANCE_TYPE_WYRMLING_RED ||
     nForm==APPEARANCE_TYPE_WYRMLING_WHITE ||
     nForm==APPEARANCE_TYPE_FAIRY ||
     nForm==APPEARANCE_TYPE_IMP
     /*|| nForm==APPEARANCE_TYPE_SPECTRE ||
     nForm==APPEARANCE_TYPE_ELEMENTAL_AIR*/)
  return TRUE;

 return FALSE;
}
