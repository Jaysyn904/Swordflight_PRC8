#include "NW_I0_GENERIC"

int StartingConditional()
{
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

  if (nCount != 9)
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

