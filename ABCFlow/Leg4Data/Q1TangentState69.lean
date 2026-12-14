/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q1State69
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q1

def box69 : Fin 2 → JetChecker.Box := ![![⟨(-13644380247 : ℚ) / 1152921504606846976, (3411095605 : ℚ) / 288230376151711744⟩, ⟨(-17186244673 : ℚ) / 1152921504606846976, (17186244685 : ℚ) / 1152921504606846976⟩, ⟨(-8017081943 : ℚ) / 576460752303423488, (16034163887 : ℚ) / 1152921504606846976⟩], ![⟨(-107395866479 : ℚ) / 576460752303423488, (107395865089 : ℚ) / 576460752303423488⟩, ⟨(-143082981349 : ℚ) / 1152921504606846976, (143082981341 : ℚ) / 1152921504606846976⟩, ⟨(-132708267879 : ℚ) / 1152921504606846976, (16588533485 : ℚ) / 144115188075855872⟩]]

def state69 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q1.state69, box69⟩

end ABCFlow.Leg4Tangent.Q1
