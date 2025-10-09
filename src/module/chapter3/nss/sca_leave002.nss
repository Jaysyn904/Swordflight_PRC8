void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");

 SetLocalInt(OBJECT_SELF,"PCTALK",nCount+1);
 ActionMoveAwayFromObject(oPC,TRUE,15.0);
 DestroyObject(OBJECT_SELF,5.0);
}
