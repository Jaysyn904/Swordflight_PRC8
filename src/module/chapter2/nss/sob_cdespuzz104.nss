void main()
{
 object oPC=GetNearestCreature(CREATURE_TYPE_PLAYER_CHAR,PLAYER_CHAR_IS_PC);
 object oSelf=OBJECT_SELF;
 object oItem=GetInventoryDisturbItem();
 int nTypeA=GetBaseItemType(oItem);
 int nTypeB=GetInventoryDisturbType();
 object oDoor=GetObjectByTag("dr_cdesdungeon101");
 effect eUnlock=EffectVisualEffect(VFX_IMP_KNOCK);
 effect eDamage=EffectDamage(d6(),DAMAGE_TYPE_MAGICAL);
 effect eHit=EffectVisualEffect(VFX_IMP_MAGBLUE);
 object oStatA=GetObjectByTag("pl_cdesstatue001");
 object oStatB=GetObjectByTag("pl_cdesstatue002");
 object oStatC=GetObjectByTag("pl_cdesstatue003");
 object oStatD=GetObjectByTag("pl_cdesstatue004");
 object oStatE=GetObjectByTag("pl_cdesstatue005");
 object oStatF=GetObjectByTag("pl_cdesstatue006");
 int nStatA=GetLocalInt(oStatA,"WEAPONSET");
 int nStatB=GetLocalInt(oStatB,"WEAPONSET");
 int nStatC=GetLocalInt(oStatC,"WEAPONSET");
 int nStatD=GetLocalInt(oStatD,"WEAPONSET");
 int nStatE=GetLocalInt(oStatE,"WEAPONSET");
 int nStatF=GetLocalInt(oStatF,"WEAPONSET");
 int nDone=GetLocalInt(GetArea(oSelf),"PUZZLEDONE");

 if (nTypeA==BASE_ITEM_DWARVENWARAXE && nTypeB==INVENTORY_DISTURB_TYPE_ADDED)
  {
   SetLocalInt(oSelf,"WEAPONSET",nStatD+1);
   nStatD=nStatD+1;
   SetLocalInt(oSelf,"SPEAKDONE",TRUE);
  }

 else if (nTypeA==BASE_ITEM_DWARVENWARAXE && nTypeB==INVENTORY_DISTURB_TYPE_REMOVED)
  {
   SetLocalInt(oSelf,"WEAPONSET",nStatD-1);
   nStatD=nStatD-1;

   if (nStatD < 1)
    {
     SetLocalInt(oSelf,"SPEAKDONE",FALSE);
    }
  }

 else if (nTypeB==INVENTORY_DISTURB_TYPE_ADDED && nTypeA != BASE_ITEM_DWARVENWARAXE)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamage,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   PlayVoiceChat(VOICE_CHAT_PAIN1,oPC);
   SpeakString("The statue blasts you with magical force. Apparently you should not have placed that object with it.");
  }

 if (nStatA >= 1 && nStatB >= 1 && nStatC >= 1 && nStatD >=1 && nStatE >=1 && nStatF >= 1 && nDone==FALSE)
  {
   GiveXPToCreature(oPC,250);
   SpeakString("The door unlocks!");
   SetLocked(oDoor,FALSE);
   DelayCommand(1.0,PlaySound("gui_picklockopen"));
   DelayCommand(1.0,ApplyEffectToObject(DURATION_TYPE_INSTANT,eUnlock,oDoor));
   SetLocalInt(GetArea(oSelf),"PUZZLEDONE",TRUE);
  }
}
