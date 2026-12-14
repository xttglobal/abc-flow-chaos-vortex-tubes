/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.BankALongBarrierBlock0
import ABCFlow.BankALongBarrierBlock1
import ABCFlow.BankALongBarrierBlock2
import ABCFlow.BankALongBarrierBlock3
import ABCFlow.BankALongBarrierBlock4
import ABCFlow.BankALongBarrierBlock5
import ABCFlow.BankALongBarrierBlock6
import ABCFlow.BankALongBarrierBlock7
import ABCFlow.BankALongBarrierBlock8
import ABCFlow.BankALongBarrierBlock9
import ABCFlow.BankALongBarrierBlock10
import ABCFlow.BankALongBarrierBlock11
import ABCFlow.BankALongBarrierBlock12
import ABCFlow.BankALongBarrierBlock13
import ABCFlow.BankALongBarrierBlock14
import ABCFlow.BankALongBarrierBlock15
import ABCFlow.BankALongBarrierBlock16
import ABCFlow.BankALongBarrierBlock17
import ABCFlow.BankAPolynomialInterior
import ABCFlow.BankALongActualArguments
import ABCFlow.BankASymmetryTransfer
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 8000000
noncomputable section
open Set
namespace ABCFlow.BankALongCertifiedTransversality
open BankA BankALongGeometry BankALongCoordinates BankALongActualArguments
open BankASaddleTimeMaps BankAInvariantManifolds BankASymmetryTransfer
open IntegerPolynomialBarriers BankAPolynomialStep BankAPolynomialInterior
theorem prefix_transport : Transport seed ((337487322735044232272455066894100195145223887480622959420428299574154561766767596249239092419562345133700481:ℝ)/139984046386112763159840142535527767382602843577165595931249318810236991948760059086304843329475444736000000) (1/4) 4
    ((104879434326106477844892406595617464965557:ℝ)/10000000000000000000000000000000000000000) ((104879434326106560211476891963290417367467:ℝ)/10000000000000000000000000000000000000000) := by
  have h0 := BankALongBarrierBlock0.transport0
  have h1 := h0.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport1
  have h2 := h1.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport2
  have h3 := h2.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport3
  have h4 := h3.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport4
  have h5 := h4.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport5
  have h6 := h5.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport6
  have h7 := h6.trans (by norm_num) (by norm_num) BankALongBarrierBlock0.transport7
  have h8 := h7.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport8
  have h9 := h8.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport9
  have h10 := h9.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport10
  have h11 := h10.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport11
  have h12 := h11.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport12
  have h13 := h12.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport13
  have h14 := h13.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport14
  have h15 := h14.trans (by norm_num) (by norm_num) BankALongBarrierBlock1.transport15
  have h16 := h15.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport16
  have h17 := h16.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport17
  have h18 := h17.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport18
  have h19 := h18.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport19
  have h20 := h19.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport20
  have h21 := h20.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport21
  have h22 := h21.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport22
  have h23 := h22.trans (by norm_num) (by norm_num) BankALongBarrierBlock2.transport23
  have h24 := h23.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport24
  have h25 := h24.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport25
  have h26 := h25.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport26
  have h27 := h26.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport27
  have h28 := h27.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport28
  have h29 := h28.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport29
  have h30 := h29.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport30
  have h31 := h30.trans (by norm_num) (by norm_num) BankALongBarrierBlock3.transport31
  have h32 := h31.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport32
  have h33 := h32.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport33
  have h34 := h33.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport34
  have h35 := h34.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport35
  have h36 := h35.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport36
  have h37 := h36.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport37
  have h38 := h37.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport38
  have h39 := h38.trans (by norm_num) (by norm_num) BankALongBarrierBlock4.transport39
  have h40 := h39.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport40
  have h41 := h40.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport41
  have h42 := h41.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport42
  have h43 := h42.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport43
  have h44 := h43.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport44
  have h45 := h44.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport45
  have h46 := h45.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport46
  have h47 := h46.trans (by norm_num) (by norm_num) BankALongBarrierBlock5.transport47
  have h48 := h47.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport48
  have h49 := h48.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport49
  have h50 := h49.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport50
  have h51 := h50.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport51
  have h52 := h51.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport52
  have h53 := h52.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport53
  have h54 := h53.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport54
  have h55 := h54.trans (by norm_num) (by norm_num) BankALongBarrierBlock6.transport55
  have h56 := h55.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport56
  have h57 := h56.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport57
  have h58 := h57.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport58
  have h59 := h58.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport59
  have h60 := h59.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport60
  have h61 := h60.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport61
  have h62 := h61.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport62
  have h63 := h62.trans (by norm_num) (by norm_num) BankALongBarrierBlock7.transport63
  have h64 := h63.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport64
  have h65 := h64.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport65
  have h66 := h65.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport66
  have h67 := h66.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport67
  have h68 := h67.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport68
  have h69 := h68.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport69
  have h70 := h69.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport70
  have h71 := h70.trans (by norm_num) (by norm_num) BankALongBarrierBlock8.transport71
  have h72 := h71.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport72
  have h73 := h72.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport73
  have h74 := h73.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport74
  have h75 := h74.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport75
  have h76 := h75.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport76
  have h77 := h76.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport77
  have h78 := h77.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport78
  have h79 := h78.trans (by norm_num) (by norm_num) BankALongBarrierBlock9.transport79
  have h80 := h79.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport80
  have h81 := h80.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport81
  have h82 := h81.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport82
  have h83 := h82.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport83
  have h84 := h83.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport84
  have h85 := h84.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport85
  have h86 := h85.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport86
  have h87 := h86.trans (by norm_num) (by norm_num) BankALongBarrierBlock10.transport87
  have h88 := h87.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport88
  have h89 := h88.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport89
  have h90 := h89.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport90
  have h91 := h90.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport91
  have h92 := h91.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport92
  have h93 := h92.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport93
  have h94 := h93.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport94
  have h95 := h94.trans (by norm_num) (by norm_num) BankALongBarrierBlock11.transport95
  have h96 := h95.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport96
  have h97 := h96.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport97
  have h98 := h97.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport98
  have h99 := h98.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport99
  have h100 := h99.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport100
  have h101 := h100.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport101
  have h102 := h101.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport102
  have h103 := h102.trans (by norm_num) (by norm_num) BankALongBarrierBlock12.transport103
  have h104 := h103.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport104
  have h105 := h104.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport105
  have h106 := h105.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport106
  have h107 := h106.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport107
  have h108 := h107.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport108
  have h109 := h108.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport109
  have h110 := h109.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport110
  have h111 := h110.trans (by norm_num) (by norm_num) BankALongBarrierBlock13.transport111
  have h112 := h111.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport112
  have h113 := h112.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport113
  have h114 := h113.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport114
  have h115 := h114.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport115
  have h116 := h115.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport116
  have h117 := h116.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport117
  have h118 := h117.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport118
  have h119 := h118.trans (by norm_num) (by norm_num) BankALongBarrierBlock14.transport119
  have h120 := h119.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport120
  have h121 := h120.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport121
  have h122 := h121.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport122
  have h123 := h122.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport123
  have h124 := h123.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport124
  have h125 := h124.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport125
  have h126 := h125.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport126
  have h127 := h126.trans (by norm_num) (by norm_num) BankALongBarrierBlock15.transport127
  have h128 := h127.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport128
  have h129 := h128.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport129
  have h130 := h129.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport130
  have h131 := h130.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport131
  have h132 := h131.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport132
  have h133 := h132.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport133
  have h134 := h133.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport134
  have h135 := h134.trans (by norm_num) (by norm_num) BankALongBarrierBlock16.transport135
  have h136 := h135.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport136
  have h137 := h136.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport137
  have h138 := h137.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport138
  have h139 := h138.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport139
  have h140 := h139.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport140
  have h141 := h140.trans (by norm_num) (by norm_num) BankALongBarrierBlock17.transport141
  simpa only [seed, div_one] using h141

