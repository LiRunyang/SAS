/* cap input rows for the captured run */
options obs=100;

/* sample monthly returns standing in for tmp.trd_mnth */
libname tmp ".";
data tmp.trd_mnth;
	length Stkcd $8 Trdmnt $7;
	Stkcd='000001';
	do m=1 to 70;
		Trdmnt=cats(put(2000+floor((m-1)/12),4.),'-',put(mod(m-1,12)+1,z2.));
		Mretwd=round(0.01*sin(m)+0.005*mod(m,7),0.0001);
		output;
	end;
	drop m;
run;
