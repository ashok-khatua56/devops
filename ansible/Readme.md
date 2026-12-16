Ansible:=>
=======
sudo apt install ansible -y
ansible --version
1.Create Inventory File-
touch hosts
	[local]
	localhosts ansible_connection=local
ansible all -i hosts -m ping
2.Create Playbook file
touch create_file.yml
	---
	- name:Create a file using environment path
	  hosts: local
	  task: 
	    - name: Create ansible_file.txt
	      file:
		path: "{{ansible_env.HOME }}/ansible_file.txt"	
		state: touch
		mode: '0644'
ansible-playbook -i hosts create_file.yml

Roles:
=====
ansible-galaxy init nginx-role

#secret vault password= 12345
