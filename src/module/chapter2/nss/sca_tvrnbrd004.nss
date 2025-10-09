void main()
{
 object oPC=GetPCSpeaker();
 int nRwrd=225;

 GiveXPToCreature(oPC,nRwrd);
 GiveGoldToCreature(oPC,nRwrd);
 SetLocalInt(OBJECT_SELF,"TAVERNBARD",0);
}
