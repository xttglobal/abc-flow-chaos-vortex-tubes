/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-6044761807 : ℚ) / 576460752303423488, (6044761057 : ℚ) / 576460752303423488⟩, ⟨(-1266740939 : ℚ) / 144115188075855872, (5066963751 : ℚ) / 576460752303423488⟩, ⟨(-9698932779 : ℚ) / 1152921504606846976, (1212366597 : ℚ) / 144115188075855872⟩], ![⟨(-215207257703 : ℚ) / 1152921504606846976, (107603628609 : ℚ) / 576460752303423488⟩, ⟨(-39067103769 : ℚ) / 576460752303423488, (78134207531 : ℚ) / 1152921504606846976⟩, ⟨(-74322432641 : ℚ) / 1152921504606846976, (74322432639 : ℚ) / 1152921504606846976⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state64, box64⟩

end ABCFlow.Leg8Tangent.Q2
