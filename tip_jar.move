// sui move new tip_jar sa creezi un fisier tip_jar

// sui move build 

module tip_jar::tip_jar; //declarare modul tip_jar este numele pachetului (primul) / al 2 le-a este numele modulului

//tip_jar - de tip shared object pentru oricine care trimite banii sa aiba nevoie sa acceseze obiectul ala de tip tip_jar / cu un owner si care sa trimita tokenii intr o "pusculita"

use sui::sui::SUI; //pachetul sui modulu sui structul SUI
use sui::coin::Coin;

//ajunge pe blockchain
public struct TipJar has key{
    id: UID, //id ul respectiv
    amount: u64,
    no_of_tips: u64, 
    owner: address, 
}

//mereu trebuie sa fie ultimul parametru
fun init(ctx: &mut TxContext) //parametru care este apelat automat la orice apel de functie
{ //chestiile care i apar cu roz sa fie ignorate
    let tip_jar = TipJar{
        id: object::new(ctx), //generare id unic
        amount: 0,
        no_of_tips: 0,
        owner: ctx.sender(),  //cel care initiaza tranzactia (cel care a semnat tranzactia respectiva) in cazul asta e cel care publica pachetul
    };

    sui::transfer::share_object(tip_jar); //apelam din pachetul sui modulul transfer metoda share_object (parametrul tip_jar)

}

//primeste obiectul tip_jar care sa fie mutabil si un paramentru pentru payment care sa primeasca tokeni SUI + contextul
//coin indiferent de tip are aceeasi structura
public fun tip(tip_jar: &mut TipJar, payment: Coin<SUI>){
    tip_jar.no_of_tips = tip_jar.no_of_tips + 1;
    tip_jar.amount = tip_jar.amount + payment.balance().value();  

    sui::transfer::public_transfer(payment,tip_jar.owner); //ii transfer ownerului paymentul 
}

//faucet.sui.io - sa ne punem wallet adress si sa dam request 

// daca am fi dat sui client publish se vindea proiectul si se facea deploy la contractul respectiv , primeam id ul adresa pachetului 

// sui client balance 