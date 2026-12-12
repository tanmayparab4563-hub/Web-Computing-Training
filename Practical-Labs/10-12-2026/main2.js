// // function add(a,b){
// //     let num1 = a
// //     let num2 = b
// //     let ans= num1+num2
// //     return ans;
// // }

// // console.log(add(5, 3));

// let name="Tanmay"
// if(name == "Tanmay"){
//     let l_name="Parab"
//     console.log(name, l_name)
// }
// // console.log(add(5, 3));

// let age = 17
// if (age > 18){
//     console.log("You are Eligible to drive")
// }
// else{
//     console.log("You are not eligible to drive")
// }

// let marks = 60;

// if (marks >= 90) {
//     console.log("You have scored Distinction");
// } 
// else if (marks >= 60) {
//     console.log("You have passed");
// }
//  else {
//     console.log("You need to try again");
// }
// let u_name = "Tanmay";
// let password = 2502;

// if (u_name === "Tanmay" && password === 2502) {
//     console.log("User logged in successfully");
// } else {
//     console.log("Incorrect Username or Password");
// }
// let day = 2
// switch (day){
//     case 1 :
//         console.log("Monday")
//         break;
//      case 2 :
//         console.log("Tuesday")
//         break;
//      case 3 :
//         console.log("Wednesday")
//         break;
//      case 4 :
//         console.log("Thrusday")
//         break;
//      case 5 :
//         console.log("Friday")
//         break;
//      case 6 :
//         console.log("Saturday")
//         break;
//      case 7 :
//         console.log("Sunday")
//         break;
//         default:
//             console.log("Invalid Day Number")

// }
// let day = "Sunday";

// if (day === "Saturday" || day === "Sunday") {
//     console.log("It is the weekend!");
// } else {
//     console.log("It is a weekday.");
// }
// for (let i = 1; i <= 5; i++) {
//     console.log("Number: " + i);
// }
// let i = 1;

// while (i <= 5) {
//     console.log("Number: " + i);
//     i++;
// }
// for (let i = 2; i <= 10; i += 2) {
//     console.log(i);
// }

// let sum=0
// for(let i=0;i<11;i+=2){
//     sum=sum+i
    
// }
// console.log(sum)

// let num=3;
// while(num<=10){
//     console.log(num);
//     num++;

//     break;
// }

// for(let i=1;i<=10;i++){
//     if(i===5 || i===8){
//         continue;
//     }
//     console.log(i);
// }

// let x=10;
// try{
//     console.log(y);
// }
// catch(error){
//     console.log("an error has occured,below are the details");
//     console.log(error.name); 
// }

// let a=3;
// let b=0;
// try{

//     let result=a/b;
//     console.log(result);
// }
// catch(error){
//     console.log("an error has occured,below are the details");
//     console.log(error.name);
// }

let filename=abc.txt;
try{
if(filename.endswith("txt")){
    throw new Error("file format not supported");
}
}
catch(error){
    console.log(error.name)
    console.log(error.message)
}

