#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 string sID=GetResRef(oItem);
 //itemproperty ipAC=ItemPropertyACBonus(1);
 itemproperty ipSpellA=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,3);
 itemproperty ipSpellB=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,4);
 itemproperty ipSpellC=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,5);
 itemproperty ipSpellD=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,6);
 itemproperty ipSpellE=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,7);
 itemproperty ipSpellF=ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,8);
 itemproperty ipClass=ItemPropertyLimitUseByClass(IP_CONST_CLASS_SORCERER);
 string sDes="Ger'baza was an ancient lich who sought more power than a mortal mind can fathom. Employing a variety of dangerous, forbidden and now long forgotten arts to create an Amulet of Power boosting magical might, Ger'baza was amazed at his own success and created countless variants. Common sense, however, failed him; while attempting to wear all of the necklaces in unison, Ger'baza was quietly erased from existence. The amulets miraculously survived.";
 string sName=GetName(oItem);


 if (!GetIsObjectValid(oItem))
  {
   SpeakString("You must keep the amulet in your possession while configuring it.");
  }

 else if (sID=="mageamulet002")
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(5),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellC,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellD,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellE,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellF,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_SPELLCRAFT,3),oItem);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_SPELL_MANTLE_USE),oPC);
  }

 else
  {
   IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyACBonus(4),oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellA,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellB,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellC,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellD,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellE,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipSpellF,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ipClass,oItem);
   AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertySkillBonus(SKILL_SPELLCRAFT,2),oItem);
   SetDescription(oItem,sDes);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_SPELL_MANTLE_USE),oPC);
  }
}
