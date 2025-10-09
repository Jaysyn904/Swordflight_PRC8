#include "NW_I0_GENERIC"

int StartingConditional()
{
 int nCount=GetLocalInt(GetModule(),"SYLENDACOUNT");

  if (nCount != 5)
   return FALSE;

    if(GetSpawnInCondition(NW_FLAG_SPECIAL_COMBAT_CONVERSATION))
    {
        if(!GetIsObjectValid(GetPCSpeaker()))
        {
            return TRUE;
        }
    }
    return FALSE;
}

