#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 effect eEnhance=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);
 location lSelf=GetLocation(OBJECT_SELF);

 if (!GetIsObjectValid(oRing))
  {
   SpeakString("You must have the ring in your possession.");
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,1));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eEnhance,lSelf);
   GiveXPToCreature(oPC,75);
   SetLocalInt(OBJECT_SELF,"PCTALK",2);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }
}
