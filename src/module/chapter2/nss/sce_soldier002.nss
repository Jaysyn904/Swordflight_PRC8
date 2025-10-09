void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk >= 1)
  return;

 SetIsDestroyable(TRUE,FALSE,FALSE);
 ActionMoveAwayFromObject(oPC,TRUE,12.0);
 DestroyObject(OBJECT_SELF,3.0);
 SendMessageToPC(oPC,"You rescued a surviving scout.");
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
