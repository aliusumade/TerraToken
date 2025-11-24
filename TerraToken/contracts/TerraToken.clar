;; TerraToken - SIP-010 Compliant Fungible Token
;; A complete fungible token implementation for Stacks blockchain

;; SIP-010 Trait Definition
(define-trait sip-010-trait
  (
    (transfer (uint principal principal (optional (buff 34))) (response bool uint))
    (get-name () (response (string-ascii 32) uint))
    (get-symbol () (response (string-ascii 32) uint))
    (get-decimals () (response uint uint))
    (get-balance (principal) (response uint uint))
    (get-total-supply () (response uint uint))
    (get-token-uri () (response (optional (string-utf8 256)) uint))
  )
)

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-token-owner (err u101))
(define-constant err-insufficient-balance (err u102))
(define-constant err-invalid-amount (err u103))

;; Token Configuration
(define-constant token-name "TerraToken")
(define-constant token-symbol "TERRA")
(define-constant token-decimals u6)
(define-constant token-uri (some u"https://terratoken.io/metadata.json"))

;; Total supply: 1,000,000,000 TERRA (with 6 decimals)
(define-constant total-supply u1000000000000000)

;; Data Variables
(define-data-var token-total-supply uint total-supply)

;; Data Maps
(define-map balances principal uint)
(define-map allowances {owner: principal, spender: principal} uint)

;; Initialize contract with total supply to contract owner
(map-set balances contract-owner total-supply)

;; SIP-010 Functions

;; Transfer tokens
(define-public (transfer (amount uint) (sender principal) (recipient principal) (memo (optional (buff 34))))
  (begin
    (asserts! (is-eq tx-sender sender) err-not-token-owner)
    (asserts! (> amount u0) err-invalid-amount)
    (let
      (
        (sender-balance (get-balance-of sender))
      )
      (asserts! (>= sender-balance amount) err-insufficient-balance)
      (map-set balances sender (- sender-balance amount))
      (map-set balances recipient (+ (get-balance-of recipient) amount))
      (print {type: "transfer", sender: sender, recipient: recipient, amount: amount, memo: memo})
      (ok true)
    )
  )
)

;; Get token name
(define-read-only (get-name)
  (ok token-name)
)

;; Get token symbol
(define-read-only (get-symbol)
  (ok token-symbol)
)

;; Get token decimals
(define-read-only (get-decimals)
  (ok token-decimals)
)

;; Get balance of account
(define-read-only (get-balance (account principal))
  (ok (get-balance-of account))
)

;; Get total supply
(define-read-only (get-total-supply)
  (ok (var-get token-total-supply))
)

;; Get token URI
(define-read-only (get-token-uri)
  (ok token-uri)
)

;; Helper Functions

;; Internal function to get balance
(define-private (get-balance-of (account principal))
  (default-to u0 (map-get? balances account))
)

;; Mint new tokens (only contract owner)
(define-public (mint (amount uint) (recipient principal))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (> amount u0) err-invalid-amount)
    (map-set balances recipient (+ (get-balance-of recipient) amount))
    (var-set token-total-supply (+ (var-get token-total-supply) amount))
    (print {type: "mint", recipient: recipient, amount: amount})
    (ok true)
  )
)

;; Burn tokens
(define-public (burn (amount uint))
  (let
    (
      (sender-balance (get-balance-of tx-sender))
    )
    (asserts! (> amount u0) err-invalid-amount)
    (asserts! (>= sender-balance amount) err-insufficient-balance)
    (map-set balances tx-sender (- sender-balance amount))
    (var-set token-total-supply (- (var-get token-total-supply) amount))
    (print {type: "burn", sender: tx-sender, amount: amount})
    (ok true)
  )
)

;; Transfer from allowance
(define-public (transfer-from (amount uint) (owner principal) (recipient principal))
  (let
    (
      (allowance-amount (get-allowance owner tx-sender))
      (owner-balance (get-balance-of owner))
    )
    (asserts! (> amount u0) err-invalid-amount)
    (asserts! (>= allowance-amount amount) err-insufficient-balance)
    (asserts! (>= owner-balance amount) err-insufficient-balance)
    (map-set allowances {owner: owner, spender: tx-sender} (- allowance-amount amount))
    (map-set balances owner (- owner-balance amount))
    (map-set balances recipient (+ (get-balance-of recipient) amount))
    (print {type: "transfer-from", owner: owner, spender: tx-sender, recipient: recipient, amount: amount})
    (ok true)
  )
)

;; Approve spender
(define-public (approve (spender principal) (amount uint))
  (begin
    (asserts! (> amount u0) err-invalid-amount)
    (map-set allowances {owner: tx-sender, spender: spender} amount)
    (print {type: "approve", owner: tx-sender, spender: spender, amount: amount})
    (ok true)
  )
)

;; Get allowance
(define-read-only (get-allowance (owner principal) (spender principal))
  (default-to u0 (map-get? allowances {owner: owner, spender: spender}))
)

;; Get contract owner
(define-read-only (get-contract-owner)
  (ok contract-owner)
)