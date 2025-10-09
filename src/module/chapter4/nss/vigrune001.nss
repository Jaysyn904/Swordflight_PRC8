#include "prc_inc_util"
#include "x2_inc_switches"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 if (nEvent ==  X2_ITEM_EVENT_ACTIVATE)
  {
   oPC=GetItemActivator();
   object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
   object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
   object oHenchman1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
   object oHenchman2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
   object oHenchman3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,3);
   object oHenchman4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,4);
   object oHenchman5=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,5);
   object oHenchman6=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,6);
   object oHenchman7=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,7);
   int nLevel=GetHitDice(oPC);
   int nPen=d2(nLevel);
   int nXP=GetXP(oPC);
   effect eVis1=EffectVisualEffect(VFX_IMP_HEALING_G);
   effect eVis2=EffectVisualEffect(VFX_FNF_WORD);
   int nBonus=GetSkillRank(SKILL_CONCENTRATION,oPC);
   int nCheck=d20()+nBonus;
   int nDC=18+d4()+nLevel;

   if (GetIsInCombat(oPC) && nCheck < nDC)
    {
     FloatingTextStringOnCreature("Effective use of this rune requires more concentration than you were able to give it in the heat of battle.",oPC);
    }

   else
    {
     SetXP(oPC,nXP-nPen);
     PRCForceRest(oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis1,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis2,oPC);
     SetLocalFloat(GetModule(),"ALCOHOL",0.0);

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
     }
  }
}
