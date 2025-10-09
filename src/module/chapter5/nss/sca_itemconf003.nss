#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 string sID=GetResRef(oItem);
 itemproperty ipSpellA=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_PALADIN,1);
 itemproperty ipSpellB=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_PALADIN,2);
 itemproperty ipSpellC=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_PALADIN,3);
 itemproperty ipSpellD=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_PALADIN,4);
 //itemproperty ipSpellE=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_PALADIN,5);
 itemproperty ipSpellE=ItemPropertyCastSpell(IP_CONST_CASTSPELL_HAMMER_OF_THE_GODS_12,IP_CONST_CASTSPELL_NUMUSES_1_USE_PER_DAY);
 itemproperty ipClass=ItemPropertyLimitUseByClass(IP_CONST_CLASS_PALADIN);
 string sDes="Mounted on this amulet is a symbol of your deity, which serves both to demonstrate your faith and focus your prayers, thereby bringing additional divine favor and protection to you.";
 string sName=GetName(oItem);


 if (!GetIsObjectValid(oItem))
  {
   ActionPauseConversation();
   SpeakString("You must keep the amulet in your possession while configuring it.");
  }

  else if (sID=="holysymbol005")
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(5),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellC,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellD,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellE,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   SetName(oItem,"Paladin's "+sName);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
  }

  else if (sID=="holysymbol004")
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellC,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellD,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   SetName(oItem,"Paladin's "+sName);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
  }

 else if (sID=="holysymbol003")
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(3),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellC,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   SetName(oItem,"Paladin's "+sName);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
  }

 else if (sID=="holysymbol002")
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(2),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   SetName(oItem,"Paladin's "+sName);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
  }

 else
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(1),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   SetName(oItem,"Paladin's "+sName);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
  }
}
