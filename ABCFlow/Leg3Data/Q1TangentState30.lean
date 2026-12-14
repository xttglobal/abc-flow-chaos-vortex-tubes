/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-4039255 : ℚ) / 1152921504606846976, (2019639 : ℚ) / 576460752303423488⟩, ⟨(-2749209 : ℚ) / 1152921504606846976, (2749205 : ℚ) / 1152921504606846976⟩, ⟨(-681335 : ℚ) / 1152921504606846976, (340667 : ℚ) / 576460752303423488⟩], ![⟨(-935603087 : ℚ) / 1152921504606846976, (935603101 : ℚ) / 1152921504606846976⟩, ⟨(-301826847 : ℚ) / 576460752303423488, (603653703 : ℚ) / 1152921504606846976⟩, ⟨(-14124651 : ℚ) / 144115188075855872, (112997205 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state30, box30⟩

end ABCFlow.Leg3Tangent.Q1
