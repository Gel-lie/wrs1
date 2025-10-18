# chatbot.py
from flask import Flask, request, jsonify
import re
import random

app = Flask(__name__)

# --- INTENTS DATABASE ---
intents = {
  "intents": [
    {
      "tag": "greeting",
      "patterns": ["hi", "Hi", "HI", "hI", "Hi!", "hi!", "Hii", "Hiii", "hii", "hi po", "Hi po", "hi poh", "hi poh!", "hi po!", "hii po", "Hii po", "HI PO", "HiPO", "hiPO!",
"hello", "Hello", "HELLO", "helloo", "helo", "heloo", "hellooo", "hello po", "Hello po", "helo po", "hello poh", "hello poh!", "hellow", "hellow po", "Helloo!", "HeLLo!", "hElLo", "HELLO!",
"hey", "Hey", "HEY", "heyy", "heyyy", "heyyyy", "hey po", "Hey po", "heyy po", "hey poh", "hey!!", "hey!", "hey there!", "hey po!", "hEy", "HeY!",
"yo", "Yo", "YO", "yo!", "Yo!", "YoYo", "yo po", "yo poh", "yoh!", "yoo!", "YoPo!", "Yo po!", "YO!!",
"good morning", "Good Morning", "GOOD MORNING", "gud morning", "gud moring", "goood morning", "good morning po", "Good morning po", "gud morning po", "good mornin po", "good mOrNiNg", "GOod mORNing", "gUd mOrNiNg", "good morning!",
"good afternoon", "Good Afternoon", "GOOD AFTERNOON", "gud afternoon", "good afternun", "good afternon", "good afternoon po", "Good afternoon po", "gud afternoon po", "goOD aFTErnoOn", "good afternoon!", "GOOD AFTERNOON!",
"good evening", "Good Evening", "GOOD EVENING", "Gud Evening", "good evenin", "good evening po", "Good evening po", "Gud evening po", "evening po", "GoOd EveNinG", "good evening!", "GOOD EVENING!",
"good night", "Good Night", "GOOD NIGHT", "gn", "GN", "Gud Nyt", "Good night po", "good nyt po", "gud nyt", "good night!", "GOOD NIGHT!",
"kamusta", "Kamusta", "KAMUSTA", "kumusta", "Kumusta", "KUMUSTA", "musta", "Musta", "MUSTA", "musta po", "kamusta po", "kumusta po", "musta na", "Kamusta ka", "Kamusta na", "Kumusta ka na", "Kumusta na po", "mMusta", "mmmusta", "mmMusta",
"magandang umaga", "Magandang Umaga", "MAGANDANG UMAGA", "magandang umaga po", "Magandang umaga po", "mgaandang umga", "magndang umaga", "mgaNdang uMAga", "magndAng UmAgA",
"magandang hapon", "Magandang Hapon", "MAGANDANG HAPON", "magandang hapon po", "Magandang hapon po", "magndang hapon", "mgaNdanG hAPOn",
"magandang gabi", "Magandang Gabi", "MAGANDANG GABI", "magandang gabi po", "Magandang gabi po", "magndang gabi", "mggandang gabi", "MaGaNdAng gAbi",
"greetings", "Greetings", "GREETINGS", "greetings po", "greetings poh", "greetz", "Gretings",
"welcome", "Welcome", "WELCOME", "Welcome po", "welcome po", "welkam", "welcum", "welcom po", "welkam po", "welkom",
"anong balita", "Anong Balita", "ANONG BALITA", "mustang araw mo", "musta araw mo", "kamusta araw mo", "kamusta ka", "kumusta ka", "kamusta ka po",
"pasensya na", "patawad", "excuse me", "Excuse Me", "EXCUSE ME", "excuse me po", "excuse po", "pasensya na po", "Pasensya po", "Excuse po",
"help", "Help", "HELP", "help po", "helpp", "halp", "plz help", "pls help", "paki help", "pakihelp", "pahingi ng tulong", "patulong", "Patulong", "PATULONG", "pahelp", "Pahelp", "PAHELP", "pa help", "pa Help", "pahlep", "pahulp", "patuLong",
"tulong", "Tulong", "TULONG", "tulong po", "tulong poh", "patulong po", "paki tulong", "paki tulong po", "tulungan mo ako", "Tulungan mo ako", "TULUNGAN MO AKO", "tulungan mo ako po", "paki tulungan ako",
"can you help me", "Can You Help Me", "CAN YOU HELP ME", "can u help me", "pwede mo ba akong tulungan", "Pwede mo ba akong tulungan", "PWEDE MO BA AKONG TULUNGAN", "pde mo ba ako tulungan", "pwede po ba tulong", "pwede po ba kayo tumulong", "pede po bang tulungan nyo ako", "paki tulong naman", "paki tulong naman po",
"need help", "Need Help", "NEED HELP", "kailangan ko ng tulong", "Kailangan ko ng tulong", "KAILANGAN KO NG TULONG", "kailangan ng tulong", "kailangan ko tulong", "kelangan ng tulong", "kailangan ko ng help",
"ask", "Ask", "ASK", "ask po", "ask?", "Ask?", "gusto ko magtanong", "Gusto ko magtanong", "GUSTO KO MAGTANONG", "pwede magtanong", "Pwede magtanong", "PWEDE MAGTANONG", "pwede po magtanong", "pde magtanong", "pwede ako magtanong", "may itatanong lang", "May itatanong lang",
"hi there", "Hi There", "HI THERE", "hi_there", "hi-there", "hi there po", "hi there!", "hi ther",
"hello there", "Hello There", "HELLO THERE", "hello there po", "hello_there", "hello-there",
"hey there", "Hey There", "HEY THERE", "hey there po", "hey_there", "hey-there",
"good day", "Good Day", "GOOD DAY", "good_day", "good-day", "magandang araw", "Magandang Araw", "MAGANDANG ARAW", "magandang araw po",
"morning", "Morning", "MORNING", "mornin", "mornin po", "morn", "morn po",
"afternoon", "Afternoon", "AFTERNOON", "hapon", "Hapon", "HAPON", "hapon po", "gud afternun po",
"evening", "Evening", "EVENING", "gabi", "Gabi", "GABI", "gabi po", "good eves", "goodeve", "good eve po",
"yo!", "hey!!", "hi!!", "hello??", "hi??", "hey??", "hello po??", "kamusta??", "patulong??", "pahelp??", "pls help??", "help??",
"GOod mORNing", "goOD aFTErnoOn", "GoOd EveNinG", "hElLo", "HeLLo", "HeY", "yO", "gUd MoRnIn", "hI", "HeLp", "Plz HeLp", "hELp Me", "HeLp mE",
"mgaNdang uMAga", "mgaNdanG hAPOn", "MaGaNdAng gAbi", "pAkI tULonG", "paHeLp", "kAmuSta", "KuMuSta", "mUsTa", "TuLoNg"
],
      "responses": ["Good day, Mam/Sir, How can I help you today?"]
    },
    {
      "tag": "pricing",
      "patterns": ["price", "cost", "how much", "product price"],
      "responses": ["Our products vary in price. Could you please specify the product name?"]
    },
    {
      "tag": "product",
      "patterns": ["bottle", "container", "containers", "bottles", "dipenser", "dispensers"],
      "responses": ["5 Gallons Slim: P 250.00"
      " 5 Gallons Round: P 250.00"]
    },
    {
      "tag": "opening_hours",
      "patterns": ["opening hours", "time open", "what time you open", "schedule"],
      "responses": ["We are open from 8:00 AM to 8:00 PM, Monday to Saturday."]
    },
    {
      "tag": "rewards",
      "patterns": ["points", "rewards", "how does the point system work"],
      "responses": ["Our pointing system allows you to earn points for every purchase. Points can be redeemed for discounts or gifts."]
    },
    {
      "tag": "direct_message",
      "patterns": ["chat with agent", "need assistance", "talk to human", "message support"],
      "responses": ["Please chat with us in Live Chat for more personal inquiries or detailed assistance."]
    }
  ]
}

# --- SIMPLE MATCHING FUNCTION ---
def get_response(user_input):
    user_input = user_input.lower()
    for intent in intents["intents"]:
        for pattern in intent["patterns"]:
            if re.search(r"\b" + re.escape(pattern) + r"\b", user_input):
                return random.choice(intent["responses"])
    return "I'm sorry, I didn’t quite understand that. Could you rephrase?"

# --- API ENDPOINT ---
@app.route('/chat', methods=['POST'])
def chat():
    data = request.get_json()
    message = data.get('message', '')
    reply = get_response(message)
    return jsonify({'reply': reply})

# --- RUN SERVER ---
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
