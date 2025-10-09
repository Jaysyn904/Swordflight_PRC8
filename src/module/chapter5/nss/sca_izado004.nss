void main()
{
 object oPC=GetPCSpeaker();
 int nGold=GetGold(oPC);
 object oVit=GetObjectByTag("vitiare001");

 SetLocalInt(GetModule(),"GOLDLOSS",nGold);
 TakeGoldFromCreature(nGold,oPC,TRUE);
 SetActionMode(oVit,ACTION_MODE_STEALTH,TRUE);
 AssignCommand(oVit,ActionMoveAwayFromObject(oPC,TRUE,15.0));
 DestroyObject(oVit,7.5);
 SetLocalInt(OBJECT_SELF,"INITIALCONV",3);
}
