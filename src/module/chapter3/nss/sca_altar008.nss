void main()
{
 object oPC=GetPCSpeaker();
 effect eRock=EffectVisualEffect(VFX_COM_CHUNK_STONE_MEDIUM);
 effect eKnock=EffectKnockdown();
 int nDamageA=d4(20);
 int nDamageB=d4(4)+10;
 effect eDamageA=EffectDamage(nDamageA,DAMAGE_TYPE_BLUDGEONING);
 effect eDamageB=EffectDamage(nDamageB,DAMAGE_TYPE_DIVINE);

 PlaySound("as_na_rockfallg1");
 ApplyEffectAtLocation(DURATION_TYPE_INSTANT,eRock,GetLocation(oPC));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageA,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eDamageB,oPC);
 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eKnock,oPC,4.0);
 AssignCommand(oPC,SpeakString("As you step away from the altar, chunks of stone suddenly break off from the ceiling and smash into you. An extraordinary piece of bad luck - or perhaps further evidence of Beshaba's displeasure."));
}
