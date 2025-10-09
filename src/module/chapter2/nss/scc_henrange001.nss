//Check if Henchman is in Ranged Mode.

#include "nw_i0_generic"

int StartingConditional()
{
 if(GetAssociateState(NW_ASC_USE_RANGED_WEAPON))
   return TRUE;

 return FALSE;
}
