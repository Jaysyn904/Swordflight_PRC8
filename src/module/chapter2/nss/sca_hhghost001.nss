void main()
{
 object oSelf=OBJECT_SELF;
 object oJump=GetObjectByTag("wp_hhghost001");

 SetLocalInt(oSelf,"PCTALK",1);
 DelayCommand(0.5,JumpToObject(oJump));
}
