//Lesser XP Reward for successful skill check.
//usually used when PC has multiple chances for success
void main()
{
 object oPC=GetPCSpeaker();
 GiveXPToCreature(oPC,5);
}
