;; Coral Propagation Manager Contract
;; Manages coral fragments, growth tracking, water parameters, and sales coordination

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-invalid-params (err u103))
(define-constant err-unauthorized (err u104))
(define-constant err-not-available (err u105))

;; Data Variables
(define-data-var fragment-id-nonce uint u0)
(define-data-var growth-record-nonce uint u0)
(define-data-var water-log-nonce uint u0)
(define-data-var sales-record-nonce uint u0)

;; Fragment Status
(define-constant status-growing u1)
(define-constant status-available u2)
(define-constant status-sold u3)
(define-constant status-deceased u4)

;; Data Maps

;; Coral Fragment Registry
(define-map fragments
  { fragment-id: uint }
  {
    owner: principal,
    species: (string-ascii 100),
    source-colony: (string-ascii 100),
    initial-size-mm: uint,
    location: (string-ascii 50),
    registration-date: uint,
    status: uint,
    color-morph: (string-ascii 50),
    health-score: uint
  }
)

;; Growth Records
(define-map growth-records
  { record-id: uint }
  {
    fragment-id: uint,
    measurement-date: uint,
    size-mm: uint,
    polyp-count: uint,
    color-intensity: uint,
    health-score: uint,
    notes: (string-ascii 200)
  }
)

;; Water Parameter Logs
(define-map water-parameters
  { log-id: uint }
  {
    timestamp: uint,
    temperature-celsius: uint,
    salinity-ppt: uint,
    ph-level: uint,
    alkalinity-dkh: uint,
    calcium-ppm: uint,
    magnesium-ppm: uint,
    phosphate-ppm: uint,
    nitrate-ppm: uint
  }
)

;; Sales Records
(define-map sales
  { sale-id: uint }
  {
    fragment-id: uint,
    buyer: principal,
    sale-price: uint,
    sale-date: uint,
    fragment-size-mm: uint,
    notes: (string-ascii 200)
  }
)

;; Fragment ownership tracking
(define-map owner-fragments
  { owner: principal, fragment-id: uint }
  { exists: bool }
)

;; Read-only functions

(define-read-only (get-fragment (fragment-id uint))
  (map-get? fragments { fragment-id: fragment-id })
)

(define-read-only (get-growth-record (record-id uint))
  (map-get? growth-records { record-id: record-id })
)

(define-read-only (get-water-parameters (log-id uint))
  (map-get? water-parameters { log-id: log-id })
)

(define-read-only (get-sale-record (sale-id uint))
  (map-get? sales { sale-id: sale-id })
)

(define-read-only (get-fragment-count)
  (var-get fragment-id-nonce)
)

(define-read-only (get-growth-record-count)
  (var-get growth-record-nonce)
)

(define-read-only (get-water-log-count)
  (var-get water-log-nonce)
)

(define-read-only (get-sales-count)
  (var-get sales-record-nonce)
)

(define-read-only (is-fragment-owner (fragment-id uint) (user principal))
  (match (map-get? fragments { fragment-id: fragment-id })
    fragment (is-eq (get owner fragment) user)
    false
  )
)

;; Public functions

;; Register a new coral fragment
(define-public (register-fragment 
  (species (string-ascii 100))
  (source-colony (string-ascii 100))
  (initial-size-mm uint)
  (location (string-ascii 50))
  (color-morph (string-ascii 50))
  (health-score uint))
  (let
    (
      (fragment-id (+ (var-get fragment-id-nonce) u1))
    )
    (asserts! (> initial-size-mm u0) err-invalid-params)
    (asserts! (<= health-score u100) err-invalid-params)
    
    (map-set fragments
      { fragment-id: fragment-id }
      {
        owner: tx-sender,
        species: species,
        source-colony: source-colony,
        initial-size-mm: initial-size-mm,
        location: location,
        registration-date: block-height,
        status: status-growing,
        color-morph: color-morph,
        health-score: health-score
      }
    )
    
    (map-set owner-fragments
      { owner: tx-sender, fragment-id: fragment-id }
      { exists: true }
    )
    
    (var-set fragment-id-nonce fragment-id)
    (ok fragment-id)
  )
)

;; Record growth measurement
(define-public (record-growth
  (fragment-id uint)
  (size-mm uint)
  (polyp-count uint)
  (color-intensity uint)
  (health-score uint)
  (notes (string-ascii 200)))
  (let
    (
      (record-id (+ (var-get growth-record-nonce) u1))
      (fragment (unwrap! (map-get? fragments { fragment-id: fragment-id }) err-not-found))
    )
    (asserts! (is-eq (get owner fragment) tx-sender) err-unauthorized)
    (asserts! (> size-mm u0) err-invalid-params)
    (asserts! (<= health-score u100) err-invalid-params)
    (asserts! (<= color-intensity u100) err-invalid-params)
    
    (map-set growth-records
      { record-id: record-id }
      {
        fragment-id: fragment-id,
        measurement-date: block-height,
        size-mm: size-mm,
        polyp-count: polyp-count,
        color-intensity: color-intensity,
        health-score: health-score,
        notes: notes
      }
    )
    
    (var-set growth-record-nonce record-id)
    (ok record-id)
  )
)

