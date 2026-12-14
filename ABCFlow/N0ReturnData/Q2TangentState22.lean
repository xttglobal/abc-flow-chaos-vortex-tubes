/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State22
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box22 : Fin 2 → JetChecker.Box := ![![⟨(-486985 : ℚ) / 576460752303423488, (243491 : ℚ) / 288230376151711744⟩, ⟨(-789415 : ℚ) / 1152921504606846976, (789407 : ℚ) / 1152921504606846976⟩, ⟨(-77703 : ℚ) / 576460752303423488, (77703 : ℚ) / 576460752303423488⟩], ![⟨(-111086663 : ℚ) / 576460752303423488, (222173327 : ℚ) / 1152921504606846976⟩, ⟨(-45066091 : ℚ) / 288230376151711744, (180264367 : ℚ) / 1152921504606846976⟩, ⟨(-16571209 : ℚ) / 576460752303423488, (33142419 : ℚ) / 1152921504606846976⟩]]

def state22 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state22, box22⟩

end ABCFlow.N0ReturnTangent.Q2
