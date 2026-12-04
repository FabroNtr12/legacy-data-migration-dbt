CREATE TABLE IF NOT EXISTS user_amministrativo (
    id_utente INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(30) NOT NULL,
    cognome VARCHAR(30) NOT NULL,
    ruolo VARCHAR(7) NOT NULL,
    indirizzo_email VARCHAR(70) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL    
);

CREATE TABLE IF NOT EXISTS prodotto (
    id_prodotto INTEGER PRIMARY KEY,
    nome VARCHAR(30) NOT NULL,
    immagine_url VARCHAR(100) NOT NULL,
    quantita SMALLINT NOT NULL,
    prezzo_unitario DECIMAL(5, 2) NOT NULL,
    costo_di_produzione DECIMAL(5, 2) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    descrizione VARCHAR(500) NOT NULL,
    id_utente SMALLINT REFERENCES user_amministrativo(id_utente)
);

CREATE TABLE IF NOT EXISTS offerta (
    id_offerta INTEGER PRIMARY KEY AUTOINCREMENT,
    tipologia VARCHAR(200) NOT NULL,
    data_inizio Date NOT NULL,
    data_fine Date NOT NULL,
    is_event BOOLEAN NOT NULL DEFAULT 0,
    nome_evento VARCHAR(200),
    id_utente SMALLINT REFERENCES user_amministrativo(id_utente)
);

CREATE TABLE IF NOT EXISTS offerta_prodotto (
    id_prodotto INTEGER,
    id_offerta INTEGER,
    sconto_percentuale DECIMAL(3, 0),
    sconto_fisso SMALLINT,
    PRIMARY KEY (id_prodotto, id_offerta)
);

CREATE TABLE IF NOT EXISTS customer (
    id_customer INTEGER PRIMARY KEY AUTOINCREMENT,
    nome VARCHAR(30) NOT NULL,
    cognome VARCHAR(30) NOT NULL,
    n_cellulare VARCHAR(13) NOT NULL,
    indirizzo_email VARCHAR(70) NOT NULL UNIQUE,
    password VARCHAR(100),
    is_guest BOOLEAN NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS ordine (
    id_ordine INTEGER PRIMARY KEY AUTOINCREMENT,
    data_creazione DATE DEFAULT CURRENT_TIMESTAMP,
    totale DECIMAL(5, 2) NOT NULL,
    id_customer SMALLINT REFERENCES customer(id_customer)
);

CREATE TABLE IF NOT EXISTS spedizione (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    metodo VARCHAR(100)  NOT NULL,
    costo DECIMAL(4, 2) NOT NULL,
    stato VARCHAR(50) NOT NULL,
    n_tracciamento INTEGER,
    id_ordine SMALLINT REFERENCES ordine(id_ordine)
);

CREATE TABLE IF NOT EXISTS elemento_ordine (
    id_prodotto INTEGER,
    id_ordine INTEGER,
    id_offerta INTEGER,
    prezzo_unitario_pagato DECIMAL(5, 2) NOT NULL,
    quantita_acquistata SMALLINT NOT NULL,
    PRIMARY KEY (id_prodotto, id_ordine)
);

CREATE TABLE IF NOT EXISTS session (
    id_session INTEGER PRIMARY KEY AUTOINCREMENT,
    id_utente SMALLINT REFERENCES user_amministrativo(id_utente),
    id_customer SMALLINT REFERENCES customer(id_customer),
    token VARCHAR(500) NOT NULL UNIQUE,
    is_used BOOLEAN NOT NULL DEFAULT 0,
    expires_at INTEGER NOT NULL,
    CHECK (
        (id_utente IS NOT NULL AND id_customer IS NULL)
        OR
        (id_utente IS NULL AND id_customer IS NOT NULL)
    )
);