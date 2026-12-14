/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State151
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box151 : Fin 2 → JetChecker.Box := ![![⟨(-2607539266931 : ℚ) / 1152921504606846976, (651884818385 : ℚ) / 288230376151711744⟩, ⟨(-282434214283 : ℚ) / 1152921504606846976, (70608553589 : ℚ) / 288230376151711744⟩, ⟨(-4163415317 : ℚ) / 36028797018963968, (133229290151 : ℚ) / 1152921504606846976⟩], ![⟨(-13521198763763 : ℚ) / 576460752303423488, (13521198763181 : ℚ) / 576460752303423488⟩, ⟨(-1808524609281 : ℚ) / 1152921504606846976, (904262304639 : ℚ) / 576460752303423488⟩, ⟨(-6368106577 : ℚ) / 9007199254740992, (407558820927 : ℚ) / 576460752303423488⟩]]

def state151 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state151, box151⟩

end ABCFlow.Leg6Tangent.Q0
