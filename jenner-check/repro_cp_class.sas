/* Simulated 100-row stand-in for heart.csv: same variable names, chest pain
   type cp coded 0-3. Risk jumps between cp=0 and cp=1 and is flat after that. */
data heart(keep = output age cp trtbps thalachh);
  call streaminit(303);
  do i = 1 to 100;
    cp = rand("table", 0.45, 0.17, 0.25, 0.13) - 1;
    age = round(rand("normal", 54, 9));
    thalachh = round(rand("normal", 150, 20));
    trtbps = round(rand("normal", 131, 15));
    p = 0.25 + 0.5*(cp >= 1);
    output = (rand("uniform") < p);
    output heart;
  end;
run;

title "As written: cp enters as a number (one slope for cp 0 to 3)";
proc logistic data = heart;
  model output = cp trtbps thalachh;
run;

title "With cp in CLASS: each chest pain type against type 0";
proc logistic data = heart;
  class cp (ref = first) / param = ref;
  model output = cp trtbps thalachh;
run;
