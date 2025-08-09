;; Title: StacksMart - Next-Generation Commerce Platform
;;
;; Summary:
;; A revolutionary marketplace ecosystem that transforms traditional e-commerce
;; through blockchain-native verification, intelligent auction mechanics, and
;; community-driven reputation systems on the Bitcoin network via Stacks.
;;
;; Description:
;; StacksMart represents the future of digital commerce, combining the security
;; of Bitcoin with the programmability of Stacks to create an unprecedented
;; marketplace experience. Our platform delivers:
;;
;; Built for merchants, buyers, and developers who demand enterprise reliability
;; with decentralized principles, StacksMart eliminates intermediary friction
;; while maintaining the highest standards of security and user experience.

;; SYSTEM CONSTANTS & ERROR DEFINITIONS

(define-constant contract-owner tx-sender)

;; Error Code Registry
(define-constant err-owner-only (err u100))
(define-constant err-not-brand-owner (err u101))
(define-constant err-invalid-price (err u102))
(define-constant err-listing-not-found (err u103))
(define-constant err-insufficient-funds (err u104))
(define-constant err-auction-ended (err u105))
(define-constant err-bid-too-low (err u106))
(define-constant err-no-active-auction (err u107))
(define-constant err-invalid-duration (err u108))
(define-constant err-invalid-rating (err u109))
(define-constant err-transfer-failed (err u110))
(define-constant err-empty-name (err u111))
(define-constant err-empty-description (err u112))

;; Validation Constants
(define-constant min-name-length u1)
(define-constant min-description-length u1)

;; PLATFORM CONFIGURATION

;; Platform fee: 2.5% (25/1000)
(define-data-var platform-fee uint u25)

;; CORE DATA STRUCTURES

;; Brand Registry: Stores verified merchant information
(define-map Brands
  principal
  {
    name: (string-ascii 50),
    verified: bool,
    created-at: uint,
  }
)

;; Product Catalog: Complete product lifecycle management
(define-map Products
  uint
  {
    brand: principal,
    name: (string-ascii 100),
    description: (string-ascii 500),
    price: uint,
    available: bool,
    created-at: uint,
    is-auction: bool,
  }
)

;; Auction Engine: Time-bound competitive bidding system
(define-map Auctions
  uint
  {
    end-block: uint,
    min-price: uint,
    highest-bid: uint,
    highest-bidder: (optional principal),
    is-active: bool,
  }
)

;; Review System: Immutable feedback and reputation tracking
(define-map Reviews
  {
    product-id: uint,
    reviewer: principal,
  }
  {
    rating: uint,
    comment: (string-ascii 200),
    timestamp: uint,
  }
)

;; Global product identifier counter
(define-data-var product-counter uint u0)