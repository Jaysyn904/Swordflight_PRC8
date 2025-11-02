//Ring of Jade: NW_IT_MRING011
void main()
{
 object oPC=GetPCSpeaker();
 int nLevel=GetHitDice(oPC);
 int nRnd=Random(6)+1;
 int nXP=(200/nLevel)+20+d6();

 CreateItemOnObject("nw_it_mring011",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
}
