//For reference:
//NW_IT_MPOTION002: Cure Serious Wounds
//NW_IT_MPOTION005: Barkskin
void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_dryad");

 GiveXPToCreature(oPC,nXP/2);
 CreateItemOnObject("nw_it_mpotion002",oPC,2);
 CreateItemOnObject("nw_it_mpotion005",oPC,2);

 SetLocalInt(GetModule(),"DRYADQUEST",2);
}