theorem certified_argument (χ : ℝ → ℝ)
    (hχ : ∀ x : ℝ, 0 < x → HasDerivAt χ
      (BankA.projectiveField (BankARationalProjective.spatial x) (χ x)/(rate*x*(1+x))) x)
    (hl : Real.arctan (1/4 : ℝ) ≤ χ seed) (hu : χ seed ≤ Real.arctan 4) :
    χ center ∈ Icc (Real.arctan 1) (Real.arctan 20) := by
  have hb := prefix_transport χ (fun x hx => hχ x (lt_of_lt_of_le (by norm_num [seed]) hx.1)) ⟨hl,hu⟩
  have he := polynomial_interior 1054647883547013225851422084044063109828824648376946748188838436169233005521148738278872163811132328542814003125 1450189272313208237649465524760193315430287339137176112277349858300093055949388816775660204807338622290305099 437450144956602384874500445423524273070633886178642487285154121281990599839875184644702635404610764800000000000 10000000000000000000000000000000000000000
    BankALongBarrierBlock17.lower142 BankALongBarrierBlock17.upper142
    (by decide) (by decide) (by decide) (by decide)
    BankALongBarrierBlock17.lower142_sign
    (fun x hx => by simpa only [eval_scale,Int.cast_one,one_mul] using
      BankALongBarrierBlock17.upper142_sign x hx)
    (ψ := χ) (l := (104879434326106477844892406595617464965557:ℝ)/10000000000000000000000000000000000000000) (u := (104879434326106560211476891963290417367467:ℝ)/10000000000000000000000000000000000000000)
    (L := 1) (U := 20)
    (fun x hx => hχ x (lt_of_lt_of_le (by norm_num) hx.1))
    (by convert hb using 1 <;> norm_num)
    (by norm_num [pieceValue,BankALongBarrierBlock17.lower142,eval])
    (by norm_num [pieceValue,BankALongBarrierBlock17.upper142,eval])
    (by norm_num [lowerValue,mass,BankALongBarrierBlock17.lower142])
    (by norm_num [upperValue,mass,BankALongBarrierBlock17.upper142])
  apply he center
  exact ⟨(by norm_num : (1054647883547013225851422084044063109828824648376946748188838436169233005521148738278872163811132328542814003125:ℝ)/437450144956602384874500445423524273070633886178642487285154121281990599839875184644702635404610764800000000000 ≤ 241421356237/100000000000).trans center_mem.1,
    center_mem.2.trans (by norm_num : (241421356238:ℝ)/100000000000 ≤ (1054647883547013225851422084044063109828824648376946748188838436169233005521148738278872163811132328542814003125+1450189272313208237649465524760193315430287339137176112277349858300093055949388816775660204807338622290305099)/437450144956602384874500445423524273070633886178642487285154121281990599839875184644702635404610764800000000000)⟩

