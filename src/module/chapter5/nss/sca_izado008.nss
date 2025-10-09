void main()
{
 object oMoveA=GetObjectByTag("wp_nashkel003");
 object oMoveB=GetObjectByTag("wp_henchmerc002");
 location lMoveB=GetLocation(oMoveB);
 object oNote=GetObjectByTag("wp_izado001");

 SetMapPinEnabled(oNote,0);
 ActionMoveToObject(oMoveA,TRUE);
 DelayCommand(10.0,ClearAllActions());
 DelayCommand(10.1,JumpToLocation(lMoveB));
 SetLocalFloat(GetModule(),"MAINQUEST",2.3);
 SetLocalInt(OBJECT_SELF,"PCTALK",3);
}
