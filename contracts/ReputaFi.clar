;; ReputaFi - Next-Generation Social Reputation & Content Monetization Hub
;;
;; Summary:
;; ReputaFi revolutionizes digital content creation by establishing a trustless,
;; Bitcoin-backed ecosystem where creators earn based on community validation and
;; content quality metrics. Stake to participate, curate to prosper.
;;
;; Description:
;; ReputaFi transforms how digital communities value and reward quality content
;; through a sophisticated reputation-based economy. Built on Stacks with Bitcoin
;; security, the protocol leverages cryptoeconomic incentives to foster authentic
;; engagement while combating spam and low-quality content. Users build verifiable
;; reputation through meaningful contributions, earn BTC-denominated rewards via
;; community curation, and participate in a self-governing ecosystem that prioritizes
;; substance over noise. The platform's unique staking mechanism ensures skin-in-the-game
;; participation while its algorithmic quality scoring creates fair value distribution.

;; CONSTANTS & ERROR DEFINITIONS

(define-constant contract-owner tx-sender)

;; Error constants for comprehensive error handling
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-insufficient-funds (err u103))
(define-constant err-unauthorized (err u104))
(define-constant err-invalid-amount (err u105))
(define-constant err-self-interaction (err u106))
(define-constant err-already-voted (err u107))
(define-constant err-invalid-score (err u108))
(define-constant err-stake-required (err u109))
(define-constant err-cooldown-active (err u110))
(define-constant err-invalid-input (err u111))

;; PROTOCOL CONFIGURATION VARIABLES

(define-data-var contract-enabled bool true)
(define-data-var min-stake-amount uint u1000000) ;; 1 STX minimum stake
(define-data-var reputation-multiplier uint u100)
(define-data-var content-reward-pool uint u0)
(define-data-var platform-fee-rate uint u50) ;; 0.5% platform fee

;; CORE DATA STRUCTURES

;; User profile and reputation tracking
(define-map users
  principal
  {
    reputation-score: uint,
    total-content: uint,
    total-earnings: uint,
    stake-amount: uint,
    last-action-block: uint,
    verified: bool,
    join-block: uint,
  }
)

;; Content metadata and performance metrics
(define-map content
  uint
  {
    creator: principal,
    content-hash: (string-ascii 64),
    title: (string-utf8 100),
    category: (string-ascii 20),
    timestamp: uint,
    total-votes: uint,
    positive-votes: uint,
    quality-score: uint,
    reward-claimed: bool,
    stake-backing: uint,
  }
)

;; Voting records with stake-weighted influence
(define-map votes
  {
    content-id: uint,
    voter: principal,
  }
  {
    vote-type: bool, ;; true = upvote, false = downvote
    stake-weight: uint,
    timestamp: uint,
  }
)

;; Social graph connections
(define-map user-following
  {
    follower: principal,
    following: principal,
  }
  bool
)