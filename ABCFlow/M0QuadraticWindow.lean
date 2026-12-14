/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.M0QuadraticTrace.Step19
import ABCFlow.M0QuadraticTrace.Step20
import ABCFlow.M0QuadraticTrace.Step21
import ABCFlow.M0QuadraticTrace.Step22
import ABCFlow.M0QuadraticTrace.Step23
import ABCFlow.M0QuadraticTrace.Step24
import ABCFlow.M0QuadraticTrace.Step25
import ABCFlow.M0QuadraticTrace.Step26
import ABCFlow.M0QuadraticTrace.Step27
import ABCFlow.M0QuadraticTrace.Step28
import ABCFlow.M0QuadraticTrace.Step29
import ABCFlow.M0QuadraticTrace.Step30
import ABCFlow.M0QuadraticTrace.Step31
import ABCFlow.M0QuadraticTrace.Step32
import ABCFlow.M0QuadraticTrace.Step33
import ABCFlow.M0QuadraticTrace.Step34
import ABCFlow.M0QuadraticTrace.Step35
import ABCFlow.M0QuadraticTrace.Step36
import ABCFlow.M0QuadraticTrace.Step37
import ABCFlow.M0QuadraticTrace.Step38
import ABCFlow.M0QuadraticTrace.Step39
import ABCFlow.M0QuadraticTrace.Step40
import ABCFlow.M0QuadraticTrace.Step41
import ABCFlow.M0QuadraticTrace.Step42
import ABCFlow.M0QuadraticTrace.Step43
import ABCFlow.M0QuadraticTrace.Step44
import ABCFlow.M0QuadraticTrace.Step45
import ABCFlow.M0QuadraticTrace.Step46
import ABCFlow.M0QuadraticTrace.Step47
import ABCFlow.M0QuadraticTrace.Step48
import ABCFlow.M0QuadraticTrace.Step49
import ABCFlow.M0QuadraticTrace.Step50
import ABCFlow.M0QuadraticTrace.Step51
import ABCFlow.M0QuadraticTrace.Step52
import ABCFlow.M0QuadraticTrace.Step53
import ABCFlow.M0QuadraticTrace.Step54
import ABCFlow.M0QuadraticTrace.Step55
import ABCFlow.M0QuadraticTrace.Step56
import ABCFlow.M0QuadraticTrace.Step57
import ABCFlow.M0QuadraticTrace.Step58
import ABCFlow.M0QuadraticTrace.Step59
import ABCFlow.M0QuadraticTrace.Step60
import ABCFlow.M0QuadraticTrace.Step61
import ABCFlow.M0QuadraticTrace.Step62
import ABCFlow.M0QuadraticTrace.Step63
import ABCFlow.M0QuadraticTrace.Step64
import ABCFlow.M0QuadraticTrace.Step65
import ABCFlow.M0QuadraticTrace.Step66
import ABCFlow.M0QuadraticTrace.Step67
import ABCFlow.M0QuadraticTrace.Step68
import ABCFlow.M0QuadraticTrace.Step69
import ABCFlow.M0QuadraticTrace.Step70
import ABCFlow.M0QuadraticTrace.Step71
import ABCFlow.M0QuadraticTrace.Step72
import ABCFlow.M0QuadraticTrace.Step73
import ABCFlow.M0QuadraticTrace.Step74
import ABCFlow.RectangleTrace
import ABCFlow.EventLegData

/-! Actual first section return for the whole frozen M0, in the original time bracket. -/

set_option autoImplicit false

namespace ABCFlow.M0QuadraticWindow

open Set M0QuadraticTrace

def before : List QuadraticStepCertificate := [step0, step1, step2, step3, step4, step5, step6, step7, step8, step9, step10, step11, step12, step13, step14, step15, step16, step17, step18, step19, step20, step21, step22, step23, step24, step25, step26, step27, step28, step29, step30, step31, step32, step33, step34, step35, step36, step37, step38, step39, step40, step41, step42, step43, step44, step45, step46, step47, step48, step49, step50, step51, step52, step53, step54, step55, step56, step57, step58, step59, step60, step61, step62, step63, step64, step65, step66, step67, step68, step69, step70, step71, step72, step73]

