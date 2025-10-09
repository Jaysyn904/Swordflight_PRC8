void main()
{
 object oPC=GetPCSpeaker();
 int nAlign=GetGoodEvilValue(oPC);
 int nXP=75;
 effect eVis=EffectVisualEffect(VFX_IMP_REDUCE_ABILITY_SCORE);
 effect eCurse=EffectCurse(3, 3, 0, 0, 0, 0);
 eCurse=SupernaturalEffect(eCurse);

 if (nAlign==100)
  {
   nXP=nXP+10;
  }

 AdjustAlignment(oPC,ALIGNMENT_GOOD,2);
 GiveXPToCreature(oPC,nXP);
 ApplyEffectToObject(DURATION_TYPE_PERMANENT,eCurse,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
