void main()
{
 object oDoor=GetObjectByTag("dr_khachar001");
 object oJump=GetObjectByTag("wp_khachar001");
 object oTrigger=GetObjectByTag("tg_khachar001");
 location lJump=GetLocation(oJump);

 DestroyObject(oTrigger);
 ActionMoveToObject(oDoor);
 ActionUnlockObject(oDoor);
 ActionOpenDoor(oDoor);
 ActionJumpToLocation(lJump);
}
