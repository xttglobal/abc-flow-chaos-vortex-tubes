/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State100
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box100 : Fin 2 → JetChecker.Box := ![![⟨(-27900943849 : ℚ) / 1152921504606846976, (871904499 : ℚ) / 36028797018963968⟩, ⟨(-13374194089 : ℚ) / 576460752303423488, (26748388461 : ℚ) / 1152921504606846976⟩, ⟨(-15987129 : ℚ) / 72057594037927936, (127897031 : ℚ) / 576460752303423488⟩], ![⟨(-468629429067 : ℚ) / 1152921504606846976, (468629428991 : ℚ) / 1152921504606846976⟩, ⟨(-427294985475 : ℚ) / 1152921504606846976, (427294985471 : ℚ) / 1152921504606846976⟩, ⟨(-975618931 : ℚ) / 288230376151711744, (1951237861 : ℚ) / 576460752303423488⟩]]

def state100 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state100, box100⟩

end ABCFlow.Leg6Tangent.Q0
