/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State64
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box64 : Fin 2 → JetChecker.Box := ![![⟨(-8678770105 : ℚ) / 1152921504606846976, (8678771571 : ℚ) / 1152921504606846976⟩, ⟨(-3564899283 : ℚ) / 576460752303423488, (3564899283 : ℚ) / 576460752303423488⟩, ⟨(-3404844215 : ℚ) / 576460752303423488, (6809688431 : ℚ) / 1152921504606846976⟩], ![⟨(-202585150435 : ℚ) / 1152921504606846976, (50646287985 : ℚ) / 288230376151711744⟩, ⟨(-17032430051 : ℚ) / 288230376151711744, (68129720207 : ℚ) / 1152921504606846976⟩, ⟨(-64652627721 : ℚ) / 1152921504606846976, (32326313859 : ℚ) / 576460752303423488⟩]]

def state64 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state64, box64⟩

end ABCFlow.Leg3Tangent.Q1
