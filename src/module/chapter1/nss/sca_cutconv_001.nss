void main()
{
 object oMal=GetObjectByTag("malathar001");
 object oJumppt=GetObjectByTag("malatharpt001");

 SetFacing(180.0);
 ActionPlayAnimation(ANIMATION_LOOPING_GET_MID,1.0,2.0);
 AssignCommand(oMal,JumpToObject(oJumppt));
}
