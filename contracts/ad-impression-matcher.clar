;; Ad Impression Matcher Contract
;; Tracks ad impressions, matches demand from advertisers with supply from publishers,
;; settles payments, and prevents ad fraud

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-authorized (err u101))
(define-constant err-invalid-data (err u102))
(define-constant err-not-found (err u103))
(define-constant err-insufficient-funds (err u104))
(define-constant err-campaign-inactive (err u105))
(define-constant err-already-registered (err u106))
(define-constant err-fraud-detected (err u107))
(define-constant err-slot-unavailable (err u108))

;; Pricing model constants
(define-constant PRICING-CPM u1) ;; Cost per mille (1000 impressions)
(define-constant PRICING-CPC u2) ;; Cost per click
(define-constant PRICING-CPA u3) ;; Cost per action

;; Campaign status
(define-constant STATUS-ACTIVE u1)
(define-constant STATUS-PAUSED u2)
(define-constant STATUS-COMPLETED u3)

;; Data Variables
(define-data-var next-publisher-id uint u0)
(define-data-var next-advertiser-id uint u0)
(define-data-var next-campaign-id uint u0)
(define-data-var next-impression-id uint u0)
(define-data-var next-slot-id uint u0)
(define-data-var platform-fee-percent uint u5) ;; 5% platform fee
(define-data-var total-impressions uint u0)
(define-data-var total-clicks uint u0)

;; Maps
(define-map publishers
  uint
  {
    owner: principal,
    domain: (string-ascii 100),
    category: (string-ascii 50),
    monthly-traffic: uint,
    reputation-score: uint, ;; 0-100
    total-impressions: uint,
    total-earned: uint,
    available-balance: uint,
    registered-at: uint,
    is-active: bool
  }
)

(define-map publisher-owners
  principal
  uint ;; publisher-id
)

(define-map ad-slots
  uint
  {
    publisher-id: uint,
    width: uint,
    height: uint,
    position: (string-ascii 20), ;; "header", "sidebar", "footer"
    min-cpm: uint, ;; Minimum CPM in cents
    is-active: bool
  }
)

(define-map advertisers
  uint
  {
    owner: principal,
    company-name: (string-ascii 100),
    total-spent: uint,
    total-impressions: uint,
    total-clicks: uint,
    registered-at: uint,
    is-active: bool
  }
)

(define-map advertiser-owners
  principal
  uint ;; advertiser-id
)

(define-map campaigns
  uint
  {
    advertiser-id: uint,
    name: (string-ascii 100),
    budget: uint, ;; Total budget in cents
    spent: uint,
    pricing-model: uint,
    rate: uint, ;; CPM/CPC/CPA rate in cents
    target-category: (string-ascii 50),
    impressions: uint,
    clicks: uint,
    status: uint,
    created-at: uint
  }
)

(define-map impressions
  uint
  {
    campaign-id: uint,
    publisher-id: uint,
    slot-id: uint,
    timestamp: uint,
    fraud-score: uint, ;; 0-100, lower is better
    verified: bool,
    clicked: bool,
    payout: uint
  }
)

(define-map fraud-flags
  principal
  {
    violation-count: uint,
    last-violation: uint,
    is-banned: bool
  }
)

;; Public Functions

;; Register as publisher
(define-public (register-publisher 
  (domain (string-ascii 100))
  (category (string-ascii 50))
  (monthly-traffic uint))
  (let
    (
      (publisher-id (var-get next-publisher-id))
      (existing (map-get? publisher-owners tx-sender))
    )
    (asserts! (is-none existing) err-already-registered)
    (asserts! (> monthly-traffic u0) err-invalid-data)
    
    (map-set publishers publisher-id
      {
        owner: tx-sender,
        domain: domain,
        category: category,
        monthly-traffic: monthly-traffic,
        reputation-score: u50, ;; Start with neutral score
        total-impressions: u0,
        total-earned: u0,
        available-balance: u0,
        registered-at: burn-block-height,
        is-active: true
      }
    )
    
    (map-set publisher-owners tx-sender publisher-id)
    (var-set next-publisher-id (+ publisher-id u1))
    (ok publisher-id)
  )
)

;; Create ad slot
(define-public (create-ad-slot
  (width uint)
  (height uint)
  (position (string-ascii 20))
  (min-cpm uint))
  (let
    (
      (publisher-id (unwrap! (map-get? publisher-owners tx-sender) err-not-found))
      (slot-id (var-get next-slot-id))
    )
    (map-set ad-slots slot-id
      {
        publisher-id: publisher-id,
        width: width,
        height: height,
        position: position,
        min-cpm: min-cpm,
        is-active: true
      }
    )
    
    (var-set next-slot-id (+ slot-id u1))
    (ok slot-id)
  )
)

