void main()
{
object oPC=GetEnteringObject();

if (GetIsPC(oPC) && !GetIsPossessedFamiliar(oPC))
 {
  SetLocalInt(GetModule(),"RESTYES",1);
  //FloatingTextStringOnCreature("Entering Designated Rest Area",oPC);
 }
}
