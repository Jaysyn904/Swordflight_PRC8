//Checks if PC is a dwarf.
//Also includes random factor.

#include "prc_inc_racial"	

int StartingConditional()
{
 int ndr = d6(1);
    if (ndr > 1)
      return FALSE;

 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_DWARF)
     return TRUE;

 return FALSE;
}
