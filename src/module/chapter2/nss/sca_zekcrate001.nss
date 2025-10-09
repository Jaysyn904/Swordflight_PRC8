void main()
{
 object oPC=GetPCSpeaker();
 string sItem=GetLocalString(OBJECT_SELF,"MYITEM");
 int nQuest=GetLocalInt(GetModule(),"MAINQUEST");

 SetLocalInt(OBJECT_SELF,"PCTALK",2);
 CreateItemOnObject(sItem,oPC);

 if (nQuest < 4)
  {
   AdjustAlignment(oPC,ALIGNMENT_EVIL,1);
   FloatingTextStringOnCreature("You have stolen something.",oPC);
  }
}
