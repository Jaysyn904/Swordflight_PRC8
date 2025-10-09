void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have saved this kobold from his petrified state.");
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
