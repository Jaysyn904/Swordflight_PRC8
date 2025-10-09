#include "nw_i0_generic"

void main()
{
 object oPC=GetFirstPC();
 object oZar=GetObjectByTag("zarala001");

  if (GetIsDead(oZar) || GetHasEffect(EFFECT_TYPE_PETRIFY,oZar))
   {
   PopUpDeathGUIPanel(oPC,FALSE,FALSE,0,"You failed to restore Zarala in time, and so have irretrievably failed in your primary quest.");
   }
}
