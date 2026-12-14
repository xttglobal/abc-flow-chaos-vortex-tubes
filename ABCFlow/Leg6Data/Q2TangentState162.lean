/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State162
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box162 : Fin 2 → JetChecker.Box := ![![⟨(-1802637692061 : ℚ) / 576460752303423488, (1802637697443 : ℚ) / 576460752303423488⟩, ⟨(-596517327675 : ℚ) / 1152921504606846976, (596517327739 : ℚ) / 1152921504606846976⟩, ⟨(-298515435643 : ℚ) / 1152921504606846976, (74628858909 : ℚ) / 288230376151711744⟩], ![⟨(-18068477609237 : ℚ) / 576460752303423488, (36136955224987 : ℚ) / 1152921504606846976⟩, ⟨(-3325040876087 : ℚ) / 1152921504606846976, (3325040876127 : ℚ) / 1152921504606846976⟩, ⟨(-190472669471 : ℚ) / 144115188075855872, (1523781355767 : ℚ) / 1152921504606846976⟩]]

def state162 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state162, box162⟩

end ABCFlow.Leg6Tangent.Q2
