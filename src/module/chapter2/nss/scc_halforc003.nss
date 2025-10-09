#include "prc_inc_racial"

int StartingConditional()
{
 int nRace=MyPRCGetRacialType(GetPCSpeaker());
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk != 2)
  return FALSE;

 if (nRace==RACIAL_TYPE_HALFORC)
  return TRUE;

 return FALSE;
}
