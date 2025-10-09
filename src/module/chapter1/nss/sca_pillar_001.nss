void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,20);
 PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(OBJECT_SELF,"SET",TRUE);
}
