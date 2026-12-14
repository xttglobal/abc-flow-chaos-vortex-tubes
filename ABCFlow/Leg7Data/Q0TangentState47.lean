/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-237136841 : ℚ) / 1152921504606846976, (237136415 : ℚ) / 1152921504606846976⟩, ⟨(-49955735 : ℚ) / 1152921504606846976, (24977853 : ℚ) / 576460752303423488⟩, ⟨(-39691245 : ℚ) / 1152921504606846976, (39691247 : ℚ) / 1152921504606846976⟩], ![⟨(-11403132323 : ℚ) / 576460752303423488, (2850783083 : ℚ) / 144115188075855872⟩, ⟨(-1925642907 : ℚ) / 1152921504606846976, (1925642909 : ℚ) / 1152921504606846976⟩, ⟨(-7546795 : ℚ) / 9007199254740992, (965989759 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state47, box47⟩

end ABCFlow.Leg7Tangent.Q0
