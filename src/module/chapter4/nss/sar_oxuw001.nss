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
        if (GetEffectCreator(eRemove)==OBJECT_SELF) //Add this check so same effect from other sources not removed?
          RemoveEffect(oTarget,eRemove);
       }

    eRemove=GetNextEffect(oTarget);
   }

  SetLocalInt(oTarget,"UNDERWATER",FALSE);
 }

void main()
{
 object oExit=GetExitingObject();
 //object oArea=GetObjectByTag("ar_aboleth006");
 /*object oFam=GetAssociate(ASSOCIATE_TYPE_FAMILIAR,oPC);
 object oComp=GetAssociate(ASSOCIATE_TYPE_ANIMALCOMPANION,oPC);
 object oSummon=GetAssociate(ASSOCIATE_TYPE_SUMMONED,oPC);
 object oHenchA=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,1);
 object oHenchB=GetAssociate(ASSOCIATE_TYPE_HENCHMAN,oPC,2);*/

 RemoveWaterEffects(oExit);

 if (GetIsPC(oExit) || GetAssociateType(oExit) != ASSOCIATE_TYPE_NONE)
  {
   SetLocalInt(oExit,"TIMECOUNT",0);
  }
}
