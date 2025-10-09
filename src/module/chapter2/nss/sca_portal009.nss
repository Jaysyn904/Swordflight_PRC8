void main()
{
 object oPC=GetPCSpeaker();
 effect eDest=EffectVisualEffect(VFX_COM_HIT_ELECTRICAL);
 object oStick=GetItemPossessedBy(oPC,"airsummon001");
 location lSelf=GetLocation(OBJECT_SELF);
 object oEnc=GetObjectByTag("enc_waterelem102");

 if (!GetIsObjectValid(oStick))
  {
   SpeakString("You need the summoning stick");
   ActionPauseConversation();
  }

 DestroyObject(oStick);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDest,OBJECT_SELF);
 CreateObject(OBJECT_TYPE_ITEM,"watersummon001",lSelf);
 SendMessageToPC(oPC,"The portal closes.");
 GiveXPToCreature(oPC,125);
 SetEncounterActive(FALSE,oEnc);
 SetEncounterSpawnsCurrent(8,oEnc);
 //DestroyObject(oEnc);
 DelayCommand(1.0,DestroyObject(OBJECT_SELF));
}
