/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State115
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box115 : Fin 2 → JetChecker.Box := ![![⟨(-46160514951 : ℚ) / 72057594037927936, (92321029785 : ℚ) / 144115188075855872⟩, ⟨(-348538297783 : ℚ) / 576460752303423488, (697076595569 : ℚ) / 1152921504606846976⟩, ⟨(-390283828755 : ℚ) / 1152921504606846976, (390283828751 : ℚ) / 1152921504606846976⟩], ![⟨(-1244855947029 : ℚ) / 288230376151711744, (622427973559 : ℚ) / 144115188075855872⟩, ⟨(-4471683702249 : ℚ) / 1152921504606846976, (2235841851121 : ℚ) / 576460752303423488⟩, ⟨(-306718828893 : ℚ) / 144115188075855872, (2453750631139 : ℚ) / 1152921504606846976⟩]]

def state115 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state115, box115⟩

end ABCFlow.N0ReturnTangent.Q2
