void main()
{
 object oPC=GetPCSpeaker();
 object oFrnd=GetObjectByTag("beldrunk002");

 GiveGoldToCreature(oPC,30);
 GiveXPToCreature(oPC,50);
 SetLocalInt(oFrnd,"PCTALK",2);
}
