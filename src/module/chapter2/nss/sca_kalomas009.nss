void main()
{
 object oPC=GetPCSpeaker();
 object oAzg=GetObjectByTag("azghulkar001");

 AssignCommand(oAzg,ActionCastFakeSpellAtObject(SPELL_FIREBALL,oPC));
}
