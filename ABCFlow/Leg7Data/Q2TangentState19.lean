/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-151385 : ℚ) / 288230376151711744, (75693 : ℚ) / 144115188075855872⟩, ⟨(-119519 : ℚ) / 288230376151711744, (119521 : ℚ) / 288230376151711744⟩, ⟨(-115131 : ℚ) / 1152921504606846976, (115131 : ℚ) / 1152921504606846976⟩], ![⟨(-136867239 : ℚ) / 1152921504606846976, (136867243 : ℚ) / 1152921504606846976⟩, ⟨(-108088513 : ℚ) / 1152921504606846976, (108088519 : ℚ) / 1152921504606846976⟩, ⟨(-25420405 : ℚ) / 1152921504606846976, (25420405 : ℚ) / 1152921504606846976⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state19, box19⟩

end ABCFlow.Leg7Tangent.Q2
