void main()
{
 object oRun=GetNearestObjectByTag("wp_leavept001");
 location lJump=GetLocation(GetObjectByTag("wp_dumppt001"));

 ActionMoveToObject(oRun,TRUE);
 ActionJumpToLocation(lJump);
}
