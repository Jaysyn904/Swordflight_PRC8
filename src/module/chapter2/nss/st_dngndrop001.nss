void main()
{
 object oPC=GetEnteringObject();
 object oDrop=GetObjectByTag("wp_dngndrop001");
 int nDex=GetAbilityModifier(ABILITY_DEXTERITY,oPC);

 int nDamage;
 effect eFall=EffectDamage(nDamage,DAMAGE_TYPE_BLUDGEONING);

 if (!GetIsPC(oPC))
  return;

 FloatingTextStringOnCreature("You suddenly find yourself falling...",oPC);
 AssignCommand(oPC,JumpToObject(oDrop));
 AddJournalQuestEntry("j_sewergold",3,oPC);
 DelayCommand(3.0,FloatingTextStringOnCreature("You plunge through the floor, which was apparently an illusion, and find yourself here.",oPC));

 if (d20()+nDex >= 20)
  {
   SendMessageToPC(oPC,"[Dexterity-Success] You acrobatically twist around, landing in a way that minimizes injury.");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d6(),DAMAGE_TYPE_BLUDGEONING),oPC);
  }

 else
  {
   SendMessageToPC(oPC,"[Dexterity-Failure] You fall clumsily, injuring yourself.");
   ApplyEffectToObject(DURATION_TYPE_INSTANT,EffectDamage(d6(3),DAMAGE_TYPE_BLUDGEONING),oPC);
  }
}
