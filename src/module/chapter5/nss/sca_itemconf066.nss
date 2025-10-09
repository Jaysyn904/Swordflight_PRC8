#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oItem=GetLocalObject(oPC,"CONFIGITEM");
 string sID=GetResRef(oItem);

 if (!GetIsObjectValid(oItem))
  {
   SpeakString("You must keep the axe in your possession while configuring it.");
  }

 else
   {
    IPRemoveAllItemProperties(oItem,DURATION_TYPE_PERMANENT);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyEnhancementBonus(5),oItem);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyMassiveCritical(IP_CONST_DAMAGEBONUS_1d8),oItem);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonus(IP_CONST_DAMAGETYPE_SONIC,IP_CONST_DAMAGEBONUS_1d8),oItem);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_HUMANOID_ORC,IP_CONST_DAMAGETYPE_MAGICAL,IP_CONST_DAMAGEBONUS_1d10),oItem);
    AddItemProperty(DURATION_TYPE_PERMANENT,ItemPropertyDamageBonusVsRace(IP_CONST_RACIALTYPE_HALFORC,IP_CONST_DAMAGETYPE_MAGICAL,IP_CONST_DAMAGEBONUS_1d10),oItem);
    ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectVisualEffect(VFX_IMP_HOLY_AID),oPC);
   }
}
