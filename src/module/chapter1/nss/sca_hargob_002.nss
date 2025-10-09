void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 AssignCommand(oPC,ActionAttack(oSelf,TRUE));
 ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDeath(),oSelf);
 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
}
