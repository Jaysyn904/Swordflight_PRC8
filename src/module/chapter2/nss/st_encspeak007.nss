void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("Water Elementals emerge out of the portal and attack.",oPC);
  }
}
