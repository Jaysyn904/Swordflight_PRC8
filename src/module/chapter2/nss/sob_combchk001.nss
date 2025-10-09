//Prevents PC from going through certain transition while in combat.
void main()
{
 object oPC=GetClickingObject();

 if (GetIsInCombat(oPC))
  FloatingTextStringOnCreature("You should not leave before resolving the fight you are in.",oPC);

 else
  ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
