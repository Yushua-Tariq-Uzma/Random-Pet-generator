const animal = {
   tiger: {
       name:["Coco", "Charlie", "Sammy", "Lucky", "Mochi", "Buddy", "Pip", "Teddy", "Oreo"],
       gender:["male", "female"],
       furcolor:["Orange and Black", "White and Black", "Golden and Brown", "White and Gray", "Black and Yellow"],
       eyecolor:["Amber", "Yellow", "Golden", "Blue", "Hazel", "Green"],
       age:[],
       specialFeature:["A leg is missing", "Blind", "Excellent vision", "Deaf", "Tail is missing", "Can talk"]
   },
   lion: {
       name:["Sunny", "Peanut", "Honey", "Teddy", "Biscuit", "Charlie", "Muffin", "Pip", "Puff"],
       gender:["male", "female"],
       furcolor:["Gray", "Blonde", "Golden", "Orange", "Brown", "White"],
       eyecolor:["Amber", "Golden", "Brown"],
       age:[],
       specialFeature:["A leg is missing", "Blind", "Excellent vision", "Deaf", "tail is missing", "Can talk"]
   },
   rabbit: {
       name:["Hoppy", "Cotton", "Clover", "Mochi", "Pip", "Cookie", "Blinky", "Snowy", "Coco", "bean"],
       gender:["male", "female"],
       eyecolor:["Brown", "Blue", "Gray", "Red", "Pink", "Heterochromatic"],
       age:[],
       furcolor:["Brown", "Gray", "White", "Black", "Multicolour"],
       specialFeature:["A leg is missing", "Blind", "Excellent vision", "Deaf", "tail is missing", "can talk"]
   },
   cat: {
       name:["mochi", "Coco", "Charlie", "Oreo", "Lucky", "Mittens", "Shadow", "Pumpkin", "Teddy", "Sushi"],
       gender:["male", "female"],
       eyecolor:["Blue", "Yellow", "Golden", "Amber", "Green", "Hazel", "Orange", "Copper", "Lilac", "Heterochromatic"],
       age:[],
       furcolor:["Black", "Brown", "White", "Gray", "Lilac", "Red", "Orange", "Multicolour"],
       specialFeature:["A leg is missing", "Blind", "Excellent vision", "Deaf", "tail is missing", "Can talk", "Pointed ears"]
   },
   dog: {
       name:["Buddy", "Charlie", "Coco", "Baley", "Teddy", "Lucky", "Mochi", "Oreo", "Peanut", "Sammy"],
       gender:["male", "female"],
       eyecolor:["Brown", "Yellow", "Hazel", "Green", "Blue", "Pink", "Red", "Heterochromatic"],
       age:[],
       furcolor:["Black", "Brown", "Gray", "Lilac", "Red", "Orange", "Gold", "Yellow", "White", "Charcoal"],
       specialFeature:["Furry tail", "A leg is missing", "Blind", "Excellent vision", "Deaf", "Tail is missing", "Long ears", "Can talk"],
   },
   elephant: {
       name:["Watermelon", "Peanut", "Dumbo", "Bobo", "Lily", "Teddy", "Bubble", "Puff", "Coco", "Mochi", "Bean"],
       gender:["male", "female"],
       eyecolor:["Dark brown", "Light brown", "Honey", "Grey", "Blue", "Gold", "Green", "Yellow"],
       age:[],
       skincolor:["Dark grey", "Grey black", "Charcoal", "Light grey", "Red", "Orange", "Brown", "Albino"],
       specialFeature:["Extra large trunk", "Small ears", "A leg is missing", "One tusk missing", "Long beautiful tusks", "Can talk", "Blind"]
   },
   fish: {
       name:["Bubble", "Nemo", "Splash", "Dori", "Finny", "Goldie", "Sunny", "Blue", "Merlin", "Pebble"],
       gender:["male", "female"],
       eyecolor:["Black", "Gold", "Silver", "Amber", "Red", "Blue"],
       age:[],
       skincolor:["Red", "Orange", "Yellow", "Green", "Blue", "Purple", "Navy blue", "Turquoise", "Cyan", "Black", "Grey", "White", "Multicolour"],
       specialFeature:["Neon", "Very flared tail", "Different color fin", "Fins are missing", "Tail is missing", "Bites", "Can talk", "radioactive", "Smaller than an ant", "Larger than a watermelon"]
   },
   bird: {
       name:["Mantie", "Kiwi", "Sunny", "Tweety", "Coco", "Mango", "Blue", "Chirpy", "Sky", "Sweet", "Candy", "Feppy"],
       gender:["male", "female"],
       eyecolor:["Black", "Red", "Yellow", "White", "Grey", "Blue", "Turquoise", "Green"],
       feathercolor:["Burgundy", "Maroon", "Red", "Vermillion", "Orange", "Peach", "Yellow", "Light Yellow", "Parrot green", "Green", "Forest green", "Bottle green", "Teal", "Turquoise", "Cyan", "Ultramarine blue", "Dust blue", "Royal blue", "Navy blue", "Denim blue", "Black", "White", "Brown", "Gray"],
       age:[],
       specialFeature:["Excellent vision", "Neon", "Metallic", "Can Talk", "Can't fly", "Huge wings", "Predator", "A leg is missing", "Beak is missing", "Blind", "A hybrid species"]
   }
};

for (let i = 1; i <= 25; ++i) {
    animal.tiger.age.push(i);
}
for (let i = 1; i <= 19; ++i) {
    animal.lion.age.push(i);
}
for (let i = 1; i <= 10; ++i) {
    animal.rabbit.age.push(i);
}
for (let i = 2; i <= 38; i++) {
    animal.cat.age.push(i);
}
for (let i = 1; i <= 30; ++i) {
    animal.dog.age.push(i);
}
for (let i = 20; i <= 80; i++) {
    animal.elephant.age.push(i);
}
for (let i = 5; i <= 20; i++) {
    animal.fish.age.push(i);
}
for (let i = 5; i <= 60; i++) {
    animal.bird.age.push(i);
}

function randomize_object(key) {
    const keys = Object.keys(key);
    const randomindex = Math.floor(Math.random() * keys.length);
    const randomkey = keys[randomindex];
    
    console.log("Your pet is a " + randomkey + "!");
    return key[randomkey];
}

function randomize_array(arr) {
    const randomindex = Math.floor(Math.random() * arr.length);
    const randomitem = arr[randomindex];
    
    return randomitem;
}

function printkeys(obj) {
    const keys = Object.keys(obj);
    
    keys.forEach(function(key){
       const arrayforthiskey = obj[key];
       const randompick = randomize_array(arrayforthiskey);
       
       console.log(key + ":", randompick);
    });
    
    return obj;
}

console.log("Welcome to Pet.io! Your pet is...");
const pet = randomize_object(animal);
printkeys(pet);
console.log("COOL PET!");
