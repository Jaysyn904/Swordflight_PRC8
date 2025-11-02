void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 object oZar=GetObjectByTag("zarala001");
 int nZarinfluence=GetLocalInt(GetModule(),"ZARINFLUENCE");
 int nSchnella=GetLocalInt(oMod,"SCHNELLAHIRE");

 //Note if PC had Schnella as a henchman
 if (nSchnella==TRUE)
  {
   SetCampaignInt("SwordflightDB","HENCHSCHNELLA",1,oPC);
  }

  //Export Zarala
  SetCampaignInt("SwordflightDB","ZARINFLUENCE1",nZarinfluence,oPC);
  SetCampaignInt("SwordflightDB","ZARSTORE",4,oPC);
  StoreCampaignObject("SwordflightDB","HENCHZAR",oZar,oPC);

 ExportSingleCharacter(oPC);
}
