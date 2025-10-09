void main()
{
 object oPC=GetPCSpeaker();
 //string sDoor=GetLocalString(OBJECT_SELF,"MYDOOR");
 //object oDoor=GetNearestObjectByTag(sDoor);
 effect eHit=EffectDamage(30+d6(3));
 int nSpecial=GetLocalInt(OBJECT_SELF,"SPECIALMODIFIER");
 effect eVis=EffectVisualEffect(VFX_IMP_HEAD_MIND);

 ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oPC);
 ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);

 if (nSpecial > 0)
  {
   SetLocalInt(OBJECT_SELF,"SPECIALMODIFIER",nSpecial-1);
  }
}
