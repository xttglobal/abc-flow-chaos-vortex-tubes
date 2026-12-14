/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankAShortBarrierBlock0
import ABCFlow.BankAShortBarrierBlock1
import ABCFlow.BankAShortBarrierBlock2
import ABCFlow.BankAShortBarrierBlock3
import ABCFlow.BankAShortBarrierBlock4
import ABCFlow.BankAShortBarrierBlock5
import ABCFlow.BankAShortBarrierBlock6
import ABCFlow.BankAShortBarrierBlock7
import ABCFlow.BankAShortBarrierBlock8
import ABCFlow.BankAShortBarrierBlock9
import ABCFlow.BankAShortBarrierBlock10
import ABCFlow.BankAShortBarrierBlock11
import ABCFlow.BankAShortBarrierBlock12
import ABCFlow.BankAShortBarrierBlock13
import ABCFlow.BankASampleCoordinates
import ABCFlow.BankAShortCoordinates
import ABCFlow.BankALongLiteralAngle
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000
noncomputable section
open Set
namespace ABCFlow.BankAShortSampleBounds
open IntegerPolynomialBarriers BankAShortPolynomial BankASampleCoordinates
open BankAPolynomialStep (modulus mass)
open BankAShortBarrierBlock13
theorem prefix_transport : BankAShortPolynomial.Transport (1/1000000) ((207907758734712203367015712881815264243089171635218023396069142486029418887723950620936364061410935441:ℝ)/533996758980227520598755426542388028650676130589163192486760401955554931445160137505740521734144000000) (1/4) 4
    ((5612509526693238308674985083737334018641:ℝ)/5000000000000000000000000000000000000000) ((449000762135459066848851158616066575559:ℝ)/400000000000000000000000000000000000000) := by
  have h0 := BankAShortBarrierBlock0.transport0
  have h1 := h0.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport1
  have h2 := h1.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport2
  have h3 := h2.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport3
  have h4 := h3.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport4
  have h5 := h4.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport5
  have h6 := h5.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport6
  have h7 := h6.trans (by norm_num) (by norm_num) BankAShortBarrierBlock0.transport7
  have h8 := h7.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport8
  have h9 := h8.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport9
  have h10 := h9.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport10
  have h11 := h10.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport11
  have h12 := h11.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport12
  have h13 := h12.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport13
  have h14 := h13.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport14
  have h15 := h14.trans (by norm_num) (by norm_num) BankAShortBarrierBlock1.transport15
  have h16 := h15.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport16
  have h17 := h16.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport17
  have h18 := h17.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport18
  have h19 := h18.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport19
  have h20 := h19.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport20
  have h21 := h20.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport21
  have h22 := h21.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport22
  have h23 := h22.trans (by norm_num) (by norm_num) BankAShortBarrierBlock2.transport23
  have h24 := h23.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport24
  have h25 := h24.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport25
  have h26 := h25.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport26
  have h27 := h26.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport27
  have h28 := h27.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport28
  have h29 := h28.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport29
  have h30 := h29.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport30
  have h31 := h30.trans (by norm_num) (by norm_num) BankAShortBarrierBlock3.transport31
  have h32 := h31.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport32
  have h33 := h32.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport33
  have h34 := h33.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport34
  have h35 := h34.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport35
  have h36 := h35.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport36
  have h37 := h36.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport37
  have h38 := h37.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport38
  have h39 := h38.trans (by norm_num) (by norm_num) BankAShortBarrierBlock4.transport39
  have h40 := h39.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport40
  have h41 := h40.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport41
  have h42 := h41.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport42
  have h43 := h42.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport43
  have h44 := h43.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport44
  have h45 := h44.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport45
  have h46 := h45.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport46
  have h47 := h46.trans (by norm_num) (by norm_num) BankAShortBarrierBlock5.transport47
  have h48 := h47.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport48
  have h49 := h48.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport49
  have h50 := h49.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport50
  have h51 := h50.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport51
  have h52 := h51.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport52
  have h53 := h52.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport53
  have h54 := h53.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport54
  have h55 := h54.trans (by norm_num) (by norm_num) BankAShortBarrierBlock6.transport55
  have h56 := h55.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport56
  have h57 := h56.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport57
  have h58 := h57.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport58
  have h59 := h58.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport59
  have h60 := h59.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport60
  have h61 := h60.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport61
  have h62 := h61.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport62
  have h63 := h62.trans (by norm_num) (by norm_num) BankAShortBarrierBlock7.transport63
  have h64 := h63.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport64
  have h65 := h64.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport65
  have h66 := h65.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport66
  have h67 := h66.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport67
  have h68 := h67.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport68
  have h69 := h68.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport69
  have h70 := h69.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport70
  have h71 := h70.trans (by norm_num) (by norm_num) BankAShortBarrierBlock8.transport71
  have h72 := h71.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport72
  have h73 := h72.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport73
  have h74 := h73.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport74
  have h75 := h74.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport75
  have h76 := h75.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport76
  have h77 := h76.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport77
  have h78 := h77.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport78
  have h79 := h78.trans (by norm_num) (by norm_num) BankAShortBarrierBlock9.transport79
  have h80 := h79.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport80
  have h81 := h80.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport81
  have h82 := h81.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport82
  have h83 := h82.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport83
  have h84 := h83.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport84
  have h85 := h84.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport85
  have h86 := h85.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport86
  have h87 := h86.trans (by norm_num) (by norm_num) BankAShortBarrierBlock10.transport87
  have h88 := h87.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport88
  have h89 := h88.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport89
  have h90 := h89.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport90
  have h91 := h90.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport91
  have h92 := h91.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport92
  have h93 := h92.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport93
  have h94 := h93.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport94
  have h95 := h94.trans (by norm_num) (by norm_num) BankAShortBarrierBlock11.transport95
  have h96 := h95.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport96
  have h97 := h96.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport97
  have h98 := h97.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport98
  have h99 := h98.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport99
  have h100 := h99.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport100
  have h101 := h100.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport101
  have h102 := h101.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport102
  have h103 := h102.trans (by norm_num) (by norm_num) BankAShortBarrierBlock12.transport103
  have h104 := h103.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport104
  have h105 := h104.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport105
  have h106 := h105.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport106
  have h107 := h106.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport107
  have h108 := h107.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport108
  have h109 := h108.trans (by norm_num) (by norm_num) BankAShortBarrierBlock13.transport109
  simpa only [div_one] using h109

