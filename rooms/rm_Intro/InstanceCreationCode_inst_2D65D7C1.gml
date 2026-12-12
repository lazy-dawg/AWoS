messages = [ 
"",    
@"read ETP_20XX07XX_18XX.enc
Accessing File: ETP_20XX07XX_18XX.enc
Password: **************
Decrypting...",
@">-ENCRYPTED TRANSMISSION:
|
|-was R&D testing new weapon
|-test crew went unresponsive 2 hrs ago
|-immediate response required
|-QRF dispatched
|-need this on the dl
|-patching in satellite feed 
|-and pilot crtls to ur desk
|-get it done.
|
>-END TRANSMISSION
",
@"1 Attachment(s) are connected
Would you like to view? Y/N
            
         
Y",
@"play BB_SAT2_20XX07XX_19XX.mp4",
""
]

reg_type_speed = 0.2;
line_pause = 30;

finish = function() {
    room_goto(rm_Playroom);
}