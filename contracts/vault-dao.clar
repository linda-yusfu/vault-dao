;; VaultDAO - Community-Driven Treasury Management Protocol

;; Summary
;; VaultDAO is an autonomous treasury management system that empowers communities
;; to collectively control and allocate digital assets through democratic governance,
;; transparent voting mechanisms, and time-locked security features.

;; Description
;; VaultDAO revolutionizes decentralized fund management by creating a trustless
;; environment where community members can deposit assets, earn governance tokens,
;; and participate in strategic decision-making. The protocol features sophisticated
;; proposal systems with built-in safeguards, weighted voting based on stake,
;; and automated execution of community-approved initiatives. Security is paramount
;; with time-locked withdrawals, multi-layered validation, and emergency controls.

;; CONSTANTS & ERROR DEFINITIONS

(define-constant contract-owner tx-sender)

;; Error codes for various failure scenarios
(define-constant err-owner-only (err u100))
(define-constant err-not-initialized (err u101))
(define-constant err-already-initialized (err u102))
(define-constant err-insufficient-balance (err u103))
(define-constant err-invalid-amount (err u104))
(define-constant err-unauthorized (err u105))
(define-constant err-proposal-not-found (err u106))
(define-constant err-proposal-expired (err u107))
(define-constant err-already-voted (err u108))
(define-constant err-below-minimum (err u109))
(define-constant err-locked-period (err u110))
(define-constant err-transfer-failed (err u111))
(define-constant err-invalid-duration (err u112))
(define-constant err-zero-amount (err u113))
(define-constant err-invalid-target (err u114))
(define-constant err-invalid-description (err u115))
(define-constant err-invalid-proposal-id (err u116))
(define-constant err-invalid-vote (err u117))

;; Governance parameters
(define-constant minimum-duration u144) ;; 1 day minimum voting period
(define-constant maximum-duration u20160) ;; 14 day maximum voting period

;; STATE VARIABLES

(define-data-var total-supply uint u0)
(define-data-var minimum-deposit uint u1000000) ;; 1 STX minimum deposit
(define-data-var lock-period uint u1440) ;; ~10 day lock period
(define-data-var initialized bool false)
(define-data-var last-rebalance uint u0)
(define-data-var proposal-count uint u0)

;; DATA STORAGE MAPS

;; Track governance token balances for each user
(define-map balances
  principal
  uint
)

;; Store detailed deposit information with lock mechanics
(define-map deposits
  principal
  {
    amount: uint,
    lock-until: uint,
    last-reward-block: uint,
  }
)

;; Comprehensive proposal data structure
(define-map proposals
  uint
  {
    proposer: principal,
    description: (string-ascii 256),
    amount: uint,
    target: principal,
    expires-at: uint,
    executed: bool,
    yes-votes: uint,
    no-votes: uint,
  }
)

;; Track individual voting records to prevent double-voting
(define-map votes
  {
    proposal-id: uint,
    voter: principal,
  }
  bool
)

;; PRIVATE UTILITY FUNCTIONS

(define-private (is-contract-owner)
  (is-eq tx-sender contract-owner)
)

(define-private (check-initialized)
  (ok (asserts! (var-get initialized) err-not-initialized))
)

(define-private (validate-proposal-id (proposal-id uint))
  (ok (asserts! (<= proposal-id (var-get proposal-count)) err-invalid-proposal-id))
)