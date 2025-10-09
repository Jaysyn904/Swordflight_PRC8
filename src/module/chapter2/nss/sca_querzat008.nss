void main()
{
 object oPC=GetPCSpeaker();
 object oMove=GetObjectByTag("wp_qrztrun001");

 ActionMoveToObject(oMove,TRUE);
 DelayCommand(4.5,DestroyObject(OBJECT_SELF));
}
