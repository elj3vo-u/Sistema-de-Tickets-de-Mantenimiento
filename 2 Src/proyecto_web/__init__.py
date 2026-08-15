from flask import *
from flask_cors import *

app = Flask(__name__)

CORS(app)

app.config.from_object('config.BaseConfig')

from proyecto_web.home.view import home 
from proyecto_web.user.view import user

app.register_blueprint(home)
app.register_blueprint(user)


