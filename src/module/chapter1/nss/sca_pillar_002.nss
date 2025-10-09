void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,30);
 PlayAnimation(ANIMATION_PLACEABLE_DEACTIVATE);
 SetLocalInt(OBJECT_SELF,"SET",TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);
}
