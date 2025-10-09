void main()
{
 object oTrig=GetObjectByTag("tg_absrv002");
 float fQuest=GetLocalFloat(GetModule(),"MAINQUEST");
 location lSpwn=GetLocation(GetObjectByTag("wp_return_servitor102"));

 if (fQuest==2.1)
  {
   CreateObject(OBJECT_TYPE_CREATURE,"servitor102",lSpwn);
   SetLocalString(oTrig,"MYSPEAKER","servitor102");
   SetLocalFloat(GetModule(),"MAINQUEST",2.2);
  }
}
