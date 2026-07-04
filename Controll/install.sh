#!/bin/bash

echo "Python... "
sudo apt install python3 -y

echo "py Flask..."
python3 -m venv venv
sources  venv/bin/activate
pip install flask -y