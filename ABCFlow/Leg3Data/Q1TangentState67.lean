/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State67
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box67 : Fin 2 → JetChecker.Box := ![![⟨(-10665927995 : ℚ) / 1152921504606846976, (10665929135 : ℚ) / 1152921504606846976⟩, ⟨(-5994021707 : ℚ) / 576460752303423488, (5994021707 : ℚ) / 576460752303423488⟩, ⟨(-338929629 : ℚ) / 36028797018963968, (338929629 : ℚ) / 36028797018963968⟩], ![⟨(-5973242357 : ℚ) / 36028797018963968, (191143756595 : ℚ) / 1152921504606846976⟩, ⟨(-27492332819 : ℚ) / 288230376151711744, (109969331277 : ℚ) / 1152921504606846976⟩, ⟨(-98902596077 : ℚ) / 1152921504606846976, (98902596075 : ℚ) / 1152921504606846976⟩]]

def state67 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state67, box67⟩

end ABCFlow.Leg3Tangent.Q1
