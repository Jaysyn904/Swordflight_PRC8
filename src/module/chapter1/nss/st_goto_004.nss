void main()
{
 object oPC=GetClickingObject();

 if (GetLocalInt(GetModule(),"ZARALA")==0 && GetLocalInt(GetModule(),"ZARPLOT") < 4)
  {
   FloatingTextStringOnCreature("You need to rescue the bandits' prisoners in a timely fashion.",oPC);
   DelayCommand(1.0,FloatingTextStringOnCreature("You should not wander off until you have done so.",oPC));
  }

 else
 {
  AssignCommand(oPC,JumpToLocation(GetLocation(GetObjectByTag("banditpoint002"))));
 }
}
