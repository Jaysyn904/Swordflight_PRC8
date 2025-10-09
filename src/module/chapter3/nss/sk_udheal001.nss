//Special User-Defined Event Script for Fire Elemental being healed by object
void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 string sTag=GetStringRight(GetTag(oSelf),3);
 object oAux=GetNearestObjectByTag("pl_llfire"+sTag+"_aux");
 object oHealer=GetNearestObjectByTag("pl_llfire"+sTag);
 effect eFlame=EffectBeam(VFX_BEAM_FIRE,oHealer,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eHeal=EffectHeal(24+d6(6));

 if(nUser == EVENT_DAMAGED && GetIsObjectValid(oHealer)) // DAMAGED
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eFlame,oSelf,3.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf);
   SpeakString("Flames shoot from the metal band to this elemental, and appear to heal its wounds. It is doubtful you will be able to kill the creature so long as the magical band remains intact.");
   /*AssignCommand(oAux,
    ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oGuard,METAMAGIC_NONE,TRUE));
   SpeakString("The orb glows more brightly as the guard's wounds heal. He must be drawing power from it.");*/
  }

  //else if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT

  //else if(nUser == EVENT_PERCEIVE) // PERCEIVE
}
