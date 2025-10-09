void main()
{
 object oPC=GetClickingObject();

 if (GetIsPC(oPC))
  {
   SpeakString("Use the nearby lever to open the gates blocking access to this room.");
  }
}
