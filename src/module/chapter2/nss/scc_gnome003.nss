//Check if PC is not a gnome.

#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());

 if (nRace==RACIAL_TYPE_GNOME)
  return FALSE;

 return TRUE;
}
