#include "x2_inc_switches"
#include "prc_misc_const"

void main()
{
 int nEvent =GetUserDefinedItemEventNumber();
 object oPC;
 object oItem;

 //SendMessageToPC(GetFirstPC(),IntToString(nEvent));

 // * This code runs when the item has the OnHitCastSpell: Unique power property
 // * and it hits a target(weapon) or is being hit (armor)
 // * Note that this event fires for non PC creatures as well.
 if (nEvent ==X2_ITEM_EVENT_ONHITCAST)
  {
   oItem  =  GetSpellCastItem();                  // The item casting triggering this spellscript
   oPC = OBJECT_SELF;
   object oSpellOrigin = OBJECT_SELF ;
   object oSpellTarget = GetSpellTargetObject();
   object oWeaponA=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oSpellTarget);
   object oWeaponB=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oSpellTarget);
   int nTypeA=GetBaseItemType(oWeaponA);
   int nTypeB=GetBaseItemType(oWeaponB);
   int nValueA=GetGoldPieceValue(oWeaponA);
   int nValueB=GetGoldPieceValue(oWeaponB);
   int nRndA=Random(30)+1;
   int nRndB=Random(45)+1;
   effect eVis=EffectVisualEffect(VFX_IMP_ACID_L);
   string sIDA=GetStringLeft(GetTag(oWeaponA),10);
   string sIDB=GetStringLeft(GetTag(oWeaponB),10);

   if (GetIsObjectValid(oWeaponA) && !GetWeaponRanged(oWeaponA) && nTypeA != BASE_ITEM_WHIP && nTypeA != BASE_ITEM_CLUB
       && nTypeA != BASE_ITEM_NUNCHAKU && nTypeA != BASE_ITEM_QUARTERSTAFF && nTypeA != BASE_ITEM_MAGICSTAFF && sIDA != "vampkiller" && sIDA != "dragonfang")
    {
     if (nValueA > 100000 && nRndA > 29)
      {
       DestroyObject(oWeaponA);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueA > 75000 && nValueA < 100001 && nRndA > 27)
      {
       DestroyObject(oWeaponA);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueA > 50000 && nValueA < 75001 && nRndA > 24)
      {
       DestroyObject(oWeaponA);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueA > 25000 && nValueA < 50001 && nRndA > 18)
      {
       DestroyObject(oWeaponA);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nRndA > 12 && nValueA < 25001)
      {
       DestroyObject(oWeaponA);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else
      {
       FloatingTextStringOnCreature("A weapon resists the corrosive effect of contact with a Rust Monster.",oSpellTarget);
      }
    }

   if (GetIsObjectValid(oWeaponB) && !GetWeaponRanged(oWeaponB) && nTypeB != BASE_ITEM_WHIP && nTypeB != BASE_ITEM_CLUB
        && nTypeB != BASE_ITEM_NUNCHAKU && nTypeB != BASE_ITEM_QUARTERSTAFF && nTypeA != BASE_ITEM_MAGICSTAFF && nTypeB != BASE_ITEM_TORCH
        && nTypeB != BASE_ITEM_SMALLSHIELD && nTypeB != BASE_ITEM_TOWERSHIELD && nTypeB != BASE_ITEM_LARGESHIELD && sIDB != "vampkiller" && sIDB != "dragonfang")
    {
     if (nValueB > 100000 && nRndB > 44)
      {
       DestroyObject(oWeaponB);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueB > 75000 && nValueB < 100001 && nRndB > 36)
      {
       DestroyObject(oWeaponB);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueB > 50000 && nValueB < 75001 && nRndB > 30)
      {
       DestroyObject(oWeaponB);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nValueB > 25000 && nValueB < 50001 && nRndB > 24)
      {
       DestroyObject(oWeaponB);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else if (nRndB > 18 && nValueB < 25001)
      {
       DestroyObject(oWeaponB);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A weapon is destroyed by contact with a Rust Monster!",oSpellTarget);
      }

     else
      {
       FloatingTextStringOnCreature("A weapon resists the Rust Monster's corrosive effect.",oSpellTarget);
      }
    }

  }
}
