void main()
{
 object oPC=GetPCSpeaker();
 object oZar=GetObjectByTag("zarala001");

 CreateItemOnObject("zefadpkg001",oZar);
 SendMessageToPC(oPC,"You found something that may prove useful.");
 GiveXPToCreature(oPC,100);
}
