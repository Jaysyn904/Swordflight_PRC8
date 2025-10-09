void main()
{
 object oTarget=GetFirstInPersistentObject();
 effect eHeat=EffectDamage(d4(),DAMAGE_TYPE_FIRE);
 effect eVis=EffectVisualEffect(VFX_IMP_FLAME_S);

 if (GetTag(GetArea(OBJECT_SELF)) != GetTag(GetArea(GetFirstPC())))
  return;

 while (GetIsObjectValid(oTarget))
  {
   if (GetIsPC(oTarget))
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
     AssignCommand(oTarget,SpeakString("The floor is burning hot."));
    }

   else if (GetAssociateType(oTarget) != ASSOCIATE_TYPE_NONE)
    {
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeat,oTarget);
     ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oTarget);
    }

   oTarget=GetNextInPersistentObject();
  }
}
