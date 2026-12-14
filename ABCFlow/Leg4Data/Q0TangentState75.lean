/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State75
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box75 : Fin 2 → JetChecker.Box := ![![⟨(-3720585571 : ℚ) / 144115188075855872, (29764683891 : ℚ) / 1152921504606846976⟩, ⟨(-36184651471 : ℚ) / 1152921504606846976, (36184651455 : ℚ) / 1152921504606846976⟩, ⟨(-29860909443 : ℚ) / 1152921504606846976, (3732613681 : ℚ) / 144115188075855872⟩], ![⟨(-73868071003 : ℚ) / 288230376151711744, (73868070925 : ℚ) / 288230376151711744⟩, ⟨(-74266089041 : ℚ) / 288230376151711744, (74266089039 : ℚ) / 288230376151711744⟩, ⟨(-121809000631 : ℚ) / 576460752303423488, (121809000623 : ℚ) / 576460752303423488⟩]]

def state75 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state75, box75⟩

end ABCFlow.Leg4Tangent.Q0
