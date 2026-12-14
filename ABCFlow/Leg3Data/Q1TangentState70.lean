/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State70
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box70 : Fin 2 → JetChecker.Box := ![![⟨(-6425300477 : ℚ) / 576460752303423488, (3212650439 : ℚ) / 288230376151711744⟩, ⟨(-20045151309 : ℚ) / 1152921504606846976, (20045151309 : ℚ) / 1152921504606846976⟩, ⟨(-8207533191 : ℚ) / 576460752303423488, (16415066381 : ℚ) / 1152921504606846976⟩], ![⟨(-181631216609 : ℚ) / 1152921504606846976, (181631217431 : ℚ) / 1152921504606846976⟩, ⟨(-181547983283 : ℚ) / 1152921504606846976, (90773991643 : ℚ) / 576460752303423488⟩, ⟨(-147663466321 : ℚ) / 1152921504606846976, (147663466321 : ℚ) / 1152921504606846976⟩]]

def state70 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state70, box70⟩

end ABCFlow.Leg3Tangent.Q1
