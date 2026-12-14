/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.KAMCoreIC0.Lower.Block0
import ABCFlow.KAMCoreIC0.Lower.Block1
import ABCFlow.KAMCoreIC0.Lower.Block2
import ABCFlow.KAMCoreIC0.Lower.Block3
import ABCFlow.KAMCoreIC0.Lower.Block4
import ABCFlow.KAMCoreIC0.Lower.Block5
import ABCFlow.KAMCoreIC0.Lower.Block6
import ABCFlow.FlowTrace
set_option autoImplicit false
set_option maxRecDepth 65536
namespace ABCFlow.KAMCoreIC0.Lower
def initial : JetChecker.Box := ![⟨(-314159265358979323847 : ℚ) / 200000000000000000000, (-157079632679489661923 : ℚ) / 100000000000000000000⟩, ⟨(0 : ℚ) / 1, (0 : ℚ) / 1⟩, ⟨(44299326001212061398416273887422747 : ℚ) / 36028797018963968000000000000000000, (88598652002424122797114566043194783 : ℚ) / 72057594037927936000000000000000000⟩]
def finalBox : JetChecker.Box := ![⟨(-9693 : ℚ) / 576460752303423488, (-1207 : ℚ) / 72057594037927936⟩, ⟨(-393426432480452185 : ℚ) / 1152921504606846976, (-196713216240226049 : ℚ) / 576460752303423488⟩, ⟨(1811004864519255427 : ℚ) / 1152921504606846976, (905502432259627745 : ℚ) / 576460752303423488⟩]
def trace : List FlowStepCertificate := [position0, position1, position2, position3, position4, position5, position6, position7, position8, position9, position10, position11, position12, position13, position14, position15, position16, position17, position18, position19, position20, position21, position22, position23, position24, position25]
theorem trace_accepted : FlowTrace.check initial trace = true := by
  simp only [trace, FlowTrace.check_cons, FlowTrace.check_nil,
    position0_accepted, position1_accepted, position2_accepted, position3_accepted, position4_accepted, position5_accepted, position6_accepted, position7_accepted, position8_accepted, position9_accepted, position10_accepted, position11_accepted, position12_accepted, position13_accepted, position14_accepted, position15_accepted, position16_accepted, position17_accepted, position18_accepted, position19_accepted, position20_accepted, position21_accepted, position22_accepted, position23_accepted, position24_accepted, position25_accepted, Bool.true_and, Bool.and_true, Bool.and_eq_true]
  decide +kernel
theorem elapsed_exact : FlowTrace.elapsed trace = (6470554641956673 : ℚ) / 8000000000000000 := by decide +kernel
theorem finish_exact : FlowTrace.finish initial trace = finalBox := rfl
end ABCFlow.KAMCoreIC0.Lower
