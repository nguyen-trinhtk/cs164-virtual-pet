let state = Math.floor(Math.random() * 5) + 1;
let trans = 0;
let tim1, tim2;

function setimg(imgID, source) {
    document.getElementById(imgID).src = source;
}

function randomstate() {
    state = Math.floor(Math.random() * 5) + 1;
}

function pat(){
    trans= 1;
    setimg('actimg', './asset/pat.png');
    tim1 = setTimeout(displaytrans, 250);
}

function banana(){
    if (state==3) {
        trans= 7;
    }
    else {
        trans= 2;
    }
    setimg('actimg', './asset/banana.png');
    tim1 = setTimeout(displaytrans, 250);
}

function hoodie(){
    trans= 3;
    setimg('actimg', './asset/hoodie.png');
    tim1 = setTimeout(displaytrans, 250);
}

function skate(){
    if (state==3) {
        trans= 7;
    }
    else if (state==4) { 
        trans= 7;
    }
    else {
        trans= 4;
    }
    setimg('actimg', './asset/skateboard.png');
    tim1 = setTimeout(displaytrans, 250);
}

function homework(){
    if (state==1) {
        trans= 5;
    }
    else if (state==4) {
        trans= 5;
        }
    else {
        trans= 7;
    }
    setimg('actimg', './asset/cs164.png');
    tim1 = setTimeout(displaytrans, 250);
}


function bed(){
    if (state==2) {
            trans= 7;
    }
    else {
        trans= 6;
    }
    setimg('actimg', './asset/bed.png');
    tim1 = setTimeout(displaytrans, 250);
}



function displaystate() {
    setimg('actimg', './asset/blank.png');
    if (state==1) {
        setimg('tukimg', './asset/bored.png');
    }
    else if (state==2) {
        setimg('tukimg', './asset/hungry.png');
    }
    else if (state==3) {
        setimg('tukimg', './asset/sleepy.png');
    }
    else if (state==4) {
        setimg('tukimg', './asset/cold.png');
    }
    else if (state==5) {
        setimg('tukimg', './asset/stressed.png');
    }
}

function displaytrans() {
    clearTimeout(tim1);
    clearTimeout(tim2);
    if (trans==1) {
        setimg('tukimg', './asset/satisfied.png');
    }
    else if (trans==2) {
        setimg('tukimg', './asset/eat.png');
    }
    else if (trans==3) {
        setimg('tukimg', './asset/flexsweater.png');
    }
    else if (trans==4) {
        setimg('tukimg', './asset/skate.png');
    }
    else if (trans==5) {
        setimg('tukimg', './asset/hw.png');
    }
    else if (trans==6) {
        setimg('tukimg', './asset/sleep.png');
    }
    else if (trans==7) {
        setimg('tukimg', './asset/reject.png');
    }
    tim2 = setTimeout(handlecase, 1000);
}

function handlecase() {
    if (trans==1) {
        if (state==1) {
            state= 3;
        }
        else if (state==5) {
            randomstate();
        }
    displaystate();
    }
    else if (trans==2) {
        if (state==1 || state == 4 || state == 5) {
            randomstate();
        }
        else if (state==2) {
            state= 3;
        }
        displaystate();
    }
    else if (trans==3) {
        if (state==1 || state == 4 || state == 5) {
            randomstate();
        }
        displaystate();
    }
    else if (trans==4) {
        if (state==1 || state == 5) {
            randomstate();
        }
        displaystate();
        }
    else if (trans==5) {
        if (state==1) { 
            state= 5;
        }
        displaystate();
    }
    else if (trans==6) {
        if (state!=2) {
            randomstate();
        }
        displaystate();
    }
    else if (trans==7) {
        displaystate();
    }
}