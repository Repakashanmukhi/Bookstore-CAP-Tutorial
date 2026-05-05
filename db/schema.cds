using { cuid, managed} from '@sap/cds/common';
namespace tutorial.db;
entity Books : cuid, managed { /**Parent entity for Chapters */
    title    : String;
    // author   : Association to Authors; /** Many to one association */
    Author : Association to many Authors2Books on Author.book = $self;
    Chapters : Composition of many Chapters on Chapters.book = $self;
}
entity Authors : cuid, managed {
    name  : String;
    // books : Association to many Books on books.author = $self; /** One to many Association */
    Books : Association to many Authors2Books on Books.author =$self;
}
entity Chapters : cuid, managed { /** Child Entity for Books */
    number : Integer;
    key book   : Association to Books; 
}   
entity Authors2Books: cuid{
    book: Association to Books;
    author: Association to Authors
}       