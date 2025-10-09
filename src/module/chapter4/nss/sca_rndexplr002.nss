void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 string sTag=GetLocalString(oMod,"RNDRETURN");
 object oJump=GetObjectByTag(sTag);

 AssignCommand(oPC,JumpToObject(oJump));
 DelayCommand(3.0,FloatingTextStringOnCreature("You return to the point from which you began exploring.",oPC));
}
