void RemoveWaterEffects(object oTarget)
 {
  effect eRemove=GetFirstEffect(oTarget);

  while (GetIsEffectValid(eRemove))
   {
    if (GetEffectType(eRemove) == EFFECT_TYPE_ABILITY_DECREASE ||
        GetEffectType(eRemove) == EFFECT_TYPE_ATTACK_DECREASE ||
        GetEffectType(eRemove) == EFFECT_TYPE_MOVEMENT_SPEED_DECREASE ||
        GetEffectType(eRemove) == EFFECT_TYPE_DAMAGE_IMMUNITY_INCREASE ||
        GetEffectType(eRemove) == EFFECT_TYPE_VISUALEFFECT
        )

       {
        RemoveEffect(oTarget,eRemove);
       }

    eRemove=GetNextEffect(oTarget);
   }

  SetLocalInt(oTarget,"UNDERWATER",FALSE);
 }

void main()
{
 object oPC=GetPCSpeaker();
 object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oComp=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);
 object oJump=GetObjectByTag("wp_sunkruin002");

 RemoveWaterEffects(oPC);
 RemoveWaterEffects(oFam);
 RemoveWaterEffects(oComp);
 RemoveWaterEffects(oSummon);
 RemoveWaterEffects(oHenchA);
 RemoveWaterEffects(oHenchB);
 SetLocalInt(OBJECT_SELF,"ACTIVE",0);
 SetLocalInt(oPC,"ACTIVEMAGIC",0);
 AssignCommand(oPC,JumpToObject(oJump));
}
