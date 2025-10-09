void main()
{
 object oPC=GetPCSpeaker();
 int nStart=GetLocalInt(GetModule(),"STARTGOLD");
 int nLevel=GetLevelByClass(CLASS_TYPE_CLERIC,oPC);
 int nTithe=(nStart/10)+(2000*nLevel)+5000;
 string sTithe=IntToString(nTithe);
 object oTrig=GetObjectByTag("tg_tithe001");

 SetLocalInt(OBJECT_SELF,"GOLDTAKE",nTithe);
 SetCustomToken(66121,sTithe);
 SetLocalString(oTrig,"MYSPEAKER","X");
}
