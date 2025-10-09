//See if PC is non-human

#include "prc_inc_racial"

int StartingConditional()
{
 if (MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_HUMAN)
  return FALSE;

 return TRUE;
}
