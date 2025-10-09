void main()
{
 object oPC=GetPCSpeaker();
 object oNote=GetObjectByTag("wp_seabesast001");
 int nXP=16+d4();

 GiveXPToCreature(oPC,nXP);
 SetMapPinEnabled(oNote,1);
}
