const fs = require("fs");

const input = fs.readFileSync("input.txt", "utf8");
const barcodes = input.replace(/\r?\n/g,'')
console.log(barcodes.length)
let total = 0;



let arr = barcodes

    for( let i= 1; i < arr.length + 1; i++){
        let letters = {}
        let ok = true;
        for( let b = 0; b < arr.length; b++){
            if(arr[b] != '?'){
                let bucketno = b % i
                if(letters[bucketno] == undefined || letters[bucketno] == arr[b]){
                    letters[bucketno] = arr[b]
                }
                else {
                    ok = false;
                    break
                }
            }
        }
        if (ok){
            total += i
            console.log(i)
            break
        }
    }

