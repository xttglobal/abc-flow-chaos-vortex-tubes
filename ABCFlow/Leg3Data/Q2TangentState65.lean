/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State65
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box65 : Fin 2 → JetChecker.Box := ![![⟨(-2387953241 : ℚ) / 288230376151711744, (2387952741 : ℚ) / 288230376151711744⟩, ⟨(-2239171201 : ℚ) / 288230376151711744, (2239171199 : ℚ) / 288230376151711744⟩, ⟨(-1970871553 : ℚ) / 288230376151711744, (7883486213 : ℚ) / 1152921504606846976⟩], ![⟨(-101212836807 : ℚ) / 576460752303423488, (101212836929 : ℚ) / 576460752303423488⟩, ⟨(-42050867395 : ℚ) / 576460752303423488, (84101734785 : ℚ) / 1152921504606846976⟩, ⟨(-73636258445 : ℚ) / 1152921504606846976, (73636258445 : ℚ) / 1152921504606846976⟩]]

def state65 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state65, box65⟩

end ABCFlow.Leg3Tangent.Q2
