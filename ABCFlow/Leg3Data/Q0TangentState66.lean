/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-10113780943 : ℚ) / 1152921504606846976, (10113780467 : ℚ) / 1152921504606846976⟩, ⟨(-10551417119 : ℚ) / 1152921504606846976, (5275708557 : ℚ) / 576460752303423488⟩, ⟨(-8872712943 : ℚ) / 1152921504606846976, (8872712947 : ℚ) / 1152921504606846976⟩], ![⟨(-24567669345 : ℚ) / 144115188075855872, (196541356391 : ℚ) / 1152921504606846976⟩, ⟨(-97543274581 : ℚ) / 1152921504606846976, (97543274591 : ℚ) / 1152921504606846976⟩, ⟨(-40789264879 : ℚ) / 576460752303423488, (81578529759 : ℚ) / 1152921504606846976⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q0.state66, box66⟩

end ABCFlow.Leg3Tangent.Q0
