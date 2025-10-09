#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 object oGemA=GetItemPossessedBy(oPC,"zatgem001");
 object oGemB=GetItemPossessedBy(oPC,"zatgem002");
 object oGemC=GetItemPossessedBy(oPC,"zatgem003");
 object oGemD=GetItemPossessedBy(oPC,"zatgem004");
 object oGemE=GetItemPossessedBy(oPC,"zatgem005");
 effect eEnhance=EffectVisualEffect(VFX_FNF_ELECTRIC_EXPLOSION);
 location lSelf=GetLocation(OBJECT_SELF);

 if (!GetIsObjectValid(oRing))
  {
   SpeakString("You must have the ring in your possession.");
   ActionPauseConversation();
  }

 else if (!GetIsObjectValid(oGemA) && !GetIsObjectValid(oGemB) && !GetIsObjectValid(oGemC)
          && !GetIsObjectValid(oGemD) && !GetIsObjectValid(oGemE))
  {
   SpeakString("You must have one of Zataroth's special gems in your possession.");
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oRing,ItemPropertyBonusSavingThrowVsX(IP_CONST_SAVEVS_UNIVERSAL,1));
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eEnhance,lSelf);
   //FloatingTextStringOnCreature("Enhancement Made!",oPC);
   GiveXPToCreature(oPC,50);

   if (GetIsObjectValid(oGemA))
    DestroyObject(oGemA);

   else if (GetIsObjectValid(oGemB))
    DestroyObject(oGemB);

   else if (GetIsObjectValid(oGemC))
    DestroyObject(oGemC);

   else if (GetIsObjectValid(oGemD))
    DestroyObject(oGemD);

   else if (GetIsObjectValid(oGemE))
    DestroyObject(oGemE);
  }
}
