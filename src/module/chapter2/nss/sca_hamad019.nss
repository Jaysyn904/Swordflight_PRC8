void main()
{
 object oPC=GetPCSpeaker();
 location lJump=GetLocation(GetObjectByTag("wp_hamadpt002"));

 ActionMoveAwayFromObject(oPC,TRUE);
 DelayCommand(3.0,JumpToLocation(lJump));
}
