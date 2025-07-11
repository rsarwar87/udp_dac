
import socket
import struct
import time
import numpy as  np

# Create UDP socket
sock = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)

# Enable broadcast
sock.setsockopt(socket.SOL_SOCKET, socket.SO_BROADCAST, 1)

# Bind to fixed sender port
source_ip = '10.0.0.102'
source_port = 32101
sock.bind((source_ip, source_port))

# Broadcast address and destination port
dest_ip = '10.0.0.255'   # Replace with your subnet broadcast address
dest_port = 32101

# Create list of 121 16-bit unsigned integers
# Example: [0, 1, 2, ..., 120]
data_list = list(range(121))
data_list[0] = 376
data_list = np.array(data_list, dtype=np.uint16)
print(data_list)

try:
    while True:
        # Pack as 121 16-bit unsigned integers in network byte order
        data_list = data_list + 1
        data_list[0] = 376
        packet = struct.pack('!' + 'H' * len(data_list), *data_list)

        # Send the packet
        sock.sendto(packet, (dest_ip, dest_port))
        print(f"Sent packet with {len(data_list)} elements")

        # Wait 1 second
        time.sleep(1/1000000)

except KeyboardInterrupt:
    print("Stopped by user.")

finally:
    sock.close()
