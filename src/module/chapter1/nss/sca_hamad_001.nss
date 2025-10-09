void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 int nZarinfluence=GetLocalInt(oMod,"ZARINFLUENCE");
 int nZatbook=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zatbook");
 int nGaduish=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_gaduish");
 int nTold=GetLocalInt(oMod,"HAMADTOLD");

 //Note if PC told Hamad about his experiences on the Plane of Air
 if (nTold==TRUE)
  {
   SetCampaignInt("SwordflightDB","HAMADTOLD",1,oPC);
  }

 //Tome of Zataroth Quest:
 //Set to 1 (for good resolution of Haldin's quest) or 2 (for evil)

 if (nZatbook==7)
  {
   SetCampaignInt("SwordflightDB","ZATBOOK",1,oPC);
  }

 else if (nZatbook==6)
  {
   SetCampaignInt("SwordflightDB","ZATBOOK",2,oPC);
  }

 //Gaduish Quest:
 //Set to 1, if Gaduish survived, 2 if PC killed him, 3 if he was otherwise killed

 if (nGaduish==2)
  {
   SetCampaignInt("SwordflightDB","GADUISH",1,oPC);
  }

  else if (nGaduish==4)
  {
   SetCampaignInt("SwordflightDB","GADUISH",2,oPC);
  }

 else if (nGaduish==3)
  {
   SetCampaignInt("SwordflightDB","GADUISH",3,oPC);
  }


 SetCampaignInt("SwordflightDB","ZARINFLUENCE1",nZarinfluence,oPC);
 ExportSingleCharacter(oPC);
 //EndGame("credits");
}
