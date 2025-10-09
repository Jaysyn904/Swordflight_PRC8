void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("You hear sounds of battle coming from the south.",oPC);
  }
}
