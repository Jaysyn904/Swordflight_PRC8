void main()
{
 object oPC=GetPCSpeaker();

 SendMessageToPC(oPC,"You have discovered why this ogre was petrified.");
 GiveXPToCreature(oPC,75);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
