/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-2344628271087 : ℚ) / 576460752303423488, (4689256541717 : ℚ) / 1152921504606846976⟩, ⟨(-997498780851 : ℚ) / 1152921504606846976, (997498780835 : ℚ) / 1152921504606846976⟩, ⟨(-79071729453 : ℚ) / 288230376151711744, (79071729451 : ℚ) / 288230376151711744⟩], ![⟨(-28329111093499 : ℚ) / 1152921504606846976, (28329111096253 : ℚ) / 1152921504606846976⟩, ⟨(-2955978691147 : ℚ) / 576460752303423488, (1477989345577 : ℚ) / 288230376151711744⟩, ⟨(-922683639419 : ℚ) / 576460752303423488, (1845367278843 : ℚ) / 1152921504606846976⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state124, box124⟩

end ABCFlow.Leg8Tangent.Q0
