-- Final Account Balance

-- Given a table containing information about bank deposits and withdrawals made using Paypal, write a query to retrieve the final account balance for each account, taking into account all the transactions recorded in the table with the assumption that there are no missing transactions.

-- Kullanıcıların yatırım ve çekim işlemlerini hesaplayarak son geçerli bakiyesinin hesaplanması istenilmektedir. 

SELECT 
  account_id,
  SUM(CASE WHEN transaction_type = 'Deposit' THEN amount ELSE -amount END) AS final_balance
FROM transactions
GROUP BY account_id;

-- 1. adımda CASE WHEN ile yatırımları (Deposit) artı, çekimleri (Withdrawal) eksi değer olarak alıyoruz.
-- 2. adımda account_id bazında gruplayıp SUM ile toplayarak her kullanıcının en son güncel bakiyesini buluyoruz.
