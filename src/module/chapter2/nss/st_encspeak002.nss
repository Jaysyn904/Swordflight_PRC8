void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   DelayCommand(1.0,FloatingTextStringOnCreature("Some imps fly out of hiding in the shadows of the ceiling.",oPC));
  }
}