;; Register as advertiser
(define-public (register-advertiser (company-name (string-ascii 100)))
  (let
    (
      (advertiser-id (var-get next-advertiser-id))
      (existing (map-get? advertiser-owners tx-sender))
    )
    (asserts! (is-none existing) err-already-registered)
    
    (map-set advertisers advertiser-id
      {
        owner: tx-sender,
        company-name: company-name,
        total-spent: u0,
        total-impressions: u0,
        total-clicks: u0,
        registered-at: burn-block-height,
        is-active: true
      }
    )
    
    (map-set advertiser-owners tx-sender advertiser-id)
    (var-set next-advertiser-id (+ advertiser-id u1))
    (ok advertiser-id)
  )
)

;; Create campaign
(define-public (create-campaign
  (name (string-ascii 100))
  (budget uint)
  (pricing-model uint)
  (rate uint)
  (target-category (string-ascii 50)))
  (let
    (
      (advertiser-id (unwrap! (map-get? advertiser-owners tx-sender) err-not-found))
      (campaign-id (var-get next-campaign-id))
    )
    (asserts! (> budget u0) err-invalid-data)
    (asserts! (or (is-eq pricing-model PRICING-CPM)
                  (is-eq pricing-model PRICING-CPC)
                  (is-eq pricing-model PRICING-CPA)) err-invalid-data)
    
    (map-set campaigns campaign-id
      {
        advertiser-id: advertiser-id,
        name: name,
        budget: budget,
        spent: u0,
        pricing-model: pricing-model,
        rate: rate,
        target-category: target-category,
        impressions: u0,
        clicks: u0,
        status: STATUS-ACTIVE,
        created-at: burn-block-height
      }
    )
    
    (var-set next-campaign-id (+ campaign-id u1))
    (ok campaign-id)
  )
)

;; Pause campaign
(define-public (pause-campaign (campaign-id uint))
  (let
    (
      (campaign (unwrap! (map-get? campaigns campaign-id) err-not-found))
      (advertiser-id (unwrap! (map-get? advertiser-owners tx-sender) err-not-found))
    )
    (asserts! (is-eq (get advertiser-id campaign) advertiser-id) err-not-authorized)
    
    (ok (map-set campaigns campaign-id
      (merge campaign { status: STATUS-PAUSED })
    ))
  )
)

;; Resume campaign
(define-public (resume-campaign (campaign-id uint))
  (let
    (
      (campaign (unwrap! (map-get? campaigns campaign-id) err-not-found))
      (advertiser-id (unwrap! (map-get? advertiser-owners tx-sender) err-not-found))
    )
    (asserts! (is-eq (get advertiser-id campaign) advertiser-id) err-not-authorized)
    
    (ok (map-set campaigns campaign-id
      (merge campaign { status: STATUS-ACTIVE })
    ))
  )
)

;; Report impression
(define-public (report-impression
  (campaign-id uint)
  (slot-id uint)
  (fraud-score uint))
  (let
    (
      (campaign (unwrap! (map-get? campaigns campaign-id) err-not-found))
      (slot (unwrap! (map-get? ad-slots slot-id) err-slot-unavailable))
      (publisher (unwrap! (map-get? publishers (get publisher-id slot)) err-not-found))
      (impression-id (var-get next-impression-id))
      (is-fraud (> fraud-score u70))
      (payout (calculate-impression-payout campaign slot))
    )
    (asserts! (is-eq (get status campaign) STATUS-ACTIVE) err-campaign-inactive)
    (asserts! (not is-fraud) err-fraud-detected)
    (asserts! (<= (+ (get spent campaign) payout) (get budget campaign)) err-insufficient-funds)
    
    ;; Record impression
    (map-set impressions impression-id
      {
        campaign-id: campaign-id,
        publisher-id: (get publisher-id slot),
        slot-id: slot-id,
        timestamp: burn-block-height,
        fraud-score: fraud-score,
        verified: true,
        clicked: false,
        payout: payout
      }
    )
    
    ;; Update campaign stats
    (map-set campaigns campaign-id
      (merge campaign {
        spent: (+ (get spent campaign) payout),
        impressions: (+ (get impressions campaign) u1)
      })
    )
    
    ;; Update publisher earnings
    (map-set publishers (get publisher-id slot)
      (merge publisher {
        total-impressions: (+ (get total-impressions publisher) u1),
        total-earned: (+ (get total-earned publisher) payout),
        available-balance: (+ (get available-balance publisher) payout)
      })
    )
    
    (var-set total-impressions (+ (var-get total-impressions) u1))
    (var-set next-impression-id (+ impression-id u1))
    (ok impression-id)
  )
)