;; Log water parameters
(define-public (log-water-parameters
  (temperature-celsius uint)
  (salinity-ppt uint)
  (ph-level uint)
  (alkalinity-dkh uint)
  (calcium-ppm uint)
  (magnesium-ppm uint)
  (phosphate-ppm uint)
  (nitrate-ppm uint))
  (let
    (
      (log-id (+ (var-get water-log-nonce) u1))
    )
    (asserts! (and (>= temperature-celsius u20) (<= temperature-celsius u30)) err-invalid-params)
    (asserts! (and (>= salinity-ppt u30) (<= salinity-ppt u40)) err-invalid-params)
    (asserts! (and (>= ph-level u75) (<= ph-level u90)) err-invalid-params)
    
    (map-set water-parameters
      { log-id: log-id }
      {
        timestamp: block-height,
        temperature-celsius: temperature-celsius,
        salinity-ppt: salinity-ppt,
        ph-level: ph-level,
        alkalinity-dkh: alkalinity-dkh,
        calcium-ppm: calcium-ppm,
        magnesium-ppm: magnesium-ppm,
        phosphate-ppm: phosphate-ppm,
        nitrate-ppm: nitrate-ppm
      }
    )
    
    (var-set water-log-nonce log-id)
    (ok log-id)
  )
)

;; Update fragment status
(define-public (update-fragment-status (fragment-id uint) (new-status uint))
  (let
    (
      (fragment (unwrap! (map-get? fragments { fragment-id: fragment-id }) err-not-found))
    )
    (asserts! (is-eq (get owner fragment) tx-sender) err-unauthorized)
    (asserts! (or (is-eq new-status status-growing)
                  (is-eq new-status status-available)
                  (is-eq new-status status-deceased))
              err-invalid-params)
    
    (map-set fragments
      { fragment-id: fragment-id }
      (merge fragment { status: new-status })
    )
    
    (ok true)
  )
)

;; Process fragment sale
(define-public (process-sale
  (fragment-id uint)
  (buyer principal)
  (sale-price uint)
  (fragment-size-mm uint)
  (notes (string-ascii 200)))
  (let
    (
      (sale-id (+ (var-get sales-record-nonce) u1))
      (fragment (unwrap! (map-get? fragments { fragment-id: fragment-id }) err-not-found))
    )
    (asserts! (is-eq (get owner fragment) tx-sender) err-unauthorized)
    (asserts! (is-eq (get status fragment) status-available) err-not-available)
    (asserts! (> sale-price u0) err-invalid-params)
    
    ;; Record sale
    (map-set sales
      { sale-id: sale-id }
      {
        fragment-id: fragment-id,
        buyer: buyer,
        sale-price: sale-price,
        sale-date: block-height,
        fragment-size-mm: fragment-size-mm,
        notes: notes
      }
    )
    
    ;; Update fragment status and ownership
    (map-set fragments
      { fragment-id: fragment-id }
      (merge fragment { 
        status: status-sold,
        owner: buyer
      })
    )
    
    ;; Update ownership tracking
    (map-delete owner-fragments { owner: tx-sender, fragment-id: fragment-id })
    (map-set owner-fragments
      { owner: buyer, fragment-id: fragment-id }
      { exists: true }
    )
    
    (var-set sales-record-nonce sale-id)
    (ok sale-id)
  )
)

;; Update fragment location
(define-public (update-location (fragment-id uint) (new-location (string-ascii 50)))
  (let
    (
      (fragment (unwrap! (map-get? fragments { fragment-id: fragment-id }) err-not-found))
    )
    (asserts! (is-eq (get owner fragment) tx-sender) err-unauthorized)
    
    (map-set fragments
      { fragment-id: fragment-id }
      (merge fragment { location: new-location })
    )
    
    (ok true)
  )
)

;; Transfer fragment ownership (for non-sale transfers like donations)
(define-public (transfer-fragment (fragment-id uint) (new-owner principal))
  (let
    (
      (fragment (unwrap! (map-get? fragments { fragment-id: fragment-id }) err-not-found))
    )
    (asserts! (is-eq (get owner fragment) tx-sender) err-unauthorized)
    (asserts! (not (is-eq tx-sender new-owner)) err-invalid-params)
    
    (map-set fragments
      { fragment-id: fragment-id }
      (merge fragment { owner: new-owner })
    )
    
    (map-delete owner-fragments { owner: tx-sender, fragment-id: fragment-id })
    (map-set owner-fragments
      { owner: new-owner, fragment-id: fragment-id }
      { exists: true }
    )
    
    (ok true)
  )
)


;; title: coral-propagation-manager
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

