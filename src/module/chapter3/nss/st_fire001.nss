void main()
{
 object oEnter=GetEnteringObject();
 effect eFire=EffectDamage(d4(8),DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_S);
 vector vEnter=GetPosition(oEnter);
 float fHeight=vEnter.z;

 if (GetObjectType(oEnter)==OBJECT_TYPE_CREATURE && fHeight < -1.00)
  {
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eFire,oEnter);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oEnter);

   if (GetIsPC(oEnter))
    FloatingTextStringOnCreature("This fiery sea is burning hot.",oEnter);
  }
}
