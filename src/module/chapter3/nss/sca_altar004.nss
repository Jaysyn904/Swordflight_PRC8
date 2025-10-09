void main()
{
 object oPC=GetPCSpeaker();
 int nHealth=GetCurrentHitPoints(oPC);
 int nDamage=d6();

 if (nDamage >= nHealth)
  nDamage=1;

 /*int nDamage=nHealth-d6();

 if (nDamage < 1)
  nDamage=1;*/

 effect eBlastA=EffectDamage(nDamage,DAMAGE_TYPE_DIVINE);
 effect eBlastB=EffectVisualEffect(VFX_IMP_DIVINE_STRIKE_HOLY);
 effect eBlast=EffectLinkEffects(eBlastB,eBlastA);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eBlast,oPC);
 GiveXPToCreature(oPC,25); //50
 SetLocalInt(OBJECT_SELF,"PCTALK",1);

 /*int nDone=GetLocalInt(OBJECT_SELF,"BLASTDONE");
 if (nDone==FALSE)
  {
   SendMessageToPC(oPC,"XP Reward (first time only):");
   SetLocalInt(OBJECT_SELF,"BLASTDONE",TRUE); }*/
}
