clear all

% AT THE WALLET
  G = 3;                       % fixed generator the whole world knows
  n = 13;                      % prime order of the group the whole world knows
  k = 10;                      % random nonce, created fresh per tx by wallet
  d = 4;                       % private key (kept secret!)
  tx = "input and output";     % The actual transaction spending bitcoin
  txid = hash("sha256", tx);   % The hash of the (SegWit) transaction
  z = mod(double(txid(1)), n); % hash reduced modulo n (not real, done for this example)

  Q = mod(d * G, n);               % public key from private key
  r = mod(k * G, n);               % signature part 1
  [~, k_inv] = gcd(k, n);          % k_inv corresponds to 1/k
  s = mod(k_inv * (z + r * d), n); % signature part 2

% THE WALLET BROADCASTS: (tx, Q, r, s)

% AT THE MINER/NODE
  txid = hash("sha256", tx);   % Calculate hash like above
  z = mod(double(txid(1)), n); % reduce the hash like above

  [~, s_inv] = gcd(s, n);                    % s_inv corresponds to 1/s
  X = mod(z * s_inv * G + r * Q * s_inv, n); % verify using (tx, Q, r, s)
  if (X == r)
    disp("GOOD: valid signature")
  else
    disp("BAD: invalid signature")
  endif
