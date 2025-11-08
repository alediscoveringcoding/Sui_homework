My process: 
1. I ran the sui move build command in wls
2. i used the sui client publish --gas-budget 10000000 
3. I created a counter 
sui client call \
    --package 0xcabd0086c1a745c977e4a766d16a370ca0ec24498978e3e635f6662f3e24d9b3 \
    --module counter \
    --function create_counter \
    --gas-budget 10000000

4. I checked the objects sui client objects
5. I incremented the counter sui client call \
    sui client call \
  --package 0xcabd0086c1a745c977e4a766d16a370ca0ec24498978e3e635f6662f3e24d9b3 \
  --module counter \
  --function increment \
  --args 0x80e466514aaea97de62fde0596769772efbcab856fcb333225cec20ccd9f017d \
  --gas-budget 1000000


!!!! MY package ID
0xcabd0086c1a745c977e4a766d16a370ca0ec24498978e3e635f6662f3e24d9b3

![alt text](image.png)
