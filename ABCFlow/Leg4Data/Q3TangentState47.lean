/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-176933227 : ℚ) / 1152921504606846976, (88466383 : ℚ) / 576460752303423488⟩, ⟨(-35016559 : ℚ) / 1152921504606846976, (17508267 : ℚ) / 576460752303423488⟩, ⟨(-7178797 : ℚ) / 288230376151711744, (28715187 : ℚ) / 1152921504606846976⟩], ![⟨(-10678423887 : ℚ) / 576460752303423488, (21356848075 : ℚ) / 1152921504606846976⟩, ⟨(-374343917 : ℚ) / 288230376151711744, (1497375673 : ℚ) / 1152921504606846976⟩, ⟨(-379815833 : ℚ) / 576460752303423488, (759631667 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state47, box47⟩

end ABCFlow.Leg4Tangent.Q3
