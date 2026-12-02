
Vagrant.configure("2") do |config|

  config.vm.box = "ubuntu/jammy64"

  # Ansible Controller
  config.vm.define "ansible-vm" do |ansible|
    ansible.vm.hostname = "ansible-vm"
    ansible.vm.network "private_network", ip: "192.168.100.5"
    ansible.vm.synced_folder "./ansible", "/home/vagrant/ansible"

    ansible.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end

    ansible.vm.provision "shell",
      path: "bootstrap/install-ansible.sh"
  end

  # Swarm Manager
  config.vm.define "manager-vm" do |mg|
    mg.vm.hostname = "mg-vm"
    mg.vm.network "private_network", ip: "192.168.100.10"
    mg.vm.synced_folder "./images", "/home/vagrant/images"

    mg.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end
  end

  # Worker 1
  config.vm.define "worker-vm-1" do |worker1|
    worker1.vm.hostname = "worker-vm-1"
    worker1.vm.network "private_network", ip: "192.168.100.20"
    worker1.vm.synced_folder "./images", "/home/vagrant/images"

    worker1.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end
  end

  # Worker 2
  config.vm.define "worker-vm-2" do |worker2|
    worker2.vm.hostname = "worker-vm-2"
    worker2.vm.network "private_network", ip: "192.168.100.30"
    worker2.vm.synced_folder "./images", "/home/vagrant/images"

    worker2.vm.provider "virtualbox" do |vb|
      vb.memory = 1024
      vb.cpus = 1
    end
  end

end
