//Check if PC is a dwarf, gnome or halfling
//and is speaking to someone who is not.
//Also a random factor.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRnd=d4();
 int nRaceA=MyPRCGetRacialType(GetPCSpeaker());
 int nRaceB=MyPRCGetRacialType(OBJECT_SELF);

 if (nRnd > 1)
  return FALSE;

 if (nRaceB==RACIAL_TYPE_DWARF || nRaceB==RACIAL_TYPE_GNOME
     || nRaceB==RACIAL_TYPE_HALFLING)
   return FALSE;

 if (nRaceA==RACIAL_TYPE_DWARF || nRaceA==RACIAL_TYPE_GNOME
     || nRaceA==RACIAL_TYPE_HALFLING)
   return TRUE;

 return FALSE;
}
