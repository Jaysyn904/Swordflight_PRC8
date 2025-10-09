void main()
{
 object oDoor=GetObjectByTag("dr_behold002");
 object oJump=GetObjectByTag("wp_schnabar001");
 location lJump=GetLocation(oJump);

 ActionMoveToObject(oDoor);
 DelayCommand(5.0,ClearAllActions());
 DelayCommand(5.1,JumpToLocation(lJump));
}
