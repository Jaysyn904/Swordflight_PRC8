#include "prc_inc_util"

void main()
{
 object oPC=GetPCSpeaker();
 object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
 object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,4);
 object oHenchman5=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,5);
 object oHenchman6=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,6);
 object oHenchman7=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,7);
 effect eVis1=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eVis2=EffectVisualEffect(VFX_FNF_WORD);

 //FadeToBlack(oPC,FADE_SPEED_SLOW);
 PRCForceRest(oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis2,oPC);

 if (GetIsObjectValid(oAnimal))
      {
       PRCForceRest(oAnimal);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oAnimal);
      }

     if (GetIsObjectValid(oFamiliar))
      {
       PRCForceRest(oFamiliar);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oFamiliar);
      }

     if (GetIsObjectValid(oHenchman1))
      {
       PRCForceRest(oHenchman1);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman1);
      }

     if (GetIsObjectValid(oHenchman2))
      {
       PRCForceRest(oHenchman2);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman2);
      }

     if (GetIsObjectValid(oHenchman3))
      {
       PRCForceRest(oHenchman3);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman3);
      }

     if (GetIsObjectValid(oHenchman4))
      {
       PRCForceRest(oHenchman4);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman4);
      }

     if (GetIsObjectValid(oHenchman5))
      {
       PRCForceRest(oHenchman5);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman5);
      }

     if (GetIsObjectValid(oHenchman6))
      {
       PRCForceRest(oHenchman6);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman6);
      }

     if (GetIsObjectValid(oHenchman7))
      {
       PRCForceRest(oHenchman7);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oHenchman7);
      }

 //DelayCommand(1.0,FadeFromBlack(oPC,FADE_SPEED_SLOW));
}
