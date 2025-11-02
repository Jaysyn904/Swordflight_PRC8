void main()
{
 object oPC=GetLastUsedBy();
 object oPower=GetObjectByTag("pl_powerup001");
 int nCount=GetLocalInt(oPower,"ORBCOUNT");
 int nXP=nCount*4000;
 effect eBeam=EffectBeam(VFX_BEAM_ODD,oPower,BODY_NODE_CHEST);
 effect eHit=EffectVisualEffect(VFX_IMP_HOLY_AID);

 if (!GetIsPC(oPC))
  return;

 ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);

 if (nCount > 0)
  {
   ApplyEffectToObject(DURATION_TYPE_TEMPORARY,eBeam,oPC,2.0);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oPC);
   GiveXPToCreature(oPC,nXP);
   SetLocalInt(oPower,"ORBCOUNT",0);
   SpeakString("Some sort of energy flows from the pedestal into you. You feel that it has somehow made you more powerful.");
   AddJournalQuestEntry("j_xerx",3,oPC);
  }

 else
  SpeakString("Operating the lever does nothing. Likely something needs to be done with the nearby pedestal first.");

 ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
}
