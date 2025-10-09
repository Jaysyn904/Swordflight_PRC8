void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetAlignmentGoodEvil(oPC);
 int nGood=GetGoodEvilValue(oPC);
 int nEvil=100-nGood;
 effect eVis=EffectVisualEffect(VFX_IMP_NEGATIVE_ENERGY);
 effect eHit=EffectDamage(25+d100()+nEvil,DAMAGE_TYPE_DIVINE);
 effect eBls=EffectVisualEffect(VFX_IMP_HOLY_AID);
 int nXP=200+(nGood*33);

  if (nAlign==ALIGNMENT_EVIL)
   {
    SendMessageToPC(oPC,"The water causes agonizing pain! You spit it out quickly.");
    GiveXPToCreature(oPC,15);
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
   }

  else
   {
    ApplyEffectToObject(DURATION_TYPE_INSTANT,eBls,oPC);
    SendMessageToPC(oPC,"You have absorbed magical energy from the water, making you more powerful.");
    GiveXPToCreature(oPC,nXP);
   }

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
