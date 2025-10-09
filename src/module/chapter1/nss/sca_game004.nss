void main()
{
 GiveXPToCreature(GetPCSpeaker(),50);
 AssignCommand(OBJECT_SELF,ActionMoveToObject(GetObjectByTag("WP_Bouncer02_01"),TRUE));
}
