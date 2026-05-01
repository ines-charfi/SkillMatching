CREATE TABLE candidats
(
    id                INT AUTO_INCREMENT             NOT NULL,
    user_id           INT                            NOT NULL,
    nom               VARCHAR(100)                   NOT NULL,
    prenom            VARCHAR(100)                   NOT NULL,
    telephone         VARCHAR(20)                    NULL,
    adresse           VARCHAR(255)                   NULL,
    bio               LONGTEXT                       NULL,
    competences       LONGTEXT                       NULL,
    linkedin_url      VARCHAR(255)                   NULL,
    portfolio_url     VARCHAR(255)                   NULL,
    photo_path        VARCHAR(255)                   NULL,
    cv_path           VARCHAR(255)                   NULL,
    niveau_scolaire   VARCHAR(100)                   NULL,
    validation_statut ENUM      DEFAULT 'EN_ATTENTE' NULL,
    date_creation     timestamp DEFAULT NOW()        NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

CREATE TABLE candidatures
(
    id               INT AUTO_INCREMENT             NOT NULL,
    candidat_id      INT                            NOT NULL,
    offre_id         INT                            NOT NULL,
    score_matching   INT       DEFAULT 0            NULL,
    statut           ENUM      DEFAULT 'EN_ATTENTE' NULL,
    date_postulation timestamp DEFAULT NOW()        NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

CREATE TABLE entreprises
(
    id             INT AUTO_INCREMENT NOT NULL,
    user_id        INT                NOT NULL,
    nom_entreprise VARCHAR(150)       NOT NULL,
    secteur        VARCHAR(100)       NULL,
    `description`  LONGTEXT           NULL,
    site_web       VARCHAR(255)       NULL,
    logo_path      VARCHAR(255)       NULL,
    telephone      VARCHAR(20)        NULL,
    contact_email  VARCHAR(150)       NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

CREATE TABLE entretiens
(
    id             INT AUTO_INCREMENT       NOT NULL,
    candidature_id INT                      NOT NULL,
    date_entretien datetime                 NOT NULL,
    lieu           VARCHAR(255)             NULL,
    notes          LONGTEXT                 NULL,
    statut         ENUM DEFAULT 'PROGRAMME' NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

CREATE TABLE offres
(
    id                   INT AUTO_INCREMENT      NOT NULL,
    entreprise_id        INT                     NOT NULL,
    titre                VARCHAR(150)            NOT NULL,
    `description`        LONGTEXT                NOT NULL,
    competences_requises LONGTEXT                NULL,
    niveau_requis        VARCHAR(100)            NULL,
    salaire              VARCHAR(50)             NULL,
    date_publication     timestamp DEFAULT NOW() NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

CREATE TABLE users
(
    id            INT AUTO_INCREMENT       NOT NULL,
    email         VARCHAR(150)             NOT NULL,
    password      VARCHAR(255)             NULL,
    `role`        ENUM                     NOT NULL,
    enabled       TINYINT(1) DEFAULT 1     NULL,
    date_creation timestamp  DEFAULT NOW() NULL,
    CONSTRAINT `PRIMARY` PRIMARY KEY (id)
);

ALTER TABLE users
    ADD CONSTRAINT email UNIQUE (email);

ALTER TABLE candidats
    ADD CONSTRAINT candidats_ibfk_1 FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE;

CREATE INDEX user_id ON entreprises (user_id);

ALTER TABLE candidatures
    ADD CONSTRAINT candidatures_ibfk_1 FOREIGN KEY (candidat_id) REFERENCES candidats (id) ON DELETE CASCADE;

CREATE INDEX candidat_id ON candidatures (candidat_id);

ALTER TABLE candidatures
    ADD CONSTRAINT candidatures_ibfk_2 FOREIGN KEY (offre_id) REFERENCES offres (id) ON DELETE CASCADE;

CREATE INDEX offre_id ON candidatures (offre_id);

ALTER TABLE entreprises
    ADD CONSTRAINT entreprises_ibfk_1 FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE;

CREATE INDEX user_id ON entreprises (user_id);

ALTER TABLE entretiens
    ADD CONSTRAINT entretiens_ibfk_1 FOREIGN KEY (candidature_id) REFERENCES candidatures (id) ON DELETE CASCADE;

CREATE INDEX candidature_id ON entretiens (candidature_id);

ALTER TABLE offres
    ADD CONSTRAINT offres_ibfk_1 FOREIGN KEY (entreprise_id) REFERENCES entreprises (id) ON DELETE CASCADE;

CREATE INDEX entreprise_id ON offres (entreprise_id);