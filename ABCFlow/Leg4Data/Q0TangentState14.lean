/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State14
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box14 : Fin 2 → JetChecker.Box := ![![⟨(-62079 : ℚ) / 288230376151711744, (485 : ℚ) / 2251799813685248⟩, ⟨(-173087 : ℚ) / 1152921504606846976, (43271 : ℚ) / 288230376151711744⟩, ⟨(-21875 : ℚ) / 288230376151711744, (10937 : ℚ) / 144115188075855872⟩], ![⟨(-35767137 : ℚ) / 576460752303423488, (71534277 : ℚ) / 1152921504606846976⟩, ⟨(-49990181 : ℚ) / 1152921504606846976, (49990179 : ℚ) / 1152921504606846976⟩, ⟨(-12660307 : ℚ) / 576460752303423488, (25320613 : ℚ) / 1152921504606846976⟩]]

def state14 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state14, box14⟩

end ABCFlow.Leg4Tangent.Q0
