/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State26
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box26 : Fin 2 → JetChecker.Box := ![![⟨(-1048195 : ℚ) / 576460752303423488, (524097 : ℚ) / 288230376151711744⟩, ⟨(-823613 : ℚ) / 576460752303423488, (1647199 : ℚ) / 1152921504606846976⟩, ⟨(-336893 : ℚ) / 1152921504606846976, (168447 : ℚ) / 576460752303423488⟩], ![⟨(-225602937 : ℚ) / 576460752303423488, (451205869 : ℚ) / 1152921504606846976⟩, ⟨(-352499965 : ℚ) / 1152921504606846976, (88124993 : ℚ) / 288230376151711744⟩, ⟨(-64289011 : ℚ) / 1152921504606846976, (32144505 : ℚ) / 576460752303423488⟩]]

def state26 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state26, box26⟩

end ABCFlow.Leg7Tangent.Q0
