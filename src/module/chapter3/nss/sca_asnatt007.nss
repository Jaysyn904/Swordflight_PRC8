void main()
{
 object oMoveA=GetObjectByTag("wp_gateb001");
 object oMoveB=GetObjectByTag("wp_gateb002");
 object oTrig=GetObjectByTag("tg_asnspeak002");
 object oMoveC=GetObjectByTag("wp_return_assassin201");

 ActionMoveToObject(oMoveC,TRUE);
 ActionMoveToObject(oMoveA,TRUE);
 ActionMoveToObject(oMoveB,TRUE);
 SetLocalInt(OBJECT_SELF,"PCTALK",1);
 SetLocalString(oTrig,"MYSPEAKER","X");
 DelayCommand(10.0,ExecuteScript("s_asnatt001",OBJECT_SELF));
}