theorem long_actual_transverse_charts (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (translatedFlowedChart false (b-a)) u ∧
      AnalyticAt ℝ (translatedFlowedChart true (b-c)) v ∧
      translatedFlowedChart false (b-a) u = trajectory 1 b ∧
      translatedFlowedChart true (b-c) v = trajectory 1 b ∧
      LinearMap.range (fderiv ℝ (translatedFlowedChart false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (translatedFlowedChart true (b-c)) v).toLinearMap = ⊤ :=
  all_time_transverse_of_certificate 1 20 (by norm_num) certified_argument b

def symmetryChart (j : Fin 12) (alpha : Bool) (t : ℝ) (u : Plane) : Space :=
  lift j (translatedFlowedChart alpha t u)

theorem all_long_actual_transverse_charts (j : Fin 12) (b : ℝ) :
    ∃ a c : ℝ, ∃ u v : Plane,
      ‖u‖ < (data false).radius ∧ ‖v‖ < (data true).radius ∧
      AnalyticAt ℝ (symmetryChart j false (b-a)) u ∧
      AnalyticAt ℝ (symmetryChart j true (b-c)) v ∧
      symmetryChart j false (b-a) u = line j (parameter 1 b) ∧
      symmetryChart j true (b-c) v = line j (parameter 1 b) ∧
      LinearMap.range (fderiv ℝ (symmetryChart j false (b-a)) u).toLinearMap ⊔
        LinearMap.range (fderiv ℝ (symmetryChart j true (b-c)) v).toLinearMap = ⊤ := by
  obtain ⟨a,c,u,v,hu,hv,hua,hva,hup,hvp,hs⟩ := long_actual_transverse_charts b
  refine ⟨a,c,u,v,hu,hv,(lift_analyticAt j _).comp hua,
    (lift_analyticAt j _).comp hva,?_,?_,?_⟩
  · dsimp only [symmetryChart]
    rw [hup]
    exact lift_arc j _
  · dsimp only [symmetryChart]
    rw [hvp]
    exact lift_arc j _
  · have hf := (lift_hasFDerivAt j _).comp u hua.differentiableAt.hasFDerivAt
    have hg := (lift_hasFDerivAt j _).comp v hva.differentiableAt.hasFDerivAt
    rw [show fderiv ℝ (symmetryChart j false (b-a)) u = _ from hf.fderiv,
      show fderiv ℝ (symmetryChart j true (b-c)) v = _ from hg.fderiv]
    change LinearMap.range ((linearWord (words j)).toLinearMap.comp
        (fderiv ℝ (translatedFlowedChart false (b-a)) u).toLinearMap) ⊔
      LinearMap.range ((linearWord (words j)).toLinearMap.comp
        (fderiv ℝ (translatedFlowedChart true (b-c)) v).toLinearMap) = ⊤
    rw [LinearMap.range_comp,LinearMap.range_comp,← Submodule.map_sup,hs,Submodule.map_top]
    exact LinearMap.range_eq_top.mpr (linearWord_surjective _)

end ABCFlow.BankALongCertifiedTransversality
