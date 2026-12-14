/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State47
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box47 : Fin 2 → JetChecker.Box := ![![⟨(-222098547 : ℚ) / 1152921504606846976, (222098529 : ℚ) / 1152921504606846976⟩, ⟨(-46042023 : ℚ) / 1152921504606846976, (23021011 : ℚ) / 576460752303423488⟩, ⟨(-18787353 : ℚ) / 576460752303423488, (37574709 : ℚ) / 1152921504606846976⟩], ![⟨(-1347858509 : ℚ) / 72057594037927936, (10782868117 : ℚ) / 576460752303423488⟩, ⟨(-792356171 : ℚ) / 576460752303423488, (1584712349 : ℚ) / 1152921504606846976⟩, ⟨(-205265687 : ℚ) / 288230376151711744, (821062747 : ℚ) / 1152921504606846976⟩]]

def state47 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state47, box47⟩

end ABCFlow.N0ReturnTangent.Q0
