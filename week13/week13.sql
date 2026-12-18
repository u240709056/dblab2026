SELECT * FROM Proteins;

EXPLAIN SELECT * FROM Proteins WHERE pid like "5HT%";

CREATE INDEX idx on Proteins(pid);
ALTER TABLE Proteins DROP INDEX idx1;              

CREATE UNIQUE INDEX idx2 on Proteins(accession);
DROP INDEX idx2 on Proteins; ## Don't do it. idx2 has kids, man!

CREATE UNIQUE INDEX idx3 ON Proteins(accession, pid);

ALTER TABLE Proteins ADD CONSTRAINT acc_pk PRIMARY KEY (accession);

SHOW INDEX FROM Proteins;