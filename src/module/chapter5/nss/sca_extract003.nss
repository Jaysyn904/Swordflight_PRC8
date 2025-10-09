//Acid Bomb: x2_it_acidbomb
void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nRnd=Random(3)+1;

 CreateItemOnObject("x2_it_acidbomb",oPC);
 GiveXPToCreature(oPC,80);
 SetLocalInt(OBJECT_SELF,"PCTALK",nCount+1);
}
