/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State66
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box66 : Fin 2 → JetChecker.Box := ![![⟨(-8238086791 : ℚ) / 576460752303423488, (16476170801 : ℚ) / 1152921504606846976⟩, ⟨(-15683093139 : ℚ) / 1152921504606846976, (3920773281 : ℚ) / 288230376151711744⟩, ⟨(-13835084229 : ℚ) / 1152921504606846976, (3458771057 : ℚ) / 288230376151711744⟩], ![⟨(-68439809729 : ℚ) / 288230376151711744, (136879619513 : ℚ) / 576460752303423488⟩, ⟨(-62585337019 : ℚ) / 576460752303423488, (125170674043 : ℚ) / 1152921504606846976⟩, ⟨(-54947724303 : ℚ) / 576460752303423488, (3434232769 : ℚ) / 36028797018963968⟩]]

def state66 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state66, box66⟩

end ABCFlow.Leg7Tangent.Q0
