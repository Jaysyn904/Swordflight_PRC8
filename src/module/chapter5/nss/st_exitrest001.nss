void main()
{
 object oPC=GetExitingObject();

 if (GetIsPC(oPC))
 {
  SetLocalInt(GetModule(),"RESTYES",FALSE);
  //FloatingTextStringOnCreature("Leaving Designated Rest Area",oPC);
 }
}
