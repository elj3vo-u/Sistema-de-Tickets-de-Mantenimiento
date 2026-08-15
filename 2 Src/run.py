from proyecto_web import app

app.run(debug=app.config['DEBUG'],
host=app.config['SERV_NAME'], port=app.config['PORT'])
