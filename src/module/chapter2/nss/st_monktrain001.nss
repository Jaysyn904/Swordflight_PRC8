void main()
{
 object oPC=GetEnteringObject();
 int nStage=GetLocalInt(OBJECT_SELF,"STAGE");
 object oIram=GetObjectByTag("iram001");

 if (!GetIsPC(oPC))
  return;

 if (nStage != 1)
  return;

 DelayCommand(180.0,ExecuteScript("st_monktrain003",OBJECT_SELF));
}
