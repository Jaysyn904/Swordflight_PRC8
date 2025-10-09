void main()
{
 object oPC=GetFirstPC();
 object oMove=GetObjectByTag("wp_easttrans004");
 int nLevel=GetHitDice(oPC);
 int nBonus=2000/nLevel;

 SendMessageToPC(oPC,"With this goblin spreading the word about your prowess, you can expect the roads to be less troubled by humanoid raiders than would otherwise be the case.");
 GiveXPToCreature(oPC,750+nBonus+d4(25));
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 SetLocalInt(GetModule(),"RAIDLESS",1);
 ActionMoveToObject(oMove,TRUE);
 DestroyObject(OBJECT_SELF,4.0);
}
