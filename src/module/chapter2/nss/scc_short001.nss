//Check if PC is a dwarf, gnome or halfling

#include "prc_inc_racial"

int StartingConditional()
{
 int nRaceA=MyPRCGetRacialType(GetPCSpeaker());

 if (nRaceA==RACIAL_TYPE_DWARF || nRaceA==RACIAL_TYPE_GNOME
     || nRaceA==RACIAL_TYPE_HALFLING)
   return TRUE;

 return FALSE;
}
