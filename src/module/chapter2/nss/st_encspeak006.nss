void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("Slimes and rats pour out of small holes in the floor.",oPC);
  }
}
