void main()
{
 object oPC=GetPCSpeaker();
 object oMod=GetModule();
 object oZar=GetObjectByTag("zarala001");
 object oKel=GetObjectByTag("ishadin001");
 object oChel=GetObjectByTag("chelys001");
 int nTal=GetLocalInt(oMod,"TALUDEAD");
 int nSnaj=GetLocalInt(oMod,"SNAJAGHDEAD");
 int nKel=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_ishadin");
 int nChel=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_chelys");
 int nBar=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_barghun");
 int nZag=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_zagash");
 int nZarinfluence=GetLocalInt(GetModule(),"ZARINFLUENCE");
 int nSpy=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_khach");
 int nTGuild=GetLocalInt(oPC,"NW_JOURNAL_ENTRYj_tguild");

 //Note whether Talu or Snajagh died in climax
 if (nTal==2)
  {
   SetCampaignInt("SwordflightDB","HENCHCASTDEAD",1,oPC);
  }

 else if (nSnaj==2)
  {
   SetCampaignInt("SwordflightDB","HENCHCASTDEAD",2,oPC);
  }
 //Note if PC had Barazh as a henchman and carried his side-quest to completion
 if (nBar==5)
  {
   SetCampaignInt("SwordflightDB","HENCHBARAZH",1,oPC);
  }

 //Note if PC had Zagash as a henchman and carried his side-quest to completion
 if (nZag==5)
  {
   SetCampaignInt("SwordflightDB","HENCHZAGASH",1,oPC);
  }

 //Note whether PC joined up with Kelem or Chelys, and export appropriate one for use in sequels
  if (nKel > 0)
   {
    SetCampaignInt("SwordflightDB","HENCHROGUE",1,oPC);

    if (GetIsObjectValid(oKel) && !GetIsDead(oKel))
     StoreCampaignObject("SwordflightDB","HENCHKEL",oKel,oPC);
   }

  else if (nChel > 0)
   {
     SetCampaignInt("SwordflightDB","HENCHROGUE",2,oPC);

    if (GetIsObjectValid(oChel) && !GetIsDead(oChel))
     StoreCampaignObject("SwordflightDB","HENCHCHEL",oChel,oPC);
   }

  //Note if PC acted as a spy for Olim Khacahar
  if (nSpy==3)
   {
    SetCampaignInt("SwordflightDB","KHACHSPY",1,oPC);
   }

  //Note if PC became a member of Rajar's Guild
  if (nTGuild==4)
   {
    SetCampaignInt("SwordflightDB","RAJGUILD",1,oPC);
   }


  //Export Zarala
  SetCampaignInt("SwordflightDB","ZARINFLUENCE1",nZarinfluence,oPC);
  SetCampaignInt("SwordflightDB","ZARSTORE",2,oPC);
  StoreCampaignObject("SwordflightDB","HENCHZAR",oZar,oPC);

 ExportSingleCharacter(oPC);
}
