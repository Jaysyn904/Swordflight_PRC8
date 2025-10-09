//Special User-Defined Event Script for Fire Elemental being healed by object
void main()
{
 int nUser=GetUserDefinedEventNumber();
 object oSelf=OBJECT_SELF;
 string sTag=GetStringRight(GetTag(oSelf),3);
 object oOrb=GetNearestObjectByTag("necorb"+sTag);
 object oAux=GetNearestObjectByTag("necorb"+sTag+"_aux");
 effect eNeg=EffectBeam(VFX_BEAM_EVIL,oOrb,BODY_NODE_CHEST);
 effect eVis=EffectVisualEffect(VFX_IMP_HEALING_G);
 effect eHeal=EffectHeal(24+d6(6));

 if(nUser == EVENT_DAMAGED && GetIsObjectValid(oOrb)) // DAMAGED
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eNeg,oSelf,3.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eVis,oSelf);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHeal,oSelf);
   //AssignCommand(oAux,ActionCastSpellAtObject(SPELL_NEGATIVE_ENERGY_RAY,oSelf,METAMAGIC_NONE,TRUE));
   SpeakString("Negative energy flows from the orb to this undead guardian, whose wounds heal as a result.");
  }

  //else if(nUser == EVENT_HEARTBEAT ) //HEARTBEAT

  //else if(nUser == EVENT_PERCEIVE) // PERCEIVE
}
