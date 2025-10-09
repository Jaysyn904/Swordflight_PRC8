void main()
{
 object oPC=GetPCSpeaker();
 object oMove;
 object oSemu=OBJECT_SELF;
 int nQuest=GetLocalInt(GetModule(),"DRAGONQUEST");

 if (d2()==2)
  oMove=GetObjectByTag("wp_dragong007");

 else
  oMove=GetObjectByTag("wp_dragong008");

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 AssignCommand(oPC,ActionAttack(oSemu));
 ActionMoveToObject(oMove,TRUE);
 DestroyObject(oSemu,5.0);
 SendMessageToPC(oPC,"You attempt to attack him, but Semu runs off too quickly.");

 if (nQuest < 1)
  SetLocalInt(GetModule(),"DRAGONQUEST",1);
}
