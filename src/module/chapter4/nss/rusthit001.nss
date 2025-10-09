#include "x2_inc_switches"

//This function copied from the NWN Lexicon (found among the commentary on "GetItemACValue") - appears to be much the simplest way to address the problem of IDing Base Armor Type)
// Returns the base armor type as a number, of oItem
// -1 if invalid, or not armor, or just plain not found.
// 0 to 8 as the value of AC got from the armor - 0 for none, 8 for Full plate.
int GetArmorType(object oItem)
{
    // Make sure the item is valid and is an armor.
    if (!GetIsObjectValid(oItem))
        return -1;
    if (GetBaseItemType(oItem) != BASE_ITEM_ARMOR)
        return -1;

    // Get the identified flag for safe keeping.
    int bIdentified = GetIdentified(oItem);
    SetIdentified(oItem,FALSE);

    int nType = -1;
    switch (GetGoldPieceValue(oItem))
    {
        case    1: nType = 0; break; // None
        case    5: nType = 1; break; // Padded
        case   10: nType = 2; break; // Leather
        case   15: nType = 3; break; // Studded Leather / Hide
        case  100: nType = 4; break; // Chain Shirt / Scale Mail
        case  150: nType = 5; break; // Chainmail / Breastplate
        case  200: nType = 6; break; // Splint Mail / Banded Mail
        case  600: nType = 7; break; // Half-Plate
        case 1500: nType = 8; break; // Full Plate
    }
    // Restore the identified flag, and return armor type.
    SetIdentified(oItem,bIdentified);
    return nType;
}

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
   object oArmor=GetItemInSlot(INVENTORY_SLOT_CHEST,oSpellTarget);
   object oShield=GetItemInSlot(INVENTORY_SLOT_LEFTHAND,oSpellTarget);
   int nClass=GetArmorType(oArmor);
   //int nTypeA=GetBaseItemType(oArmor);
   int nTypeB=GetBaseItemType(oShield);
   int nValueA=GetGoldPieceValue(oArmor);
   int nValueB=GetGoldPieceValue(oShield);
   int nRndA=Random(30)+1;
   int nRndB=Random(35)+1;
   effect eVis=EffectVisualEffect(VFX_IMP_ACID_L);
   string sIDA=GetStringLeft(GetTag(oArmor),10);
   string sIDB=GetStringLeft(GetTag(oShield),11);

   if (nClass > 2 || sIDA=="elvenchain")
    {
     if (nValueA > 100000 && nRndA > 29)
      {
       DestroyObject(oArmor);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys some armor!",oSpellTarget);
      }

     else if (nValueA > 75000 && nValueA < 100001 && nRndA > 27)
      {
       DestroyObject(oArmor);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys some armor!",oSpellTarget);
      }

     else if (nValueA > 50000 && nValueA < 75001 && nRndA > 24)
      {
       DestroyObject(oArmor);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys some armor!",oSpellTarget);
      }

     else if (nValueA > 25000 && nValueA < 50001 && nRndA > 18)
      {
       DestroyObject(oArmor);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys some armor!",oSpellTarget);
      }

     else if (nRndA > 12 && nValueA < 25001)
      {
       DestroyObject(oArmor);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys some armor!",oSpellTarget);
      }

     else
      {
       FloatingTextStringOnCreature("Armor resists the corrosive effect of contact with a Rust Monster.",oSpellTarget);
      }
    }

   if (sIDB=="dryadshield")
    return;

   if (nTypeB==BASE_ITEM_LARGESHIELD || nTypeB==BASE_ITEM_TOWERSHIELD)
    {
     if (nValueB > 100000 && nRndB > 34)
      {
       DestroyObject(oShield);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys a shield!",oSpellTarget);
      }

     else if (nValueB > 75000 && nValueB < 100001 && nRndB > 29)
      {
       DestroyObject(oShield);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys a shield!",oSpellTarget);
      }

     else if (nValueB > 50000 && nValueB < 75001 && nRndB > 23)
      {
       DestroyObject(oShield);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys a shield!",oSpellTarget);
      }

     else if (nValueB > 25000 && nValueB < 50001 && nRndB > 17)
      {
       DestroyObject(oShield);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys a shield!",oSpellTarget);
      }

     else if (nRndB > 13 && nValueB < 25001)
      {
       DestroyObject(oShield);
       ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSpellTarget);
       FloatingTextStringOnCreature("A Rust Monster destroys a shield!",oSpellTarget);
      }

     else
      {
       FloatingTextStringOnCreature("A shield resists the Rust Monster's corrosive effect.",oSpellTarget);
      }
    }

  }
}
