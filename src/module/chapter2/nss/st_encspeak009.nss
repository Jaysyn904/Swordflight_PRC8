void main()
{
 object oPC=GetEnteringObject();

 if (GetIsPC(oPC) && GetEncounterActive(OBJECT_SELF))
  {
   FloatingTextStringOnCreature("Fire Elementals emerge out of the portal and attack.",oPC);
  }
}
