#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetItemPossessedBy(oPC,"weaponrune001");
 object oWeapon=GetItemInSlot(INVENTORY_SLOT_RIGHTHAND,oPC);
 string sID=GetLocalString(OBJECT_SELF,"ACTIVEITEM");
 string sNameA=GetName(oWeapon);
 string sNameB=GetStringLeft(sNameA,GetStringLength(sNameA)-2);
 string sNameC=GetStringRight(sNameA,2);
 int nGold=GetLocalInt(OBJECT_SELF,"GOLDTAKE");
 int nType=GetBaseItemType(oWeapon);

 //Make sure PC has not altered his equipped weapon
 if (!GetIsObjectValid(oWeapon) || sID != sNameA || GetWeaponRanged(oWeapon)
     || nType==BASE_ITEM_SHURIKEN || nType==BASE_ITEM_THROWINGAXE || nType==BASE_ITEM_DART)
  {
   SpeakString("Hey, that's not the weapon you wanted me to upgrade.");
   ActionPauseConversation();
  }

 else if (!GetIsObjectValid(oItem))
  {
   SpeakString("What did you do with that rune? I need it.");
   ActionPauseConversation();
  }

 else if (nGold > GetGold(oPC))
  {
   SpeakString("Sorry, looks like you don't have enough gold.");
   ActionPauseConversation();
  }

 else
  {
   IPSafeAddItemProperty(oWeapon,ItemPropertyEnhancementBonus(3),0.0,X2_IP_ADDPROP_POLICY_REPLACE_EXISTING);
   GiveXPToCreature(oPC,10);
   TakeGoldFromCreature(nGold,oPC,TRUE);
   location lPC=GetLocation(oPC);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_MAGBLUE),lPC);
   DestroyObject(oItem);
   RemoveJournalQuestEntry("j_enhance",oPC);

   if (sNameC=="+2")
    SetName(oWeapon,sNameB+"+3");
  }
}
