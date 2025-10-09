void main()
{
 object oPC=GetClickingObject();
 object oAsn=GetObjectByTag("assassin101");

 if (!GetIsPC(oPC))
  return;

 if (GetIsObjectValid(oAsn) && !GetIsDead(oAsn))
  {
   FloatingTextStringOnCreature("You should deal with the gate guard before entering here.",oPC);
  }

 else if (GetIsPC(oPC))
  {
   ExecuteScript("nw_g0_transition",OBJECT_SELF);
  }
}
