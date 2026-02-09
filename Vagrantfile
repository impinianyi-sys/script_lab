# frozen_string_literal: true

# VirtualBox + Vagrant lab definition
# Scaling is controlled via environment variables:
#   UBUNTU_COUNT, WIN10_COUNT, WIN2022_COUNT

UBUNTU_COUNT = (ENV.fetch('UBUNTU_COUNT', '1')).to_i
WIN10_COUNT = (ENV.fetch('WIN10_COUNT', '1')).to_i
WIN2022_COUNT = (ENV.fetch('WIN2022_COUNT', '1')).to_i

UBUNTU_BOX = ENV.fetch('UBUNTU_BOX', 'ubuntu/jammy64')
WIN10_BOX = ENV.fetch('WIN10_BOX', 'gusztavvargadr/windows-10')
WIN2022_BOX = ENV.fetch('WIN2022_BOX', 'gusztavvargadr/windows-server-2022-standard')
OPENWRT_BOX = ENV.fetch('OPENWRT_BOX', 'openwrt/openwrt')

Vagrant.configure('2') do |config|
  config.vm.provider :virtualbox do |vb|
    vb.linked_clone = true
  end

  config.vm.define 'openwrt' do |router|
    router.vm.box = OPENWRT_BOX
    router.vm.hostname = 'openwrt'

    # Three isolated LANs (internal networks)
    router.vm.network 'private_network', virtualbox__intnet: 'lan-ubuntu'
    router.vm.network 'private_network', virtualbox__intnet: 'lan-win10'
    router.vm.network 'private_network', virtualbox__intnet: 'lan-win2022'

    router.vm.provider :virtualbox do |vb|
      vb.name = 'openwrt'
      vb.memory = 256
      vb.cpus = 1
    end

    router.vm.provision 'shell', path: 'scripts/openwrt-provision.sh'
  end

  UBUNTU_COUNT.times do |i|
    vm_name = "ubuntu-#{i + 1}"
    config.vm.define vm_name do |node|
      node.vm.box = UBUNTU_BOX
      node.vm.hostname = vm_name
      node.vm.network 'private_network', type: 'dhcp', virtualbox__intnet: 'lan-ubuntu'

      node.vm.provider :virtualbox do |vb|
        vb.name = vm_name
        vb.memory = 2048
        vb.cpus = 2
      end
    end
  end

  WIN10_COUNT.times do |i|
    vm_name = "win10-#{i + 1}"
    config.vm.define vm_name do |node|
      node.vm.box = WIN10_BOX
      node.vm.hostname = vm_name
      node.vm.network 'private_network', type: 'dhcp', virtualbox__intnet: 'lan-win10'

      node.vm.provider :virtualbox do |vb|
        vb.name = vm_name
        vb.memory = 4096
        vb.cpus = 2
      end
    end
  end

  WIN2022_COUNT.times do |i|
    vm_name = "win2022-#{i + 1}"
    config.vm.define vm_name do |node|
      node.vm.box = WIN2022_BOX
      node.vm.hostname = vm_name
      node.vm.network 'private_network', type: 'dhcp', virtualbox__intnet: 'lan-win2022'

      node.vm.provider :virtualbox do |vb|
        vb.name = vm_name
        vb.memory = 4096
        vb.cpus = 2
      end
    end
  end
end
