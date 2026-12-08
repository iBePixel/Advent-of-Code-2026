const fs = require("fs");

const input = fs.readFileSync("\input.txt", "utf8");
const barcodes = input.split('\n')


for(let i = 0; i < barcodes.length; i++){
    let arr = barcodes[i].split('')
    console.log(arr)
}