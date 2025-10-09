void main()
{
 object oChest=OBJECT_SELF;
 object oSchnel=GetObjectByTag("schnella001");

 AssignCommand(oSchnel,ActionCastSpellAtObject(SPELL_MELFS_ACID_ARROW,oChest));
 SetLocked(oChest,FALSE);
 PlaySound("gui_picklockopen");
 SpeakString("The chest is unlocked by this spell.");
}
