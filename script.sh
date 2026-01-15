echo "FROM python" > Dockerfile
echo "RUN apt-get update -y" >> Dockerfile
echo "RUN apt-get install -y python3-pip" >>Dockerfile
echo "RUN pip install flask" >> Dockerfile
echo "COPY index.html /home/myapp/templates/" >> Dockerfile
echo "COPY app.py /home/myapp/" >> Dockerfile
echo "EXPOSE 8000" >> Dockerfile
echo "CMD python3 /home/myapp/app.py" >> Dockerfile

docker build -t web .
docker run -d -p 9000:8000 --name web web
docker ps

