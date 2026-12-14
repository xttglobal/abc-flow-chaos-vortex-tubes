/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State96
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box96 : Fin 2 → JetChecker.Box := ![![⟨(-580180072387 : ℚ) / 1152921504606846976, (580180068357 : ℚ) / 1152921504606846976⟩, ⟨(-33293252543 : ℚ) / 576460752303423488, (66586505079 : ℚ) / 1152921504606846976⟩, ⟨(-24881573419 : ℚ) / 576460752303423488, (6220393355 : ℚ) / 144115188075855872⟩], ![⟨(-2701712322955 : ℚ) / 576460752303423488, (2701712323173 : ℚ) / 576460752303423488⟩, ⟨(-288121723865 : ℚ) / 576460752303423488, (144060861931 : ℚ) / 288230376151711744⟩, ⟨(-423368368497 : ℚ) / 1152921504606846976, (211684184249 : ℚ) / 576460752303423488⟩]]

def state96 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state96, box96⟩

end ABCFlow.Leg3Tangent.Q2
