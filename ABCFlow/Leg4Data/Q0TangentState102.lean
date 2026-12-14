/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q0State102
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q0

def box102 : Fin 2 → JetChecker.Box := ![![⟨(-360593450245 : ℚ) / 576460752303423488, (360593448613 : ℚ) / 576460752303423488⟩, ⟨(-133255296171 : ℚ) / 1152921504606846976, (133255296159 : ℚ) / 1152921504606846976⟩, ⟨(-73517874299 : ℚ) / 1152921504606846976, (73517874305 : ℚ) / 1152921504606846976⟩], ![⟨(-1510948381345 : ℚ) / 288230376151711744, (3021896761855 : ℚ) / 576460752303423488⟩, ⟨(-243773414281 : ℚ) / 288230376151711744, (243773414289 : ℚ) / 288230376151711744⟩, ⟨(-127761757163 : ℚ) / 288230376151711744, (127761757159 : ℚ) / 288230376151711744⟩]]

def state102 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q0.state102, box102⟩

end ABCFlow.Leg4Tangent.Q0
