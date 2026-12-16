AWS Commands:
============
ssh -i "Path of the .pem file" username@ipAdress 
If permission denied in windows system then
icacls "Your .pem file name"
icacls 	"Your .pem file name" /inheritance:r
icacls "Your .pem file name" /remove:g "Administrators" "SYSTEMS", "USER"
icacls "Your .pem file name" /grant:r "$($env:Username):R"

Apache Web Server:
=================
sudo yum install httpd
sudo systemctl start httpd
sudo systemctl enable httpd
Add your project inside /var/www/html/
sudo systemctl stop httpd
sudo systemctl disable httpd

NGINX Web Server:
================
sudo yum update -y
sudo dnf install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx
sudo systemctl status nginx
sudo systemctl stop nginx
sudo systemctl restart nginx

Node Set up:
===========
curl -fsSl https://rpm.nodesource.com/setup_20.x | sudo bash -
sudo dnf install nodejs -y
scp -i "path of your .pem file" -r "path of your nodejs project files" ec2-user@ipAddress:/home/ec2-user
cd "To your project path"
npm i
sudo npm install -g pm2
pm2 start index.js
pm2 startup
pm2 save
pm2 status

Configure nginx:
sudo nano /etc/nginx/nginx.conf
	location / {
        proxy_pass http://localhost:5000; #Your node server port
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
    }
Add these lines of code after /etc/nginx/default.d/*.conf;
