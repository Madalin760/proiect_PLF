% 1. Definirea regulilor de pozitionare

% X este imediat la dreapta lui Y daca Y este urmat de X în lista
imediat_la_dreapta(X, Y, [Y, X | _]).
imediat_la_dreapta(X, Y, [_ | Rest]) :- 
    imediat_la_dreapta(X, Y, Rest).

% X este langa Y daca X este la dreapta lui Y sau Y este la dreapta lui X
langa(X, Y, Lista) :- imediat_la_dreapta(X, Y, Lista).
langa(X, Y, Lista) :- imediat_la_dreapta(Y, X, Lista).

% 2. Implementarea constrangerilor (Enigma)

enigma(Case) :-
    % Setam structura listei cu 5 case
    % Format: casa(Culoare, Nationalitate, Bautura, Tigara, Animal)
    length(Case, 5),
    
    % 1. Englezul locuieste în casa rosie
    member(casa(rosie, englez, _, _, _), Case),
    
    % 2. Spaniolul detine cainele
    member(casa(_, spaniol, _, _, caine), Case),
    
    % 3. Se bea cafea în casa verde
    member(casa(verde, _, cafea, _, _), Case),
    
    % 4. Ucraineanul bea ceai
    member(casa(_, ucrainean, ceai, _, _), Case),
    
    % 5. Casa verde este imediat la dreapta casei de culoarea fildesului
    imediat_la_dreapta(casa(verde, _, _, _, _), casa(fildes, _, _, _, _), Case),
    
    % 6. Fumatorul de Old Gold detine melci
    member(casa(_, _, _, old_gold, melci), Case),
    
    % 7. Se fumeaza Kools în casa galbena
    member(casa(galbena, _, _, kools, _), Case),
    
    % 8. Se bea lapte în casa din mijloc
    Case = [_, _, casa(_, _, lapte, _, _), _, _],
    
    % 9. Norvegianul locuieste în prima casa
    Case = [casa(_, norvegian, _, _, _) | _],
    
    % 10. Omul care fumează Chesterfields locuieste langa cel cu vulpea
    langa(casa(_, _, _, chesterfields, _), casa(_, _, _, _, vulpe), Case),
    
    % 11. Se fumeaza Kools în casa vecina cu cea în care este tinut calul
    langa(casa(_, _, _, kools, _), casa(_, _, _, _, cal), Case),
    
    % 12. Fumatorul de Lucky Strike bea suc de portocale
    member(casa(_, _, suc_de_portocale, lucky_strike, _), Case),
    
    % 13. Japonezul fumeaza Parliaments
    member(casa(_, japonez, _, parliaments, _), Case),
    
    % 14. Norvegianul locuieste langa casa albastra
    langa(casa(_, norvegian, _, _, _), casa(albastra, _, _, _, _), Case),
    
    % Ne asiguram ca exista cineva care bea apa si cineva care are zebra
    % altfel Prolog nu va cauta să lege aceste variabile in solutia finala
    member(casa(_, _, apa, _, _), Case),
    member(casa(_, _, _, _, zebra), Case).

% 3. Extragerea răspunsului

% Acest predicat ruleaza enigma si extrage exact ce ne intereseaza
solutie(CineBeaApa, CineAreZebra) :-
    enigma(Case),
    member(casa(_, CineBeaApa, apa, _, _), Case),
    member(casa(_, CineAreZebra, _, _, zebra), Case).