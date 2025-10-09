void ActionCreate(string sCreature, location lLoc)
{
 object oCritter=CreateObject(OBJECT_TYPE_CREATURE, sCreature, lLoc);
}

void main()
{
 object oPC=GetPCSpeaker();
 location lSpwn=GetLocation(GetObjectByTag("wp_gateb006"));

 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 DelayCommand(4.0,ActionCreate("beetlestag004",lSpwn));
 DelayCommand(4.0,SendMessageToPC(oPC,"You have seen evidence that Quintob's trouble is genuine."));
 DelayCommand(4.0,GiveXPToCreature(oPC,5));
}
