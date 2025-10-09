#include "prc_inc_racial"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 string sID=GetStringRight(GetTag(OBJECT_SELF),3);
 object oPart=GetItemPossessedBy(oPC,"machinepart"+sID);
 int nRace=MyPRCGetRacialType(oPC);

 if (GetIsObjectValid(oPart) && nRace==RACIAL_TYPE_GNOME)
  return TRUE;

 return FALSE;
}
