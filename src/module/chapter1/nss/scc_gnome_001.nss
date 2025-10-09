#include "prc_inc_racial"	

//Check if PC is a gnome.
int StartingConditional()
{
 if(MyPRCGetRacialType(GetPCSpeaker()) == RACIAL_TYPE_GNOME)
     return TRUE;

 return FALSE;
}
