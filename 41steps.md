# Doing Admins in less than 41 steps ...


This is the main objective of our technology plateform ...

so we gamify the problem, you can earn cryptostep eachtime you do admin !





### Ex: Sunrise simcard ordering

see : [telcorp](telcorp.md)


### Ex: Dossier Saisie office des poursuites

#### 2020.07.21.18.29.02:

1. pickup mail
2. screen Tax / ODP relative mails
3. find letter (following up yesterday call)
4. try to find electronic version of form on vd.ch
5. https://www.vd.ch/odp Error 404 !
6. get scanner
7. start laptop,
8. connect to WiFi and mount ocean disk
9. power scanner and connect to USB hub
10. un bind form, and place on scanner hit scan ... (Error: no computer detected)
11. on laptop site try to install printer ... (nothing there)
12. find HP app ... it detect the printer and said it was ready
13. try to get the printer on wireless network ... browser menu "wireless ON"
14. no network detected
15. reset network parameter on printer (same problem)
16. menu WPS don't work Huawei's wifi hotspot
17. login to router admin page, look for WPS setup (not found)
18. try USB without hub... and preview with HP app : it worked !
19. scan ... oups Letter mode !
20. rescan in A4 mode
21. add page ... scan rest ...
22. save as PDF and copy it on ocean
23. look for Chantal Espinosa Diaz contact info
24. found OPOL url: https://www.vd.ch/toutes-les-autorites/ordre-judiciaire-vaudois-ojv/offices-des-poursuites/ouest-lausannois/
25. recover pdfedit command line, copy pdf in ~/Documents
26. open form in pdfedit
27. look for C permit
28. pdf edit crashed (segmentation fault!)
29. start again, with more frequent backup :)
30. crash again !
31. check for update ... (update button failed (Launch Failed)
32. check xdg-open https://code-industry.net/free-pdf-editor/?-update&x&ver=4382)
33. download Ubuntu 18.x version (at 9KB/s !)
34. start new /mnt/usb/opt/master-pdf-editor-5/masterpdfeditor5
35. shoot need Qt5.9.8 (got Qt5.9.5 !)
36. oh it inserts a watermark !
37. change watermark
38. redo the form
39. added àéô accents
40. locate signature's PNG
41. insert it in the PDF
42. switched to non-business signature!
43. getting tax doc
44. scan them
45. correct spelling error at pensions alimentaires
46. internet down !
47. got a pensil to mark the list "pieces à joindre"
48. write lettre explicative
49. get letter template + css
50. run moustache + pandoc
51. creation of pdf failed
52. correct $PATH to include /snap/bin
53. copy pdflatex to ~/bin/
54. run build.sh
55. 2nd spelling corrections
56. re build
57. scan more documents
58. demande d'attestation de loyer
59. reponse email pour ajuster demande pour les 3 derniers mois !
60. write email to info.opol@vd.ch w/ first set (https://cloudflare-ipfs.com/ipfs/QmPDqbuQifw2pjFY7MfQ9jd4H5HapcaGdy9TtUuXhXLwHo)
61. add new scanned docs to pieces jointes update mutables
62. mail bounced error in email
62. asked for a better email
63. upload files to ipfs
64. resend email (forgot attachement)
65. login usb bank
66. get reader
67. get card, check battery
68. go usb.com/ch ... login -> time out
69. "continue w/ login ... Details incomplete or incorrect Enter your contract number.  Re-enter. (form was not visible!)
70. get command for mount private drive for keepass
71. mount it w/ ~/private/bin/gocryptfs $PRIVATE ~/private -o nonempty
72. oops Password incorrect !
73. mount secure drive for keys
74. start keepass2
75. login on USB ... failed
76. no login input form !
77. slow connection has to redo it
78. make payement ... failed
79. look for statement : no statement (oops was under assets)
80. found them is bank documents (ubs safe)
81. select last 4, download
82. made 50CHF emolument payment to test
83. redo the 25K payment ... flagge for extra fee -> cancel
84. make a transfer of 32K to allow payment from normal account
85. send a notification to Chantal Espinosa for a tomorrow payement
86. scanned tax doc ---> crash scanner can't reboot (error code 0X02A562ED SMLMODULE C) -> pull the plug 

