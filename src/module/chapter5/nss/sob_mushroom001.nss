void main()
{
 object oPC=GetLastUsedBy();
 int nType=GetLocalInt(OBJECT_SELF,"SHROOMTYPE");
 effect eImmA=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_DEATH));
 effect eImmB=SupernaturalEffect(EffectImmunity(IMMUNITY_TYPE_MIND_SPELLS));
 effect eRegn=SupernaturalEffect(EffectRegenerate(2,6.0));
 int nRnd=Random(180)+1;
 float fRnd=IntToFloat(nRnd);
 float fTime=270.0+fRnd;
 effect eVisA=EffectVisualEffect(VFX_IMP_DISPEL);
 effect eVisB=EffectVisualEffect(VFX_IMP_MAGBLUE);
 int nRndHit=d8(8);
 effect eHit=EffectDamage(16+nRndHit);
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nLevel=GetHitDice(oPC);
 int nPen=d2(nLevel);
 int nXP=GetXP(oPC);
 int nRwrd=15+d10();

 if (!GetIsPC(oPC))
  return;

 if (nDone==TRUE)
  {
   SpeakString("The energies contained within this mushroom have been expended. It does nothing further.");
  }

 else if (nType==1)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmA,oPC,fTime);
   SetXP(oPC,nXP-nPen);
   SpeakString("You absorb some of the magic contained in this odd mushroom. It provides you with undispellable but temporary immunity to death magic, though it also seems to have sapped a little bit of your life force.");
  }

 else if (nType==2)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eImmB,oPC,fTime);
   SetXP(oPC,nXP-nPen);
   SpeakString("You absorb some of the magic contained in this odd mushroom. It provides you with undispellable but temporary immunity to mind affecting spells, though it also seems to have sapped a little bit of your life force.");
  }

 else if (nType==3)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisA,oPC);
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eRegn,oPC,fTime);
   SetXP(oPC,nXP-nPen);
   SpeakString("You absorb some of the magic contained in this odd mushroom. It provides you with undispellable but temporary regeneration, though it also seems to have sapped a little bit of your life force.");
  }

 else
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVisB,oPC);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   GiveXPToCreature(oPC,nRwrd);
   SpeakString("As you approach this mushroom, the magical energies it contains are released in a damaging blast.");
  }

 SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
}
