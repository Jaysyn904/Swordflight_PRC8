void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 object oZar=GetObjectByTag("zarala001");
 int nZarinfluence=GetLocalInt(GetModule(),"ZARINFLUENCE");
 object oGar=GetObjectByTag("garad001");
 object oChel=GetObjectByTag("chelys001");
 object oKorz=GetObjectByTag("korzob001");
 object oBfoot=GetObjectByTag("broadfoot002");
 int nHench=GetLocalInt(GetModule(),"HENCHMAN3");
 int nDrac=GetLocalInt(GetModule(),"DRAGONQUEST");
 int nGund=GetLocalInt(GetModule(),"GUNDQUEST");
 int nVitQuest=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_vitiare");

  //Export Zarala
  SetCampaignInt("SwordflightDB","ZARINFLUENCE1",nZarinfluence,oPC);
  SetCampaignInt("SwordflightDB","ZARSTORE",5,oPC);
  StoreCampaignObject("SwordflightDB","HENCHZAR",oZar,oPC);

  //Export other henchmen
  SetCampaignInt("SwordflightDB","GARSTORE",5,oPC);
  StoreCampaignObject("SwordflightDB","HENCHGAR",oGar,oPC);

  SetCampaignInt("SwordflightDB","HENCHMAN3",nHench,oPC);

  if (nHench==1)
   StoreCampaignObject("SwordflightDB","HENCH3STORE",oChel,oPC);

  if (nHench==2)
   StoreCampaignObject("SwordflightDB","HENCH3STORE",oKorz,oPC);

  if (nHench==3)
   StoreCampaignObject("SwordflightDB","HENCH3STORE",oBfoot,oPC);

  //Vitiare Quest
  if (nVitQuest < 7)
   SetCampaignInt("SwordflightDB","VITIARE",2,oPC);

  else
   SetCampaignInt("SwordflightDB","VITIARE",1,oPC);

  //Other Stuff
  SetCampaignInt("SwordflightDB","DRAGONQUEST",nDrac,oPC);
  SetCampaignInt("SwordflightDB","GUNDQUEST",nGund,oPC);
  ExportSingleCharacter(oPC);
}
