void main()
{
 object oPC=GetPCSpeaker();
 int nTry=GetLocalInt(OBJECT_SELF,"ATTEMPTS");
 int nXP=100-(nTry*25);
 effect eDark=ExtraordinaryEffect(EffectVisualEffect(VFX_DUR_DARKNESS));

 if (nXP < 0)
  nXP=0;

 ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eDark,oPC,300.0);
 GiveXPToCreature(oPC,nXP);

 //effect eBlind=ExtraordinaryEffect(EffectBlindness());
 //ApplyEffectToObject(DURATION_TYPE_PERMANENT,eBlind,oPC);
 //FadeToBlack(oPC);
}
