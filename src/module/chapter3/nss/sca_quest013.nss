void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 object oZar=GetObjectByTag("zarala001");
 int nZarinfluence=GetLocalInt(GetModule(),"ZARINFLUENCE");
 int nNierva=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_dark");

 //Note if PC had Nierva as a henchman and carried her side-quest to completion
 if (nNierva==11)
  {
   SetCampaignInt("SwordflightDB","HENCHNIERVA",1,oPC);
  }

  //Export Zarala
  SetCampaignInt("SwordflightDB","ZARINFLUENCE1",nZarinfluence,oPC);
  SetCampaignInt("SwordflightDB","ZARSTORE",3,oPC);
  StoreCampaignObject("SwordflightDB","HENCHZAR",oZar,oPC);

 ExportSingleCharacter(oPC);
}
