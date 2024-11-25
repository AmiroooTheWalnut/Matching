/*********************************************
 * OPL 22.1.1.0 Model
 * Author: Amir Mohammad Esmaieeli Sikaroudi
 * Creation Date: Jul 27, 2024 at 12:53:29 AM
 *********************************************/
 int n_num=10;
 int np_num=10;
 range N=1..n_num;
 range NP=1..np_num;
 dvar boolean x[N,NP];
 dvar boolean ch_i[N];
 dvar boolean ch_j[NP];
 dvar float rho;
 float omega=0.001;
 float M_value=100000;
 
 float d[N][NP]=...;
 float w[N][NP];
 float w_p[N][NP][N][NP];
 
  execute {
 var Rows = n_num;
 var Cols = np_num;
 var d_maxCols=new Array(Cols);
 var d_maxRows=new Array(Rows);
 var d_minCols=new Array(Cols);
 var d_minRows=new Array(Rows);
 for (var i = 0; i < Cols; i++) {
   var maxm = d[1][i+1];
   for (var j = 1; j < d[i+1].size; j++) {
     if (d[j+1][i+1] > maxm){
       maxm = d[j+1][i+1];
     }
   }
   d_maxCols[i]=maxm;
 }
 
 for (var i = 0; i < d[1].size; i++) {
   var maxm = d[i+1][1];
   for (var j = 1; j < Cols; j++) {
     if (d[i+1][j+1] > maxm){
       maxm = d[i+1][j+1];
     }
   }
   d_maxRows[i]=maxm;
 }
 
 for (var i = 0; i < Cols; i++) {
   var minm = d[1][i+1];
   for (var j = 1; j < d[i+1].size; j++) {
     if (d[j+1][i+1] < minm){
       minm = d[j+1][i+1];
     }
   }
   d_minCols[i]=minm;
 }
 
 for (var i = 0; i < d[1].size; i++) {
   var minm = d[i+1][1];
   for (var j = 1; j < Cols; j++) {
     if (d[i+1][j+1] < minm){
       minm = d[i+1][j+1];
     }
   }
   d_minRows[i]=minm;
 }
// writeln("max: ", d_maxCols);
// writeln("max: ", d_maxRows);
// writeln("min: ", d_minCols);
// writeln("min: ", d_minRows);
 
 for (var i = 0; i < Rows; i++) {
   for (var j = 0; j < Cols; j++) {
     var maxV=d[i+1][j+1]/d_minRows[i];
     if(d[i+1][j+1]/d_minCols[j]>maxV){
       maxV=d[i+1][j+1]/d_minCols[j];
     }
     w[i+1][j+1]=maxV;
   }
 }
// writeln("d: ", d);
 writeln("w: ", w);
 
 for (var p = 0; p < Rows; p++) {
   for (var q = 0; q < Cols; q++) {
     for (var i = 0; i < Rows; i++) {
   	  for (var j = 0; j < Cols; j++) {
   	    var d_p=new Array(Rows);
   	    for (var m = 0; m < Rows; m++) {
   	      d_p[m]=new Array(Cols);
   	      for (var n = 0; n < Cols; n++) {
   	        if(p==m && q==n){
   	         d_p[m][n]=100;
            }else{
             d_p[m][n]=d[m+1][n+1];
            }   	        
   	      }
   	    }
   	    
   	    var dp_maxCols=new Array(Cols);
 		var dp_maxRows=new Array(Rows);
 		var dp_minCols=new Array(Cols);
 		var dp_minRows=new Array(Rows);
 		for (var t = 0; t < Cols; t++) {
   			var maxm = d_p[0][t];
   			for (var u = 1; u < Rows; u++) {
     			if (d_p[u][t] > maxm){
       				maxm = d_p[u][t];
     			}
   			}
   			dp_maxCols[t]=maxm;
 		}
 
 		for (var t = 0; t < Rows; t++) {
   			var maxm = d_p[t][0];
   			for (var u = 1; u < Cols; u++) {
     			if (d_p[t][u] > maxm){
       				maxm = d_p[t][u];
     			}
   			}
   			dp_maxRows[t]=maxm;
 		}
 
 		for (var t = 0; t < Cols; t++) {
   			var minm = d_p[0][t];
   			for (var u = 1; u < Rows; u++) {
     			if (d_p[u][t] < minm){
       				minm = d_p[u][t];
     			}
   			}
   			dp_minCols[t]=minm;
 		}
 
 		for (var t = 0; t < Rows; t++) {
   			var minm = d_p[t][0];
   			for (var u = 1; u < Cols; u++) {
     			if (d_p[t][u] < minm){
       				minm = d_p[t][u];
     			}
   			}
   			dp_minRows[t]=minm;
 		}
   	    
//   	    writeln("d_p: ", d_p);
       
       if(p==i && q==j){
         var maxV=d[i+1][j+1]/d_minRows[i];
         if(d[i+1][j+1]/d_minCols[j]>maxV){
           maxV=d[i+1][j+1]/d_minCols[j];
         }
         w_p[i+1][j+1][p+1][q+1]=maxV;
       } else{
         var maxV=d_p[i][j]/dp_minRows[i];
         if(d_p[i][j]/dp_minCols[j]>maxV){
           maxV=d_p[i][j]/dp_minCols[j];
         }
         w_p[i+1][j+1][p+1][q+1]=maxV;
       }
      }
     }
   }
 }
 
 writeln("d: ", d);
// writeln("d_p: ", d_p);
 writeln("w_p: ", w_p);
 
 }
 
 minimize rho+omega*sum(i in 1..n_num) sum(j in 1..np_num) d[i,j]*x[i,j];
 
 constraints {
   forall(i in 1..n_num)
     sum(j in 1..np_num) x[i,j] == 1 + ch_i[i];
   forall(j in 1..np_num)
     sum(i in 1..n_num) x[i,j] == 1 + ch_j[j];
   forall(i in 1..n_num)
     forall(j in 1..np_num)
       x[i,j] + ch_i[i] + ch_j[j] <= 2;
   forall(i in 1..n_num)
     forall(j in 1..np_num)
       x[i,j]*w[i,j] <= rho + M_value*ch_i[i];
   forall(i in 1..n_num)
     forall(j in 1..np_num)
       x[i,j]*w[i,j] <= rho + M_value*ch_j[j];
   forall(i in 1..n_num)
     forall(j in 1..np_num)
       forall(p in 1..n_num)
         x[i,j]*w_p[i,j,p,j] <= rho + M_value*(1-ch_j[j]) + M_value*(1-x[p,j]);
   forall(i in 1..n_num)
     forall(j in 1..np_num)
       forall(q in 1..np_num)
         x[i,j]*w_p[i,j,i,q] <= rho + M_value*(1-ch_i[i]) + M_value*(1-x[i,q]);
 }
 
 execute {
  var f = new IloOplOutputFile("solution.csv");
  for (var i in N) {
    for (var j in NP) {
      if (j == np_num) {
        f.writeln(x[i][j]);
      } else {
        f.write(x[i][j] + ",");
      }
    }
  }
  f.close(); 
 }