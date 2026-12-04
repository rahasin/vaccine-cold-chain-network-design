Sets
    x   /1*4/
    y   /1*3/
    m   /1*2/
    h   /1*2/;

Scalars
    sl  /0.002/
    Z1  /1.65/
    PH  /12/;

Parameters
    Cap(y,h)
    F_hy(y,h)
    HC(y)
    O_ym(y,m)
    T_my(m,y)
    T_xy(x,y)
    d_x(x)
    V_x(x)
    LT_y(y);

* Static Data
Table Cap(y,h)
       1    2
    1 900 1900
    2 900 1900
    3 900 1900;

Table F_hy(y,h)
        1    2
    1 6242 8910
    2 7350 8130
    3 8253 6176;

Table O_ym(y,m)
        1     2
    1 197.5 151.8
    2 174.9 246.8
    3 114.5 289.2;

Table T_my(m,y)
        1    2    3
    1 16.3 12.8 13.5
    2 17.7 22.9 21.3;

Table T_xy(x,y)
        1   2    3
    1 13.1  7   13.2
    2   6  11.4 12.1
    3 11.3 11.4 9.5
    4 14.3 13.6 8.8;

Parameter HC(y) / 1 1.43, 2 2.37, 3 1.38 /;

* Load sampled parameters
$include 'F:\salamat_project\Capacity and Storage\sensitivity_analysis_3\demand.inc'
$include 'F:\salamat_project\Capacity and Storage\sensitivity_analysis_3\lt.inc'
$include 'F:\salamat_project\Capacity and Storage\sensitivity_analysis_3\vx.inc'


Binary Variables A(y,h), F_xy(x,y), F_my(m,y);
Positive Variables D_y(y), Vy(y);
Variable Z;

Equations
    obj
    assign1(x)
    assign2(y)
    capacity(y)
    dy_def(y)
    vy_def(y)
    openlink(y)
    oneCapacityLevel(y);

obj.. Z =e=
    sum((y,h), F_hy(y,h) * A(y,h))
  + sum(y, sqrt(2 * HC(y) * O_ym(y,'1')) * sqrt(D_y(y)))
  + sum(y, HC(y) * Z1 * sqrt(LT_y(y) * Vy(y)))
  + sum(y, PH * D_y(y) * HC(y))
  + sum((m,y), T_my(m,y) * D_y(y) * F_my(m,y))
  + sum((x,y), T_xy(x,y) * d_x(x) * F_xy(x,y));

assign1(x).. sum(y, F_xy(x,y)) =e= 1;
assign2(y).. sum(m, F_my(m,y)) =l= 1;
capacity(y).. sum(x, d_x(x) * sl * F_xy(x,y)) =l= sum(h, Cap(y,h) * A(y,h));
dy_def(y).. sum(x, d_x(x) * F_xy(x,y)) =l= D_y(y);
vy_def(y).. sum(x, V_x(x) * F_xy(x,y)) =e= Vy(y);
openlink(y).. sum(m, F_my(m,y)) =e= sum(h, A(y,h));
oneCapacityLevel(y).. sum(h, A(y,h)) =l= 1;

Model vaccine_opt /all/;
Solve vaccine_opt using MINLP minimizing Z;
Display Z.l, A.l, F_xy.l, F_my.l, D_y.l, Vy.l;

* Output results
File f /results.txt/;
put f;
put Z.l /;

* Output A(y,h) where value = 1
loop((y,h),
    if (A.l(y,h) > 0.5,
        put "A(", y.tl, ",", h.tl, ") = 1" /;
    );
);

* Output F_xy(x,y) where value = 1
loop((x,y),
    if (F_xy.l(x,y) > 0.5,
        put "F_xy(", x.tl, ",", y.tl, ") = 1" /;
    );
);

* Output F_my(m,y) where value = 1
loop((m,y),
    if (F_my.l(m,y) > 0.5,
        put "F_my(", m.tl, ",", y.tl, ") = 1" /;
    );
);
