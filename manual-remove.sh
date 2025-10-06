sudo ip netns del c1
sudo ip netns del c2
sudo ip netns del c3
sudo ip netns del c4
sudo ip netns del isp

sudo ovs-vsctl del-br c1a
sudo ovs-vsctl del-br c1b
sudo ovs-vsctl del-br c2a
sudo ovs-vsctl del-br c2b
sudo ovs-vsctl del-br c2c
sudo ovs-vsctl del-br c3a
sudo ovs-vsctl del-br c4a
sudo ovs-vsctl del-br n1a

sudo docker kill n1a1
sudo docker rm n1a1
sudo docker kill n1a2
sudo docker rm n1a2
sudo docker kill n1a3
sudo docker rm n1a3
sudo docker kill c2b1
sudo docker rm c2b1
sudo docker kill c2c1
sudo docker rm c2c1
sudo docker kill c3a1
sudo docker rm c3a1
sudo docker kill c4a1
sudo docker rm c4a1

sudo docker network rm c1
sudo docker network rm c2
sudo docker network rm c3
sudo docker network rm c4
