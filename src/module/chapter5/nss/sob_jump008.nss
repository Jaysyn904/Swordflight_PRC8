void main()
{
 object oWolf=GetObjectByTag("werewolf101");
 int nFollow=GetLocalInt(oWolf,"FOLLOW");
 object oJump=GetObjectByTag("wp_drdquest006");

 if (nFollow > 0 && !GetIsDead(oWolf))
  {
   SetLocalInt(oWolf,"FOLLOW",0);
   AssignCommand(oWolf,ClearAllActions());
   AssignCommand(oWolf,JumpToObject(oJump));
  }

 ExecuteScript("nw_g0_transition",OBJECT_SELF);
}
