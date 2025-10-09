//Check if PC is a gnome or halfling

#include "prc_inc_racial"

int StartingConditional()
{
 int nRnd=d6();
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_GNOME || nRace==RACIAL_TYPE_HALFLING)
   return TRUE;

 return FALSE;
}