theorem sample_argument {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → z < 1 → HasDerivAt χ (BankAShortPolynomial.angleField z (χ z)) z)
    (h0 : Bounds χ (1/1000000) (1/4) 4) (hx : x ∈ shortBox) :
    Real.arctan ((142365251490587:ℝ)/125000000000000) ≤ χ x ∧ χ x ≤ Real.arctan ((455568804769879:ℝ)/400000000000000) := by
  have hin := prefix_transport χ
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num) hz.1)
      (lt_of_le_of_lt hz.2 (by norm_num))) h0
  have hx' : x ∈ Icc ((207907758734712203367015712881815264243089171635218023396069142486029418887723950620936364061410935441:ℝ)/533996758980227520598755426542388028650676130589163192486760401955554931445160137505740521734144000000) ((51776695296637:ℝ)/125000000000000) := by
    have hh := hx
    change (shortBox.lo:ℝ) ≤ x ∧ x ≤ (shortBox.hi:ℝ) at hh
    norm_num only [shortBox,Rat.cast_div,Rat.cast_ofNat] at hh
    constructor <;> linarith [hh.1,hh.2]
  have hb := BankAShortPolynomial.polynomial_interior 406069841278734772201202564222295437974783538350035201945447543918026208765085841056516336057443233283203125 25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027 1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512000000000000000 10000000000000000000000000000000000000000 lower110 upper110
    (by decide) (by decide) (by decide) (by decide) (by decide) lower110_sign
    (fun z hz => by simpa only [eval_scale,Int.cast_one,one_mul] using upper110_sign z hz)
    (ψ := χ) (l := (5612509526693238308674985083737334018641:ℝ)/5000000000000000000000000000000000000000) (u := (449000762135459066848851158616066575559:ℝ)/400000000000000000000000000000000000000)
    (fun z hz => hχ z (lt_of_lt_of_le (by norm_num) hz.1)
      (lt_of_le_of_lt hz.2 (by norm_num)))
    (by convert hin using 1 <;> norm_num)
    (by norm_num [pieceValue,lower110,eval])
    (by norm_num [pieceValue,upper110,eval]) x
    (by convert hx' using 1 <;> norm_num)
  have hd : 1-(1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512000000000000000*x-406069841278734772201202564222295437974783538350035201945447543918026208765085841056516336057443233283203125)/25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027 ≤ ((1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512:ℝ)/25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027) := by
    have hh := hx.1
    norm_num only [shortBox,Rat.cast_div,Rat.cast_ofNat] at hh
    linarith
  have hl := BankAPolynomialTerminal.piece_terminal_bounds 406069841278734772201202564222295437974783538350035201945447543918026208765085841056516336057443233283203125 25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027 1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512000000000000000 10000000000000000000000000000000000000000 lower110
    (by decide) (by decide) (by decide) (x := x) (δ := (1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512:ℝ)/25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027)
    (L := (142365251490587:ℝ)/125000000000000) (U := (455568804769879:ℝ)/400000000000000)
    (by convert hx' using 1 <;> norm_num) hd
    (by norm_num [lower110,eval,modulus,mass])
    (by norm_num [lower110,eval,modulus,mass])
  have hu := BankAPolynomialTerminal.piece_terminal_bounds 406069841278734772201202564222295437974783538350035201945447543918026208765085841056516336057443233283203125 25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027 1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512000000000000000 10000000000000000000000000000000000000000 upper110
    (by decide) (by decide) (by decide) (x := x) (δ := (1042962419883256876169444192465601618458351817556959360325703910069443225478828393565899456512:ℝ)/25939338082373789646699437770409921311961418089744302307535062329244363048537813082401717884119206087598027)
    (L := (142365251490587:ℝ)/125000000000000) (U := (455568804769879:ℝ)/400000000000000)
    (by convert hx' using 1 <;> norm_num) hd
    (by norm_num [upper110,eval,modulus,mass])
    (by norm_num [upper110,eval,modulus,mass])
  exact ⟨(Real.arctan_strictMono.monotone hl.1).trans hb.1,
    hb.2.trans (Real.arctan_strictMono.monotone hu.2)⟩

theorem sample_slope {χ : ℝ → ℝ} {x : ℝ}
    (hχ : ∀ z : ℝ, 0 < z → z < 1 → HasDerivAt χ (BankAShortPolynomial.angleField z (χ z)) z)
    (h0 : Bounds χ (1/1000000) (1/4) 4) (hx : x ∈ shortBox) :
    ∃ p : ℝ, p ∈ BankAShortLiteralAngle.slopes ∧ χ x = Real.arctan p := by
  have hh := sample_argument hχ h0 hx
  have hl : -(Real.pi/2) < χ x := (Real.neg_pi_div_two_lt_arctan _).trans_le hh.1
  have hu : χ x < Real.pi/2 := hh.2.trans_lt (Real.arctan_lt_pi_div_two _)
  refine ⟨Real.tan (χ x),?_,(Real.arctan_tan hl hu).symm⟩
  have he := Real.arctan_tan hl hu
  rw [← he] at hh
  have hb : ((142365251490587:ℝ)/125000000000000) ≤ Real.tan (χ x) ∧ Real.tan (χ x) ≤ ((455568804769879:ℝ)/400000000000000) :=
    ⟨Real.arctan_strictMono.le_iff_le.mp hh.1,Real.arctan_strictMono.le_iff_le.mp hh.2⟩
  change (BankAShortLiteralAngle.slopes.lo:ℝ) ≤ Real.tan (χ x) ∧
    Real.tan (χ x) ≤ (BankAShortLiteralAngle.slopes.hi:ℝ)
  simpa only [BankAShortLiteralAngle.slopes,Rat.cast_div,Rat.cast_ofNat] using hb

theorem short_beta_spatial : BankAShortPolynomial.spatial shortBeta = shortSample := by
  unfold BankAShortPolynomial.spatial shortBeta
  rw [Real.arctan_tan]
  · ring
  · norm_num [shortSample]; linarith [Real.pi_pos]
  · norm_num [shortSample]; linarith [Real.pi_gt_three]

theorem short_alpha_spatial :
    BankAShortPolynomial.spatial shortAlpha = Real.pi/2-shortSample := by
  unfold BankAShortPolynomial.spatial shortAlpha
  rw [Real.arctan_tan]
  · ring
  · norm_num [shortSample]; linarith [Real.pi_gt_three]
  · norm_num [shortSample]; linarith [Real.pi_pos]

theorem short_clocks_agree :
    BankAShortCoordinates.reflectionTime-BankAShortCoordinates.clock shortAlpha =
      BankAShortCoordinates.clock shortBeta := by
  have hb : 0 < shortBeta := lt_of_lt_of_le (by norm_num [shortBox]) short_beta_mem.1
  have hb1 : shortBeta < 1 := lt_of_le_of_lt short_beta_mem.2 (by norm_num [shortBox])
  have ha : 0 < shortAlpha := lt_of_lt_of_le (by norm_num [shortBox]) short_alpha_mem.1
  have ha1 : shortAlpha < 1 := lt_of_le_of_lt short_alpha_mem.2 (by norm_num [shortBox])
  apply BankA.parameter_injective (by norm_num : (-1:ℝ) ≠ 0)
  rw [BankAShortCoordinates.parameter_reflection,BankAShortCoordinates.clock_parameter ha ha1,
    BankAShortCoordinates.clock_parameter hb hb1,short_alpha_spatial,short_beta_spatial]
  ring

end ABCFlow.BankAShortSampleBounds
