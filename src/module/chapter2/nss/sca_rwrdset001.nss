void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,40);
 SetLocalInt(OBJECT_SELF,"QUEST",1);
}
