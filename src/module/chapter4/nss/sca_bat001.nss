//Especailly valuable gems: 005, 012, 009, 006, 008*, 010* (*Sapphire & Topaz)
void main()
{
 object oPC=GetPCSpeaker();
 string sGemA="nw_it_gem00"+IntToString(Random(4)+1); //Gems 001-004
 string sGemB="nw_it_gem0"+IntToString(Random(3)+13); //Gems 013-015
 string sGemC;
 int nRndA=Random(2);
 object oArea=GetArea(OBJECT_SELF);

 if (nRndA==0)
  sGemC="nw_it_gem007";

 else
  sGemC="nw_it_gem011";


 GiveXPToCreature(oPC,d4()+5);
 CreateItemOnObject(sGemA,oPC,d3());
 CreateItemOnObject(sGemB,oPC,d3());
 CreateItemOnObject(sGemC,oPC,d2());
 SetLocalInt(oArea,"BATREWARDDONE",TRUE);
}
