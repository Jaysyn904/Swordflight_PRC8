void main()
{
 object oDoor=GetObjectByTag("dr_ship201");
 object oJump=GetObjectByTag("wp_namalpoint001");

 SetLocked(oDoor,FALSE);
 ActionMoveToObject(oDoor);
 ActionOpenDoor(oDoor);
 //ActionJumpToObject(oDoor);
 DelayCommand(3.0,ClearAllActions());
 DelayCommand(3.1,JumpToObject(oJump));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
