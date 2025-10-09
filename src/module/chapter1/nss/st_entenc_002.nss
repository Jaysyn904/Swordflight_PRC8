void main()
{
 object oPC=GetEnteringObject();


 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("As you approach this pool of filthy, stagnant water, an elemental creature rises out of it.",oPC);
  }
}
