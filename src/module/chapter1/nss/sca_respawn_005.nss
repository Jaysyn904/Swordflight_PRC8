void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have learned more about your mysterious protectors' goals.");
 GiveXPToCreature(oPC,25);
 CreateItemOnObject("lifeorb001",oPC, 1);
 SetLocalInt(GetModule(),"ZARPLOT",3);
}
