//Awards XP for success at skill check, and sets conversation variable.
void main()
{
 object oPC=GetPCSpeaker();

 GiveXPToCreature(oPC,20);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
