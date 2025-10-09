void main()
{
 object oPC=GetFirstPC();
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");
 object oRally;
 int nRnd=Random(5)+1;
 string sRnd=IntToString(nRnd);

 if (nTalk >= 1)
  return;

 oRally=GetObjectByTag("wp_mirrallypt00"+sRnd);
 ActionMoveAwayFromObject(oPC,TRUE,8.0);
 DelayCommand(3.0,JumpToLocation(GetLocation(oRally)));
 SendMessageToPC(oPC,"You have found a survivor.");
 GiveXPToCreature(oPC,15);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
