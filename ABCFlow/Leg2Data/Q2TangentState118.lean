/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg2Data.Q2State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg2Tangent.Q2

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-694900833299 : ℚ) / 576460752303423488, (1389801667421 : ℚ) / 1152921504606846976⟩, ⟨(-864354513257 : ℚ) / 1152921504606846976, (864354513271 : ℚ) / 1152921504606846976⟩, ⟨(-329977461107 : ℚ) / 1152921504606846976, (329977461123 : ℚ) / 1152921504606846976⟩], ![⟨(-9876954442887 : ℚ) / 1152921504606846976, (9876954442815 : ℚ) / 1152921504606846976⟩, ⟨(-5983237835789 : ℚ) / 1152921504606846976, (186976182369 : ℚ) / 36028797018963968⟩, ⟨(-1122803395799 : ℚ) / 576460752303423488, (140350424475 : ℚ) / 72057594037927936⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg2Trace.Q2.state118, box118⟩

end ABCFlow.Leg2Tangent.Q2
