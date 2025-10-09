#include "x2_inc_itemprop"

void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oArea,"PCHERE");
 int nRnd=Random(10)+1;
 float fRnd=IntToFloat(nRnd);
 float fTime=10.0+fRnd;
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_M);
 effect eHit=EffectDamage(d6(6)+6,DAMAGE_TYPE_FIRE);
 effect eDiv=EffectDamage(d2(),DAMAGE_TYPE_DIVINE);
 effect ePenalty=EffectLinkEffects(eVis,eHit);
 object oHench1=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 1);
 object oHench2=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 2);
 object oHench3=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 3);
 object oHench4=GetAssociate(ASSOCIATE_TYPE_HENCHMAN, oPC, 4);
 //object oAnimal=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION, oPC);
 //object oFamiliar=GetAssociate(ASSOCIATE_TYPE_FAMILIAR, oPC);
 //object oSummoned=GetAssociate(ASSOCIATE_TYPE_SUMMONED, oPC);
 //object oDominated=GetAssociate(ASSOCIATE_TYPE_DOMINATED, oPC);
 //object oZSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,GetObjectByTag("zarala001"));
 string sHench1=GetName(oHench1);
 string sHench2=GetName(oHench2);
 string sHench3=GetName(oHench3);
 string sHench4=GetName(oHench4);
 object oWeaponA=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 object oWeaponB=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oPC);
 object oWeaponC=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHench1);
 object oWeaponD=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oHench1);
 object oWeaponE=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHench2);
 object oWeaponF=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oHench2);
 object oWeaponG=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHench3);
 object oWeaponH=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oHench3);
 object oWeaponI=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oHench4);
 object oWeaponJ=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oHench4);

 if (nHere==FALSE)
  return;

 if (IPGetIsMeleeWeapon(oWeaponA) || IPGetIsRangedWeapon(oWeaponA)|| IPGetIsMeleeWeapon(oWeaponB) || IPGetIsRangedWeapon(oWeaponB))
  {
   if (GetBaseItemType(oWeaponA) != BASE_ITEM_SHURIKEN)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oPC);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eDiv,oPC);
     FloatingTextStringOnCreature("An explosion of flame, centered around the weapon you are holding, suddenly bursts forth.",oPC);
    }
  }

 if (GetIsObjectValid(oHench1))
  {
   if (IPGetIsMeleeWeapon(oWeaponC) || IPGetIsRangedWeapon(oWeaponC)|| IPGetIsMeleeWeapon(oWeaponD) || IPGetIsRangedWeapon(oWeaponD))
    {
     if (GetBaseItemType(oWeaponC) != BASE_ITEM_SHURIKEN)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oHench1);
       FloatingTextStringOnCreature("An explosion of flame, centered around the weapon "+sHench1+" is holding, suddenly bursts forth.",oPC);
      }
    }
  }

 if (GetIsObjectValid(oHench2))
  {
   if (IPGetIsMeleeWeapon(oWeaponE) || IPGetIsRangedWeapon(oWeaponE)|| IPGetIsMeleeWeapon(oWeaponF) || IPGetIsRangedWeapon(oWeaponF))
    {
     if (GetBaseItemType(oWeaponE) != BASE_ITEM_SHURIKEN)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oHench2);
       FloatingTextStringOnCreature("An explosion of flame, centered around the weapon "+sHench2+" is holding, suddenly bursts forth.",oPC);
      }
    }
  }

 if (GetIsObjectValid(oHench3))
  {
   if (IPGetIsMeleeWeapon(oWeaponG) || IPGetIsRangedWeapon(oWeaponG)|| IPGetIsMeleeWeapon(oWeaponH) || IPGetIsRangedWeapon(oWeaponH))
    {
     if (GetBaseItemType(oWeaponG) != BASE_ITEM_SHURIKEN)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oHench3);
       FloatingTextStringOnCreature("An explosion of flame, centered around the weapon "+sHench3+" is holding, suddenly bursts forth.",oPC);
      }
    }
  }

 if (GetIsObjectValid(oHench4))
  {
   if (IPGetIsMeleeWeapon(oWeaponI) || IPGetIsRangedWeapon(oWeaponI)|| IPGetIsMeleeWeapon(oWeaponJ) || IPGetIsRangedWeapon(oWeaponJ))
    {
     if (GetBaseItemType(oWeaponA) != BASE_ITEM_SHURIKEN)
      {
       ApplyEffectToObject(DURATION_TYPE_INSTANT,ePenalty,oHench4);
       FloatingTextStringOnCreature("An explosion of flame, centered around the weapon "+sHench4+" is holding, suddenly bursts forth.",oPC);
      }
    }
  }

 DelayCommand(fTime,ExecuteScript("s_penalty003",oArea));
}
