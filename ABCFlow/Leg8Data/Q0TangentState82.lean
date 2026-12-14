/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-151999689005 : ℚ) / 1152921504606846976, (37999922175 : ℚ) / 288230376151711744⟩, ⟨(-64175499309 : ℚ) / 1152921504606846976, (64175499309 : ℚ) / 1152921504606846976⟩, ⟨(-76546684533 : ℚ) / 1152921504606846976, (38273342263 : ℚ) / 576460752303423488⟩], ![⟨(-577039092055 : ℚ) / 576460752303423488, (1154078185781 : ℚ) / 1152921504606846976⟩, ⟨(-463761262141 : ℚ) / 1152921504606846976, (231880631073 : ℚ) / 576460752303423488⟩, ⟨(-552328056065 : ℚ) / 1152921504606846976, (552328056067 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state82, box82⟩

end ABCFlow.Leg8Tangent.Q0
