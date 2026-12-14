/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State95
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box95 : Fin 2 → JetChecker.Box := ![![⟨(-274429922823 : ℚ) / 576460752303423488, (548859848221 : ℚ) / 1152921504606846976⟩, ⟨(-62938680385 : ℚ) / 1152921504606846976, (62938680381 : ℚ) / 1152921504606846976⟩, ⟨(-46626369443 : ℚ) / 1152921504606846976, (5828296181 : ℚ) / 144115188075855872⟩], ![⟨(-5114556307081 : ℚ) / 1152921504606846976, (5114556309741 : ℚ) / 1152921504606846976⟩, ⟨(-275133303013 : ℚ) / 576460752303423488, (550266606027 : ℚ) / 1152921504606846976⟩, ⟨(-402093005693 : ℚ) / 1152921504606846976, (100523251423 : ℚ) / 288230376151711744⟩]]

def state95 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state95, box95⟩

end ABCFlow.Leg3Tangent.Q1
