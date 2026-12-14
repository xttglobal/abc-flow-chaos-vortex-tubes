/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State88
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box88 : Fin 2 → JetChecker.Box := ![![⟨(-287908809319 : ℚ) / 1152921504606846976, (143954405531 : ℚ) / 576460752303423488⟩, ⟨(-34387116951 : ℚ) / 576460752303423488, (2149194809 : ℚ) / 36028797018963968⟩, ⟨(-43209921079 : ℚ) / 1152921504606846976, (675155017 : ℚ) / 18014398509481984⟩], ![⟨(-2528048202637 : ℚ) / 1152921504606846976, (2528048202545 : ℚ) / 1152921504606846976⟩, ⟨(-576535692621 : ℚ) / 1152921504606846976, (576535692631 : ℚ) / 1152921504606846976⟩, ⟨(-180857778499 : ℚ) / 576460752303423488, (361715556993 : ℚ) / 1152921504606846976⟩]]

def state88 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state88, box88⟩

end ABCFlow.Leg2Tangent.Q2
