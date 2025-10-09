void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dghost");
 int nReward=(nXP/8)+d12();
 string sGemA="nw_it_gem00"+IntToString(Random(4)+1);
 string sGemB="nw_it_gem00"+IntToString(Random(2)+7);
 string sGemC="nw_it_gem0"+IntToString(Random(2)+10);
 string sGemD="nw_it_gem0"+IntToString(Random(3)+13);
 int nRnd=d2();

 AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
 GiveXPToCreature(oPC,nReward);
 SetLocalInt(OBJECT_SELF,"PCTALK",2);

 switch(nRnd)
  {
   case 1:
   CreateItemOnObject(sGemA,oPC);
   CreateItemOnObject(sGemC,oPC);
   break;

   case 2:
   CreateItemOnObject(sGemB,oPC);
   CreateItemOnObject(sGemD,oPC);
   break;
  }
}
