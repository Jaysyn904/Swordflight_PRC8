void main()
{
 object oPC=GetPCSpeaker();
 int nXP=GetJournalQuestExperience("j_deva");
 int nTalk=GetLocalInt(OBJECT_SELF,"PCTALK");

 if (nTalk < 1)
  SetLocalInt(OBJECT_SELF,"PCTALK",1);

 CreateItemOnObject("nw_it_mpotion012",oPC,3);
 CreateItemOnObject("nw_it_spdvscr701",oPC);
 CreateItemOnObject("nw_it_spdvscr702",oPC);
 CreateItemOnObject("x2_it_spdvscr801",oPC);
 GiveXPToCreature(oPC,nXP);
 SetLocalInt(GetModule(),"TELUMAR",3);
}
