/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State30
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box30 : Fin 2 → JetChecker.Box := ![![⟨(-3793499 : ℚ) / 1152921504606846976, (3793479 : ℚ) / 1152921504606846976⟩, ⟨(-2585633 : ℚ) / 1152921504606846976, (2585593 : ℚ) / 1152921504606846976⟩, ⟨(-641019 : ℚ) / 1152921504606846976, (320509 : ℚ) / 576460752303423488⟩], ![⟨(-233204891 : ℚ) / 288230376151711744, (932819585 : ℚ) / 1152921504606846976⟩, ⟨(-150720655 : ℚ) / 288230376151711744, (150720657 : ℚ) / 288230376151711744⟩, ⟨(-112988995 : ℚ) / 1152921504606846976, (112988995 : ℚ) / 1152921504606846976⟩]]

def state30 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state30, box30⟩

end ABCFlow.Leg4Tangent.Q3
