#include "x2_inc_itemprop"

void main()
{
 object oPC=GetPCSpeaker();
 object oRing=GetItemPossessedBy(oPC,"arcring001");
 string sName=GetName(oRing);
 string sID=GetStringLeft(sName,4);
 effect eSpellA=EffectVisualEffect(VFX_FNF_SOUND_BURST);
 effect eSpellB=EffectVisualEffect(VFX_FNF_IMPLOSION);
 effect eSpellC=EffectVisualEffect(VFX_FNF_TIME_STOP);
 location lSelf=GetLocation(OBJECT_SELF);
 int nEnhance=GetLocalInt(OBJECT_SELF,"ENHANCEMENT");

 if (!GetIsObjectValid(oRing))
  {
   ActionPauseConversation();
   SpeakString("You must keep the ring in your possession.");
  }

 else if (nEnhance >= 1)
  {
   SpeakString("You have already conferred this enhancement, or an equivalent one.");
  }

 /*else if (sID=="Bard")
  {
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,4),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,5),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_BARD,6),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellA,lSelf);
   GiveXPToCreature(oPC,50);
  }*/

 else if (sID=="Sorc")
  {
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,7),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,8),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_SORCERER,9),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellB,lSelf);
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"ENHANCEMENT",1);
  }

 else
  {
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,7),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,8),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   IPSafeAddItemProperty(oRing,ItemPropertyBonusLevelSpell(IP_CONST_CLASS_WIZARD,9),0.0,X2_IP_ADDPROP_POLICY_IGNORE_EXISTING);
   ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eSpellC,lSelf);
   GiveXPToCreature(oPC,50);
   SetLocalInt(OBJECT_SELF,"ENHANCEMENT",1);
  }
}
