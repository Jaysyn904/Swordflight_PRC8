void main()
{
 object oServant=GetObjectByTag("zekarservant101");
 object oDoor=GetObjectByTag("dr_zekar101");
 object oJump=GetObjectByTag("wp_servantjump001");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 SetLocked(oDoor,FALSE);
 AssignCommand(oServant,ActionMoveToObject(oDoor));
 AssignCommand(oServant,ActionOpenDoor(oDoor));
 DelayCommand(7.0,AssignCommand(oServant,JumpToObject(oJump)));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
