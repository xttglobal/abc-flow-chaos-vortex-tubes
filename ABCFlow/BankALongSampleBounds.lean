/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongCertifiedTransversality
import ABCFlow.BankAPolynomialTerminal
import ABCFlow.BankASampleCoordinates
import ABCFlow.BankALongLiteralAngle
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000
noncomputable section
open Set
namespace ABCFlow.BankALongSampleBounds
open IntegerPolynomialBarriers BankAPolynomialStep BankAPolynomialTerminal
open BankALongActualArguments BankALongBarrierBlock17 BankASampleCoordinates
theorem beta_argument {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → HasDerivAt χ (angleField z (χ z)) z)
    (h0 : Bounds χ seed (1/4) 4) (hx : x ∈ longBetaBox) :
    Real.arctan ((26379411370973153:ℝ)/2500000000000000) ≤ χ x ∧ χ x ≤ Real.arctan ((105517645486564119:ℝ)/10000000000000000) := by
  have hin := BankALongCertifiedTransversality.prefix_transport χ
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num [seed]) hz.1)) h0
  have hx' : x ∈ Icc ((337487322735044232272455066894100195145223887480622959420428299574154561766767596249239092419562345133700481:ℝ)/139984046386112763159840142535527767382602843577165595931249318810236991948760059086304843329475444736000000) ((120710678119:ℝ)/50000000000) := by
    have hh : ((4828427124746191:ℝ)/2000000000000000) ≤ x ∧ x ≤ ((6035533905932739:ℝ)/2500000000000000) := by
      have hh := hx
      change (longBetaBox.lo:ℝ) ≤ x ∧ x ≤ (longBetaBox.hi:ℝ) at hh
      simpa only [longBetaBox,Rat.cast_div,Rat.cast_ofNat] using hh
    constructor <;> linarith [hh.1,hh.2]
  have hb := polynomial_terminal 1054647883547013225851422084044063109828824648376946748188838436169233005521148738278872163811132328542814003125 1450189272313208237649465524760193315430287339137176112277349858300093055949388816775660204807338622290305099 437450144956602384874500445423524273070633886178642487285154121281990599839875184644702635404610764800000000000 10000000000000000000000000000000000000000 lower142 upper142
    (by decide) (by decide) (by decide) (by decide) lower142_sign
    (fun z hz => by simpa only [eval_scale,Int.cast_one,one_mul] using upper142_sign z hz)
    (ψ := χ) (l := (104879434326106477844892406595617464965557:ℝ)/10000000000000000000000000000000000000000) (u := (104879434326106560211476891963290417367467:ℝ)/10000000000000000000000000000000000000000)
    (L := (26379411370973153:ℝ)/2500000000000000) (U := (105517645486564119:ℝ)/10000000000000000) (δ := (1887734078658038228978742703391702089635119791950273158412716643994690060371511382737093341344459390976:ℝ)/906368295195755148530915952975120822143929586960735070173343661437558159968368010484787628004586638931440686875) (x := x)
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num) hz.1))
    (by convert hin using 1 <;> norm_num)
    (by norm_num [pieceValue,lower142,eval])
    (by norm_num [pieceValue,upper142,eval])
    (by convert hx' using 1 <;> norm_num)
    (by have hh := hx.1; norm_num only [longBetaBox,Rat.cast_div,Rat.cast_ofNat] at hh; linarith)
    (by norm_num [lower142,eval,modulus,mass])
    (by norm_num [upper142,eval,modulus,mass])
  exact hb

theorem beta_slope {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → HasDerivAt χ (angleField z (χ z)) z)
    (h0 : Bounds χ seed (1/4) 4) (hx : x ∈ longBetaBox) :
    ∃ p : ℝ, p ∈ BankALongLiteralAngle.betaSlopes ∧ χ x = Real.arctan p := by
  have hh := beta_argument hχ h0 hx
  have hl : -(Real.pi/2) < χ x := (Real.neg_pi_div_two_lt_arctan _).trans_le hh.1
  have hu : χ x < Real.pi/2 := hh.2.trans_lt (Real.arctan_lt_pi_div_two _)
  refine ⟨Real.tan (χ x),?_,(Real.arctan_tan hl hu).symm⟩
  have he := Real.arctan_tan hl hu
  rw [← he] at hh
  have hb : ((26379411370973153:ℝ)/2500000000000000) ≤ Real.tan (χ x) ∧ Real.tan (χ x) ≤ ((105517645486564119:ℝ)/10000000000000000) :=
    ⟨Real.arctan_strictMono.le_iff_le.mp hh.1,Real.arctan_strictMono.le_iff_le.mp hh.2⟩
  change (BankALongLiteralAngle.betaSlopes.lo:ℝ) ≤ Real.tan (χ x) ∧
    Real.tan (χ x) ≤ (BankALongLiteralAngle.betaSlopes.hi:ℝ)
  simpa only [BankALongLiteralAngle.betaSlopes,Rat.cast_div,Rat.cast_ofNat] using hb

theorem alpha_argument {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → HasDerivAt χ (angleField z (χ z)) z)
    (h0 : Bounds χ seed (1/4) 4) (hx : x ∈ longAlphaBox) :
    Real.arctan ((52758822741946209:ℝ)/5000000000000000) ≤ χ x ∧ χ x ≤ Real.arctan ((13189705685820539:ℝ)/1250000000000000) := by
  have hin := BankALongCertifiedTransversality.prefix_transport χ
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num [seed]) hz.1)) h0
  have hx' : x ∈ Icc ((337487322735044232272455066894100195145223887480622959420428299574154561766767596249239092419562345133700481:ℝ)/139984046386112763159840142535527767382602843577165595931249318810236991948760059086304843329475444736000000) ((120710678119:ℝ)/50000000000) := by
    have hh : ((4828427124746189:ℝ)/2000000000000000) ≤ x ∧ x ≤ ((12071067811865473:ℝ)/5000000000000000) := by
      have hh := hx
      change (longAlphaBox.lo:ℝ) ≤ x ∧ x ≤ (longAlphaBox.hi:ℝ) at hh
      simpa only [longAlphaBox,Rat.cast_div,Rat.cast_ofNat] using hh
    constructor <;> linarith [hh.1,hh.2]
  have hb := polynomial_terminal 1054647883547013225851422084044063109828824648376946748188838436169233005521148738278872163811132328542814003125 1450189272313208237649465524760193315430287339137176112277349858300093055949388816775660204807338622290305099 437450144956602384874500445423524273070633886178642487285154121281990599839875184644702635404610764800000000000 10000000000000000000000000000000000000000 lower142 upper142
    (by decide) (by decide) (by decide) (by decide) lower142_sign
    (fun z hz => by simpa only [eval_scale,Int.cast_one,one_mul] using upper142_sign z hz)
    (ψ := χ) (l := (104879434326106477844892406595617464965557:ℝ)/10000000000000000000000000000000000000000) (u := (104879434326106560211476891963290417367467:ℝ)/10000000000000000000000000000000000000000)
    (L := (52758822741946209:ℝ)/5000000000000000) (U := (13189705685820539:ℝ)/1250000000000000) (δ := (1888007484998636105469289266170091792305788938129134809967269865320491304496411304727496280491587272704:ℝ)/906368295195755148530915952975120822143929586960735070173343661437558159968368010484787628004586638931440686875) (x := x)
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num) hz.1))
    (by convert hin using 1 <;> norm_num)
    (by norm_num [pieceValue,lower142,eval])
    (by norm_num [pieceValue,upper142,eval])
    (by convert hx' using 1 <;> norm_num)
    (by have hh := hx.1; norm_num only [longAlphaBox,Rat.cast_div,Rat.cast_ofNat] at hh; linarith)
    (by norm_num [lower142,eval,modulus,mass])
    (by norm_num [upper142,eval,modulus,mass])
  exact hb

theorem alpha_slope {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → HasDerivAt χ (angleField z (χ z)) z)
    (h0 : Bounds χ seed (1/4) 4) (hx : x ∈ longAlphaBox) :
    ∃ p : ℝ, p ∈ BankALongLiteralAngle.alphaSlopes ∧ χ x = Real.arctan p := by
  have hh := alpha_argument hχ h0 hx
  have hl : -(Real.pi/2) < χ x := (Real.neg_pi_div_two_lt_arctan _).trans_le hh.1
  have hu : χ x < Real.pi/2 := hh.2.trans_lt (Real.arctan_lt_pi_div_two _)
  refine ⟨Real.tan (χ x),?_,(Real.arctan_tan hl hu).symm⟩
  have he := Real.arctan_tan hl hu
  rw [← he] at hh
  have hb : ((52758822741946209:ℝ)/5000000000000000) ≤ Real.tan (χ x) ∧ Real.tan (χ x) ≤ ((13189705685820539:ℝ)/1250000000000000) :=
    ⟨Real.arctan_strictMono.le_iff_le.mp hh.1,Real.arctan_strictMono.le_iff_le.mp hh.2⟩
  change (BankALongLiteralAngle.alphaSlopes.lo:ℝ) ≤ Real.tan (χ x) ∧
    Real.tan (χ x) ≤ (BankALongLiteralAngle.alphaSlopes.hi:ℝ)
  simpa only [BankALongLiteralAngle.alphaSlopes,Rat.cast_div,Rat.cast_ofNat] using hb

end ABCFlow.BankALongSampleBounds
