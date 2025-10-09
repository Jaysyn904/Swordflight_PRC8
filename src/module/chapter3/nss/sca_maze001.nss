void main()
{
 object oPC=GetPCSpeaker();
 object oCircle=GetNearestObjectByTag("pl_mazecircle001");

 AssignCommand(oCircle,ActionPlayAnimation(ANIMATION_PLACEABLE_ACTIVATE));
 GiveXPToCreature(oPC,25);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
