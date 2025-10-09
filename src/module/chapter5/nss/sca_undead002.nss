void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"The undead drowned corpse swims off.");
 GiveXPToCreature(oPC,50);
 DestroyObject(OBJECT_SELF,3.0);
}
