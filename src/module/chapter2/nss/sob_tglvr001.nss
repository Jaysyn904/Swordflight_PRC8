void main()
{
 object oPC=GetLastUsedBy();
 object oGolem=GetObjectByTag("tggolem001");
 int nDone=GetLocalInt(OBJECT_SELF,"ONCEDONE");
 int nHit=GetCurrentHitPoints(oGolem);
 effect eHit=EffectDamage(nHit);

 if (nDone==TRUE)
  SpeakString("There is no need to do anyting further with this.");

 if (!GetIsObjectValid(oGolem) || GetIsDead(oGolem))
  SpeakString("The golem has already been stopped.");

 else
  {
   ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE);
   ApplyEffectToObject(DURATION_TYPE_INSTANT,eHit,oGolem);
   SpeakString("You have stopped the golem!");
   GiveXPToCreature(oPC,300);
   SetLocalInt(OBJECT_SELF,"ONCEDONE",TRUE);
   ActionPlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
  }
}
