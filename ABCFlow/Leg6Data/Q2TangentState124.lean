/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-398011732039 : ℚ) / 576460752303423488, (199005867911 : ℚ) / 288230376151711744⟩, ⟨(-41133990897 : ℚ) / 1152921504606846976, (41133991069 : ℚ) / 1152921504606846976⟩, ⟨(-14617301189 : ℚ) / 576460752303423488, (7308650595 : ℚ) / 288230376151711744⟩], ![⟨(-6301251044547 : ℚ) / 576460752303423488, (6301251046803 : ℚ) / 576460752303423488⟩, ⟨(-398460544519 : ℚ) / 1152921504606846976, (199230272307 : ℚ) / 576460752303423488⟩, ⟨(-190031245979 : ℚ) / 1152921504606846976, (47507811495 : ℚ) / 288230376151711744⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state124, box124⟩

end ABCFlow.Leg6Tangent.Q2
