void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have found some information.");
 GiveXPToCreature(oPC,50);
 SetLocalInt(GetModule(),"MMORCQUEST",1);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
