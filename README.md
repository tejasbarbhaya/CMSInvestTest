# CMSInvestTest

=================== 
A) Quick Run Steps:

Process 1: Using given CMSInvestTest.zip file

1. Unzipp the "CMSInvestTest.zip" file.
2. Go inside "CMSInvestTest" folder.
3. Open project by double clicking on "CMCInvest.xcodeproj" file.
4. Select your desire simulator from latest xcode 26.0.1.
5. Click "Run" button (Product -> Run) to run the project on simulator.

Process 2: Clone project from Github.

1. Clone project using terminal command -> git clone "https://github.com/tejasbarbhaya/CMSInvestTest.git" (Assuming git setup is already up and running). 
2. Go inside "CMSInvestTest" folder.
3. Open project by double clicking on "CMCInvest.xcodeproj" file.
4. Select your desire simulator from latest xcode 26.0.1.
5. Click "Run" button (Product -> Run) to run the project on simulator. 

===================
B) List of Implemented features

1. Crypto Coins List Screen - It does display list of the crypto coins with row respective required details. (API Integration)
    a. Pull to refresh feature
    b. Proper error handling for network connection with "Retry" mechanism.
    c. Fully Dark / Light mode support for crypto list screen.
    d. Added accessasibility features 
        i.VoiceOver label added == Crypto List screen -> Single Row -> "Symbol" name
        ii. Dynamic Types label == Crypto List screen -> Single Row -> "Symbol" name  
2. Crypto Details Screen - It does display the details of the selected crypto from list screen. (API Integration)
    a.Proper error handling for network call.
    b.Fully Dark / Light mode support for crypto detail screen.
3. Added test cases for "Crypto Coins" list & details screen api model with mock service.


