void main()
{
 int nRnd=Random(4)+1;

 switch (nRnd)
  {
   case 1:
   PlaySound("as_pl_ailingm1");
   break;

   case 2:
   PlaySound("as_pl_ailingm2");
   break;

   case 3:
   PlaySound("as_pl_ailingm3");
   break;

   case 4:
   PlaySound("as_pl_ailingm5");
   break;
  }

 SpeakString("The man groans in pain and does not seem inclined to take any notice of you.");
}
