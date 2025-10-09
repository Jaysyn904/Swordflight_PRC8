void main()
{
 object oPC=GetFirstPC();
 object oArea=GetArea(oPC);
 int nHere=GetLocalInt(oArea,"PCHERE");

 if (nHere==TRUE)
  SendMessageToPC(oPC,"You are known to be here.");

 else
  SendMessageToPC(oPC,"Variable not set!");
}
