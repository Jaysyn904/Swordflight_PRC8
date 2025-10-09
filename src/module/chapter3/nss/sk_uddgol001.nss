//Sets Golem to be non-hostile to dwarves

#include "prc_inc_racial"

const int EVENT_USER_DEFINED_PRESPAWN = 1510;
const int EVENT_USER_DEFINED_POSTSPAWN = 1511;

void main()
{
 int nUser = GetUserDefinedEventNumber();
 object oPC=GetFirstPC();
 int nRace=MyPRCGetRacialType(oPC);

 if (nUser==EVENT_USER_DEFINED_POSTSPAWN && nRace==RACIAL_TYPE_DWARF)
  {
   SetIsTemporaryFriend(oPC);
  }
}
