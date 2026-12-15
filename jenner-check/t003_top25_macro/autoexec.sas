/* cap input rows for the captured run */
options obs=100;

/* sample rows standing in for home.trd_mnth98 */
libname home ".";
data home.trd_mnth98;
	length Trdmnt $7;
	do stkcd=1 to 4;
		do y=2001 to 2002;
			do m=1 to 12;
				Trdmnt=cats(put(y,4.),'-',put(m,z2.));
				markettype=choosen(1+mod(stkcd,3),1,4,16);
				Msmvttl=1000*stkcd+10*m+y-2000;
				Mretwd=round(0.002*stkcd*m-0.01,0.0001);
				output;
			end;
		end;
	end;
	drop y m;
run;
