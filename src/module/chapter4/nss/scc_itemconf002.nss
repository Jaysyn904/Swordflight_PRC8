#include "x2_inc_ws_smith"

int StartingConditional()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);

 if (ReturnEnhancementBonus(oItem) > 2)
  return TRUE;

 return FALSE;
}
