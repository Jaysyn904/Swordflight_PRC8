void main()
{
 object oPC=GetPCSpeaker();
 object oSentry=OBJECT_SELF;

 AssignCommand(oPC,ActionPlayAnimation(ANIMATION_FIREFORGET_VICTORY3,1.0,3.0));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oSentry);
 GiveXPToCreature(oPC,15);
}
