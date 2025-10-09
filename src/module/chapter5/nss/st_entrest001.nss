void main()
{
object oPC=GetEnteringObject();

if (GetIsPC(oPC) && !GetIsPossessedFamiliar(oPC))
 {
  SetLocalInt(GetModule(),"RESTYES",TRUE);
  //FloatingTextStringOnCreature("Entering Designated Rest Area",oPC);
 }
}
