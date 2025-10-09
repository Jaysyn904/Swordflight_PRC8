void main()
{
 object oPC=GetExitingObject();

 if (GetIsPC(oPC))
 {
  SetLocalInt(GetModule(),"RESTYES",0);
  //FloatingTextStringOnCreature("Leaving Designated Rest Area",oPC);
 }
}
