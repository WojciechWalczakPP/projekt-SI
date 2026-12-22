(deftemplate odpowiedz
    (slot pytanie (type SYMBOL) (default ?NONE))
    (slot wartosc (type SYMBOL) (default ?NONE)))

(deftemplate pytanie-aktywne
    (slot id (type SYMBOL) (default ?NONE))
    (slot typ-wyboru (type SYMBOL) (allowed-symbols single multi) (default ?NONE))
    (multislot opcje (type SYMBOL) (cardinality 1 ?VARIABLE)))

(deftemplate preferencja
    (slot cecha (type SYMBOL) (default ?NONE)))

(deftemplate rekomendacja
    (slot tytul (type SYMBOL) (default ?NONE)))
