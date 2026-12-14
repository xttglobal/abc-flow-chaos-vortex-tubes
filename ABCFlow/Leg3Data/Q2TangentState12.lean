/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State12
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box12 : Fin 2 → JetChecker.Box := ![![⟨(-178261 : ℚ) / 1152921504606846976, (178261 : ℚ) / 1152921504606846976⟩, ⟨(-16537 : ℚ) / 144115188075855872, (66147 : ℚ) / 576460752303423488⟩, ⟨(-88165 : ℚ) / 1152921504606846976, (88163 : ℚ) / 1152921504606846976⟩], ![⟨(-12069371 : ℚ) / 288230376151711744, (24138743 : ℚ) / 576460752303423488⟩, ⟨(-1123603 : ℚ) / 36028797018963968, (8988823 : ℚ) / 288230376151711744⟩, ⟨(-24031587 : ℚ) / 1152921504606846976, (24031589 : ℚ) / 1152921504606846976⟩]]

def state12 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state12, box12⟩

end ABCFlow.Leg3Tangent.Q2
