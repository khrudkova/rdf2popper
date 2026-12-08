f(V0,V1):- director(V1),actor(V0),movie(V2,V1),movie(V2,V0).
f(V0,V1):- gender(V1,V2),gender(V0,V2),movie(V3,V0),movie(V3,V1).