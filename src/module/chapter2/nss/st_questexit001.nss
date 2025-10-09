void main()
{
 object oPC=GetExitingObject();
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");
 object oJump=GetObjectByTag("wp_zarpt001");

 if (!GetIsPC(oPC))
  return;

 if (nQuest==5)
  {
   AssignCommand(oPC,ClearAllActions());
   AssignCommand(oPC,JumpToObject(oJump));
   FloatingTextStringOnCreature("You should not leave the main hall at this time.",oPC);
  }
}