;; Report click
(define-public (report-click (impression-id uint))
  (let
    (
      (impression (unwrap! (map-get? impressions impression-id) err-not-found))
      (campaign (unwrap! (map-get? campaigns (get campaign-id impression)) err-not-found))
    )
    (asserts! (not (get clicked impression)) err-invalid-data)
    
    (map-set impressions impression-id
      (merge impression { clicked: true })
    )
    
    (map-set campaigns (get campaign-id impression)
      (merge campaign {
        clicks: (+ (get clicks campaign) u1)
      })
    )
    
    (var-set total-clicks (+ (var-get total-clicks) u1))
    (ok true)
  )
)

;; Claim publisher earnings
(define-public (claim-earnings)
  (let
    (
      (publisher-id (unwrap! (map-get? publisher-owners tx-sender) err-not-found))
      (publisher (unwrap! (map-get? publishers publisher-id) err-not-found))
      (claimable (get available-balance publisher))
    )
    (asserts! (> claimable u0) err-insufficient-funds)
    
    (map-set publishers publisher-id
      (merge publisher { available-balance: u0 })
    )
    
    (ok claimable)
  )
)

;; Flag fraudulent activity
(define-public (flag-fraud (actor principal))
  (let
    (
      (existing (default-to 
        { violation-count: u0, last-violation: u0, is-banned: false }
        (map-get? fraud-flags actor)))
    )
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    
    (map-set fraud-flags actor
      {
        violation-count: (+ (get violation-count existing) u1),
        last-violation: burn-block-height,
        is-banned: (>= (+ (get violation-count existing) u1) u3) ;; Ban after 3 violations
      }
    )
    (ok true)
  )
)

;; Update platform fee
(define-public (set-platform-fee (new-fee uint))
  (begin
    (asserts! (is-eq tx-sender contract-owner) err-owner-only)
    (asserts! (<= new-fee u10) err-invalid-data) ;; Max 10% fee
    (var-set platform-fee-percent new-fee)
    (ok true)
  )
)

;; Read-only functions

(define-read-only (get-publisher (publisher-id uint))
  (map-get? publishers publisher-id)
)

(define-read-only (get-publisher-by-owner (owner principal))
  (match (map-get? publisher-owners owner)
    pub-id (map-get? publishers pub-id)
    none
  )
)

(define-read-only (get-advertiser (advertiser-id uint))
  (map-get? advertisers advertiser-id)
)

(define-read-only (get-advertiser-by-owner (owner principal))
  (match (map-get? advertiser-owners owner)
    adv-id (map-get? advertisers adv-id)
    none
  )
)

(define-read-only (get-campaign (campaign-id uint))
  (map-get? campaigns campaign-id)
)

(define-read-only (get-ad-slot (slot-id uint))
  (map-get? ad-slots slot-id)
)

(define-read-only (get-impression (impression-id uint))
  (map-get? impressions impression-id)
)

(define-read-only (get-platform-stats)
  (ok {
    total-impressions: (var-get total-impressions),
    total-clicks: (var-get total-clicks),
    platform-fee: (var-get platform-fee-percent)
  })
)

(define-read-only (check-fraud-status (actor principal))
  (map-get? fraud-flags actor)
)

;; Private functions

(define-private (calculate-impression-payout (campaign { advertiser-id: uint, name: (string-ascii 100), budget: uint, spent: uint, pricing-model: uint, rate: uint, target-category: (string-ascii 50), impressions: uint, clicks: uint, status: uint, created-at: uint }) (slot { publisher-id: uint, width: uint, height: uint, position: (string-ascii 20), min-cpm: uint, is-active: bool }))
  (let
    (
      (base-rate (get rate campaign))
      (platform-cut (/ (* base-rate (var-get platform-fee-percent)) u100))
      (publisher-payout (- base-rate platform-cut))
    )
    (if (is-eq (get pricing-model campaign) PRICING-CPM)
      (/ publisher-payout u1000) ;; Divide by 1000 for per-impression rate
      publisher-payout
    )
  )
)

(define-private (calculate-ctr (impression-count uint) (click-count uint))
  (if (> impression-count u0)
    (/ (* click-count u10000) impression-count) ;; CTR as percentage * 100
    u0
  )
)

;; title: ad-impression-matcher
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

