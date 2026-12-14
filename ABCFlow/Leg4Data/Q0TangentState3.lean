/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State3
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box3 : Fin 2 → JetChecker.Box := ![![⟨(-4543 : ℚ) / 288230376151711744, (4543 : ℚ) / 288230376151711744⟩, ⟨(-8223 : ℚ) / 576460752303423488, (8223 : ℚ) / 576460752303423488⟩, ⟨(-1857 : ℚ) / 144115188075855872, (1857 : ℚ) / 144115188075855872⟩], ![⟨(-4968499 : ℚ) / 1152921504606846976, (2484251 : ℚ) / 576460752303423488⟩, ⟨(-281951 : ℚ) / 72057594037927936, (281951 : ℚ) / 72057594037927936⟩, ⟨(-4076403 : ℚ) / 1152921504606846976, (4076405 : ℚ) / 1152921504606846976⟩]]

def state3 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state3, box3⟩

end ABCFlow.Leg4Tangent.Q0