theorem before_accepted : QuadraticTrace.check state0 before = true := by
  refine QuadraticTrace.check_cons_of_parts _ step0 _ rfl step0_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step1 _ rfl step1_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step2 _ rfl step2_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step3 _ rfl step3_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step4 _ rfl step4_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step5 _ rfl step5_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step6 _ rfl step6_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step7 _ rfl step7_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step8 _ rfl step8_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step9 _ rfl step9_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step10 _ rfl step10_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step11 _ rfl step11_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step12 _ rfl step12_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step13 _ rfl step13_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step14 _ rfl step14_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step15 _ rfl step15_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step16 _ rfl step16_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step17 _ rfl step17_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step18 _ rfl step18_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step19 _ rfl step19_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step20 _ rfl step20_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step21 _ rfl step21_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step22 _ rfl step22_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step23 _ rfl step23_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step24 _ rfl step24_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step25 _ rfl step25_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step26 _ rfl step26_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step27 _ rfl step27_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step28 _ rfl step28_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step29 _ rfl step29_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step30 _ rfl step30_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step31 _ rfl step31_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step32 _ rfl step32_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step33 _ rfl step33_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step34 _ rfl step34_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step35 _ rfl step35_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step36 _ rfl step36_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step37 _ rfl step37_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step38 _ rfl step38_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step39 _ rfl step39_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step40 _ rfl step40_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step41 _ rfl step41_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step42 _ rfl step42_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step43 _ rfl step43_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step44 _ rfl step44_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step45 _ rfl step45_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step46 _ rfl step46_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step47 _ rfl step47_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step48 _ rfl step48_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step49 _ rfl step49_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step50 _ rfl step50_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step51 _ rfl step51_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step52 _ rfl step52_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step53 _ rfl step53_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step54 _ rfl step54_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step55 _ rfl step55_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step56 _ rfl step56_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step57 _ rfl step57_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step58 _ rfl step58_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step59 _ rfl step59_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step60 _ rfl step60_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step61 _ rfl step61_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step62 _ rfl step62_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step63 _ rfl step63_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step64 _ rfl step64_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step65 _ rfl step65_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step66 _ rfl step66_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step67 _ rfl step67_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step68 _ rfl step68_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step69 _ rfl step69_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step70 _ rfl step70_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step71 _ rfl step71_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step72 _ rfl step72_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step73 _ rfl step73_accepted ?_
  rfl

theorem before_elapsed : QuadraticTrace.elapsed before = (4245877671 : ℚ) / 500000000 := by decide +kernel

def corridor : List QuadraticStepCertificate := [step2, step3, step4, step5, step6, step7, step8, step9, step10, step11, step12, step13, step14, step15, step16, step17, step18, step19, step20, step21, step22, step23, step24, step25, step26, step27, step28, step29, step30, step31, step32, step33, step34, step35, step36, step37, step38, step39, step40, step41, step42, step43, step44, step45, step46, step47, step48, step49, step50, step51, step52, step53, step54, step55, step56, step57, step58, step59, step60, step61, step62, step63, step64, step65, step66, step67, step68, step69, step70, step71, step72, step73]

theorem corridor_accepted : QuadraticTrace.check state2 corridor = true := by
  refine QuadraticTrace.check_cons_of_parts _ step2 _ rfl step2_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step3 _ rfl step3_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step4 _ rfl step4_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step5 _ rfl step5_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step6 _ rfl step6_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step7 _ rfl step7_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step8 _ rfl step8_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step9 _ rfl step9_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step10 _ rfl step10_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step11 _ rfl step11_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step12 _ rfl step12_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step13 _ rfl step13_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step14 _ rfl step14_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step15 _ rfl step15_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step16 _ rfl step16_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step17 _ rfl step17_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step18 _ rfl step18_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step19 _ rfl step19_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step20 _ rfl step20_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step21 _ rfl step21_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step22 _ rfl step22_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step23 _ rfl step23_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step24 _ rfl step24_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step25 _ rfl step25_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step26 _ rfl step26_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step27 _ rfl step27_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step28 _ rfl step28_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step29 _ rfl step29_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step30 _ rfl step30_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step31 _ rfl step31_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step32 _ rfl step32_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step33 _ rfl step33_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step34 _ rfl step34_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step35 _ rfl step35_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step36 _ rfl step36_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step37 _ rfl step37_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step38 _ rfl step38_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step39 _ rfl step39_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step40 _ rfl step40_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step41 _ rfl step41_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step42 _ rfl step42_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step43 _ rfl step43_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step44 _ rfl step44_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step45 _ rfl step45_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step46 _ rfl step46_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step47 _ rfl step47_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step48 _ rfl step48_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step49 _ rfl step49_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step50 _ rfl step50_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step51 _ rfl step51_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step52 _ rfl step52_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step53 _ rfl step53_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step54 _ rfl step54_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step55 _ rfl step55_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step56 _ rfl step56_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step57 _ rfl step57_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step58 _ rfl step58_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step59 _ rfl step59_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step60 _ rfl step60_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step61 _ rfl step61_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step62 _ rfl step62_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step63 _ rfl step63_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step64 _ rfl step64_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step65 _ rfl step65_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step66 _ rfl step66_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step67 _ rfl step67_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step68 _ rfl step68_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step69 _ rfl step69_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step70 _ rfl step70_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step71 _ rfl step71_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step72 _ rfl step72_accepted ?_
  refine QuadraticTrace.check_cons_of_parts _ step73 _ rfl step73_accepted ?_
  rfl

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem corridor_slabs : ∀ c ∈ corridor, EventTrace.SlabValid 1 c.tubeBox := by decide +kernel

