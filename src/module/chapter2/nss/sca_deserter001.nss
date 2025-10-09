void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;
 object oMove=GetObjectByTag("wp_mirdeserter001");

 SetLocalInt(oSelf,"PCTALK",2);
 ActionMoveAwayFromObject(oPC,TRUE,8.0);
 DelayCommand(3.0,JumpToLocation(GetLocation(oMove)));
}
