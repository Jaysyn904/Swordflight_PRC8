void main()
{
 object oPC=GetEnteringObject();


 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("A mass of sinister-looking creatures flies out of the darkness of the chasm and attacks.",oPC);
  }
}
