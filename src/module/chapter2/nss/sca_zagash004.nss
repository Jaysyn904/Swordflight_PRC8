void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have cleared Zagash's lair of intruders.");
 GiveXPToCreature(oPC,200);
 SetLocalInt(GetModule(),"ZAGQUEST",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
