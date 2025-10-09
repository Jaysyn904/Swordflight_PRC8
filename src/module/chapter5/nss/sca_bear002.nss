void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You kept this bear alive.");
 GiveXPToCreature(oPC,100);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 ActionMoveAwayFromObject(oPC,TRUE);
 DestroyObject(OBJECT_SELF,5.0);
}
