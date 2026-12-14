/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State23
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box23 : Fin 2 → JetChecker.Box := ![![⟨(-619453 : ℚ) / 576460752303423488, (309725 : ℚ) / 288230376151711744⟩, ⟨(-499931 : ℚ) / 576460752303423488, (249967 : ℚ) / 288230376151711744⟩, ⟨(-48017 : ℚ) / 288230376151711744, (48017 : ℚ) / 288230376151711744⟩], ![⟨(-65967227 : ℚ) / 288230376151711744, (263868905 : ℚ) / 1152921504606846976⟩, ⟨(-213038689 : ℚ) / 1152921504606846976, (106519347 : ℚ) / 576460752303423488⟩, ⟨(-37917475 : ℚ) / 1152921504606846976, (37917475 : ℚ) / 1152921504606846976⟩]]

def state23 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state23, box23⟩

end ABCFlow.Leg8Tangent.Q3
