void main()
{
 object oPC=GetPCSpeaker();
 object oStain=GetObjectByTag("pl_altarstain101");

 DestroyObject(oStain);
 GiveXPToCreature(oPC,50);
}
