const fs = require("fs");

const input = fs.readFileSync("input.txt", "utf8");
const barcodes = input.split('\n')
let total = 0;


for(let i = 0; i < barcodes.length; i++){
    let arr = barcodes[i].split('')
    arr = arr.map(s => s.trimEnd()).filter(s => s !== '');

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
}

console.log('Output is ' + total)