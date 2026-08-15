from flask import Blueprint, render_template

user = Blueprint('user', __name__)

@user.route('/usuario/')
def home_user():
    return render_template('user/home_user.html')