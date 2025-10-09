void main()
{
 object oPC=GetPCSpeaker();
 object oMove=GetObjectByTag("wp_knm002");
 object oJump=GetObjectByTag("wp_knm003");
 object oClav=GetObjectByTag("derlson001");
 object oKyra=GetObjectByTag("kenemen002");

 SendMessageToPC(oPC,"You have finally located Ben Kenemen.");
 GiveXPToCreature(oPC,25);
 ActionMoveToObject(oMove);
 DelayCommand(5.0,ActionJumpToLocation(GetLocation(oJump)));
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalInt(oClav,"PCTALK",0);
 SetLocalInt(oKyra,"PCTALK",2);
}
