#This program is originally written in Tranquility, a language created by Professor Brian Stuart at Drexel University. This is the main programming language used in the CS-164 course. 

var state, trans, tim, tim1, tim3, tukimg, actimg

fun init(){
	state: 0
	trans: 0
	html("<head>")
	html("<style>")
	html("body {font-family: Tahoma, sans-serif; background-color: #432fb5;}")
    	html("button {border: none; border-radius: 10px; padding: 10px; margin: 10px; background-color: #ffa3b1; font-size: 20px; color: white;}")
	html("button:hover {color: #ffa3b1; background-color: white;}")
	html("a {position: relative; top: 20px; color: white; font-size: 16px;}")
	html("a:hover {color: #ffc20e;}")
	html(" img {display: block;}")
	html("</style>")
	html("<title>Tuk the Monkey</title>")
	html("</head>")
	html("<body>")
	html("<center>")
	tukimg: makeimg()
	actimg: makeimg()
	setimg(.tukimg, "normal.png")
	setimg(.actimg, "blank.png")
	html("<br>")
	html("<br>")
	button("Pat", pat)
	button("Banana chips",banana)
	button("Hoodie",hoodie)
	button("Skateboard",skate)
	button("CS-164 assignment",homework)
	button("Bed",bed)
	html("<br>")
	html("<a href='./pest-doc.html' target='_blank'>View documentation &rarr;</a>")
	html("<br>")
	html("</body>")
	html("</center>")
        randomstate()
        tim: timer(2000, displaystate)
}

fun randomstate() {
        state: random(5)
        state: .state + 1
}

fun pat(){
	trans: 1
	setimg(.actimg, "pat.png")
	tim3: timer(250, displaytrans)
}

fun banana(){
	if (.state==3) {
		trans: 7
	}
	else {
        	trans: 2
	}
        setimg(.actimg, "banana.png")
        tim3: timer(250, displaytrans)
}

fun hoodie(){
        trans: 3
        setimg(.actimg, "hoodie.png")
        tim3: timer(250, displaytrans)
}

fun skate(){
	if (.state==3) {
		trans: 7
	}
	else if (.state==4) { 
		trans: 7
	}
	else {
		trans: 4
	}
        setimg(.actimg, "skateboard.png")
        tim3: timer(250, displaytrans)
}

fun homework(){
        if (.state==1) {
                trans: 5
        }
        else if (.state==4) {
                trans: 5
        }
        else {
                trans: 7
 }
        setimg(.actimg, "cs164.png")
        tim3: timer(250, displaytrans)
}


fun bed(){
        if (.state==2) {
                trans: 7
        }
        else {
                trans: 6
        }
        setimg(.actimg, "bed.png")
        tim3: timer(250, displaytrans)
}



fun displaystate() {
	setimg(.actimg, "blank.png")
	if (.state==1) {
	setimg(.tukimg, "bored.png")
 }
        else if (.state==2) {
	setimg(.tukimg, "hungry.png")
 }
        else if (.state==3) {
	setimg(.tukimg, "sleepy.png")
 }
        else if (.state==4) {
        setimg(.tukimg, "cold.png")
 }
        else if (.state==5) {
        setimg(.tukimg, "stressed.png")
 }
}

fun displaytrans() {
	stoptimer(.tim)
	stoptimer(.tim3)
	if (.trans==1) {
        setimg(.tukimg, "satisfied.png")
 }
        else if (.trans==2) {
        setimg(.tukimg, "eat.png")
 }
        else if (.trans==3) {
        setimg(.tukimg, "flexsweater.png")
 }
        else if (.trans==4) {
        setimg(.tukimg, "skate.png")
 }
        else if (.trans==5) {
        setimg(.tukimg, "hw.png")
 }
        else if (.trans==6) {
        setimg(.tukimg, "sleep.png")
 }
        else if (.trans==7) {
        setimg(.tukimg, "reject.png")
 }
	tim1: timer(750, handlecase)
}

fun handlecase() {
        if (.trans==1) {
        	if (.state==1) {
                	state: 3
 		}
       		else if (.state==5) {
                	randomstate()
 		}
		displaystate()
 	}
        else if (.trans==2) {
        	if (.state==1) {
                	randomstate()
 		}
        	else if (.state==2) {
                	state: 3
 		}
        	else if (.state==4) {
                	randomstate()
        	}
        	else if (.state==5) {
                	randomstate()
 		}
        	displaystate()
 	}
        else if (.trans==3) {
                if (.state==1) {
        	        randomstate()
 		}
        	else if (.state==4) {
                	randomstate()
 		}
	        else if (.state==5) {
        	        randomstate()
 		}
        	displaystate()
 	}
        else if (.trans==4) {
                if (.state==1) {
                	randomstate()
 		}
        	else if (.state==5) {
                	randomstate()
 		}
        	displaystate()
 	}
        else if (.trans==5) {
		if (.state==1) {
                        state: 5
		}
        	displaystate()
 	}
        else if (.trans==6) {
                if (.state!=2) {
                	randomstate()
		 }
        	displaystate()
 	}
        else if (.trans==7) {
        	displaystate()
 	}
}
