void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("Wyverns descend on you out of the sky.",oPC);
  }
}