def event : EventWindowCertificate where
  left := (4245877671 : ℚ) / 500000000
  right := (8497021593 : ℚ) / 1000000000
  winding := 1
  leftBox := ![⟨(123073392860936295322579294072518981 : ℚ) / 664613997892457936451903530140172288, (253213849121934288936739806441263493 : ℚ) / 1329227995784915872903807060280344576⟩, ⟨(160884478481543000055897206094022833 : ℚ) / 1329227995784915872903807060280344576, (41618382812522772390854856555015171 : ℚ) / 332306998946228968225951765070086144⟩, ⟨(6259976438585693162142561174460206257 : ℚ) / 664613997892457936451903530140172288, (782979364304617246366183666215424765 : ℚ) / 83076749736557242056487941267521536⟩]
  rightBox := ![⟨(63278541066717930766004371482151909 : ℚ) / 332306998946228968225951765070086144, (130072116705938883249422183574877019 : ℚ) / 664613997892457936451903530140172288⟩, ⟨(155227815592540217088760785027827473 : ℚ) / 1329227995784915872903807060280344576, (80390214048071878332551021150523539 : ℚ) / 664613997892457936451903530140172288⟩, ⟨(6263844677860445942887915870527097283 : ℚ) / 664613997892457936451903530140172288, (12535370166161085953833373182095276233 : ℚ) / 1329227995784915872903807060280344576⟩]
  tubeBox := ![⟨(106741108110114341 : ℚ) / 576460752303423488, (112835648038149533 : ℚ) / 576460752303423488⟩, ⟨(134607260039288025 : ℚ) / 1152921504606846976, (144408362054648137 : ℚ) / 1152921504606846976⟩, ⟨(10859312199464915839 : ℚ) / 1152921504606846976, (5436366012436958741 : ℚ) / 576460752303423488⟩]
  trigOrder := 16
  reductionWinding := ![0, 0, 1]
  reflect := ![false, false, true]
  fieldBox := ![⟨(4548734662101015757 : ℚ) / 4611686018427387904, (18428678986721642333 : ℚ) / 18446744073709551616⟩, ⟨(-15054364359583213267 : ℚ) / 18446744073709551616, (-7427582490527841297 : ℚ) / 9223372036854775808⟩, ⟨(20241943410587473737 : ℚ) / 18446744073709551616, (10218639573098498247 : ℚ) / 9223372036854775808⟩]

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem event_accepted : event.check = true := by decide +kernel

set_option maxHeartbeats 128000000 in
set_option maxRecDepth 65536 in
theorem trace_accepted : event.traceCheck state74 [step74] = true := by
  rw [EventWindowCertificate.traceCheck, Bool.and_eq_true]
  refine ⟨QuadraticTrace.check_cons_of_parts _ _ _ rfl step74_accepted rfl, ?_⟩
  decide +kernel

theorem encloses : event.Encloses ((Geometry.rectangles 4).chart '' HSet.square) := by
  apply RectangleTrace.eventEncloses 4 before [step74] before_accepted event before_elapsed
  exact trace_accepted

theorem early {v : Plane} (hv : v ∈ HSet.square) {t : ℝ}
    (ht : t ∈ Ioo 0 (event.left : ℝ)) :
    torusFlow t (project ((Geometry.rectangles 4).chart v)) ∉ sectionPlane := by
  apply RectangleTrace.no_section_return 4 [step0, step1] corridor
    (QuadraticTrace.check_cons_of_parts _ _ _ rfl step0_accepted
      (QuadraticTrace.check_cons_of_parts _ _ _ rfl step1_accepted rfl))
    corridor_accepted (by simp [corridor]) (by norm_num [QuadraticTrace.elapsed, step0, step1, base0, base1, position0, position1])
    (fun _ => 1) corridor_slabs hv
  have he : (QuadraticTrace.elapsed [step0, step1] : ℝ) + QuadraticTrace.elapsed corridor = event.left := by
    have hh : QuadraticTrace.elapsed [step0, step1] + QuadraticTrace.elapsed corridor = event.left := by decide +kernel
    exact_mod_cast hh
  exact ⟨ht.1, he ▸ ht.2.le⟩

noncomputable def legWindow : SectionLegWindow 5 :=
  SectionLegWindow.ofCertificate event event_accepted
    ((Geometry.rectangles 4).chart '' HSet.square) encloses ![0, 0, 1] rfl
    (fun u => ⟨u, u.property, rfl⟩) (fun u t ht => early u.property ht)
    (by change ((4245877671 : ℝ) / 500000000) ≤ (event.left : ℝ); norm_num [event])
    (by change (event.right : ℝ) ≤ ((8497021593 : ℝ) / 1000000000); norm_num [event])

end ABCFlow.M0QuadraticWindow
