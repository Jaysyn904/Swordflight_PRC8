void main()
{
 object oPC=GetPCSpeaker();
 object oSelf=OBJECT_SELF;

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 ActionMoveAwayFromObject(oPC,TRUE,50.0);
 DestroyObject(oSelf,6.0);
}
