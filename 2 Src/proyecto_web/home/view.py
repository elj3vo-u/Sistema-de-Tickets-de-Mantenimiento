from flask import Blueprint, render_template

home = Blueprint('home', __name__)

@home.route('/')
def home_root():
    return render_template('home/home.html')
  
@home.route('/about/')
def about():
    return render_template('about/about.html')