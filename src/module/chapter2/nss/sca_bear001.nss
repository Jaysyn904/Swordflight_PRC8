void main()
{
 object oPC=GetPCSpeaker();
 object oMove=GetObjectByTag("wp_mircave002");
 object oJump=GetObjectByTag("wp_mirbear001");
 object oEnc=GetObjectByTag("enc_mirgoblin601");

 ActionMoveToObject(oMove,TRUE);
 DelayCommand(3.9,ClearAllActions());
 DelayCommand(4.0,JumpToLocation(GetLocation(oJump)));
 SetEncounterActive(TRUE,oEnc);
 GiveXPToCreature(oPC,100);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
