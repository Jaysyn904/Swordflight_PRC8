void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 object oSelf=OBJECT_SELF;
 object oItem=GetInventoryDisturbItem();
 int nTypeA=GetBaseItemType(oItem);
 int nTypeB=GetInventoryDisturbType();
 object oLever=GetObjectByTag("pl_ablthlvr001");
 effect eDamage=EffectDamage(d6(3)+2,DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 int nStat=GetLocalInt(oSelf,"WEAPONSET");

 if (nTypeA==BASE_ITEM_LIGHTHAMMER && nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
  {
   SetLocalInt(oSelf,"WEAPONSET",nStat+1);
   nStat=nStat+1;
   SetLocalInt(oSelf,"SPEAKDONE",TRUE);
  }

 else if (nTypeA==BASE_ITEM_LIGHTHAMMER && nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
  {
   SetLocalInt(oSelf,"WEAPONSET",nStat-1);
   nStat=nStat-1;

   if (nStat < 1)
    {
     SetLocalInt(oSelf,"SPEAKDONE",FALSE);
    }
  }

 else if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED && nTypeA != BASE_ITEM_LIGHTHAMMER)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("The statue blasts you with magical force. Apparently you should not have placed that object with it.");
  }
}
