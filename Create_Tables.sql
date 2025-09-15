
SQL> create table Author3 (
  2  author_id number(3) PRIMARY KEY,
  3  author_name varchar(15) not null,
  4  date_of_birth date not null
  5  );

Table created.

SQL> desc author3;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 AUTHOR_ID                                 NOT NULL NUMBER(3)
 AUTHOR_NAME                               NOT NULL VARCHAR2(15)
 DATE_OF_BIRTH                             NOT NULL DATE



SQL> create table Book3 (
  2  book_id number(3) PRIMARY KEY,
  3  book_name varchar(15) not null,
  4  author_id number(3),
  5  publish_date date not null,
  6  price number(6,2) check(price>0) unique,
  7  CONSTRAINT book_author FOREIGN KEY(author_id) REFERENCES Author3(author_id)
  8  );

Table created.

SQL> desc book3;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 BOOK_ID                                   NOT NULL NUMBER(3)
 BOOK_NAME                                 NOT NULL VARCHAR2(15)
 AUTHOR_ID                                          NUMBER(3)
 PUBLISH_DATE                              NOT NULL DATE
 PRICE                                              NUMBER(6,2)

SQL> create table Librarian3 (
  2  librarian_id number(3) PRIMARY KEY,
  3    librarian_name varchar(15) not null,
  4    librarian_dob date not null
  5    );

Table created.

SQL> desc librarian3;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 LIBRARIAN_ID                              NOT NULL NUMBER(3)
 LIBRARIAN_NAME                            NOT NULL VARCHAR2(15)
 LIBRARIAN_DOB                             NOT NULL DATE


SQL> CREATE TABLE Borrower3 (
  2    borrower_id NUMBER(3) PRIMARY KEY,
  3    librarian_id NUMBER(3),
  4    borrow_date DATE NOT NULL,
  5    due_date DATE NOT NULL,
  6     return_date DATE,
  7    CONSTRAINT borrower_librarian FOREIGN KEY(librarian_id) REFERENCES Librarian3(librarian_id
  8  );

Table created.

SQL> DESC BORROWER3;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 BORROWER_ID                               NOT NULL NUMBER(3)
 LIBRARIAN_ID                                       NUMBER(3)
 BORROW_DATE                               NOT NULL DATE
 DUE_DATE                                  NOT NULL DATE
 RETURN_DATE                                        DATE



SQL> create table Member3 (
  2    member_id number(3) PRIMARY KEY,
  3    borrower_id number(3) not null,     
  4    Mem_name varchar(15) not null,
  5    email varchar(15) not null unique,
  6    phoNo number(10) unique check(length(phoNo)=10),
  7    book_id NUMBER(3),
  8    CONSTRAINT borrower_member FOREIGN KEY(borrower_id) REFERENCES   Borrower3(borrower_id),
  9    CONSTRAINT borrower_book FOREIGN KEY(book_id) REFERENCES Book3(book_id)
 10    );

Table created.

SQL> desc member3;
 Name                                      Null?    Type
 ----------------------------------------- -------- ----------------------------
 MEMBER_ID                                 NOT NULL NUMBER(3)
 BORROWER_ID                               NOT NULL NUMBER(3)
 MEM_NAME                                  NOT NULL VARCHAR2(15)
 EMAIL                                     NOT NULL VARCHAR2(15)
 PHONO                                              NUMBER(10)
 BOOK_ID                                            NUMBER(3)

SQL> 