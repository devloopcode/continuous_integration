install:
	python -m pip install -r requirements.txt
	

run:
	python hello.py


test:
	python -m pytest test_hello.py
	
lint:
	flake8 .

format:
	black .

