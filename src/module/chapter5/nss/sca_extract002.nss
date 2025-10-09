//Acid Flask: X1_WMGRENADE001
void main()
{
 object oPC=GetPCSpeaker();
 int nCount=GetLocalInt(OBJECT_SELF,"PCTALK");
 int nRnd=Random(3)+1;

 CreateItemOnObject("x1_wmgrenade001",oPC,4+nRnd);
 GiveXPToCreature(oPC,40);
 SetLocalInt(OBJECT_SELF,"PCTALK",nCount+1);
}
