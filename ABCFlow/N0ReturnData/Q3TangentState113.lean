/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State113
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box113 : Fin 2 → JetChecker.Box := ![![⟨(-460863020313 : ℚ) / 1152921504606846976, (460863020571 : ℚ) / 1152921504606846976⟩, ⟨(-578597275139 : ℚ) / 1152921504606846976, (289298637573 : ℚ) / 576460752303423488⟩, ⟨(-105148867061 : ℚ) / 288230376151711744, (105148867059 : ℚ) / 288230376151711744⟩], ![⟨(-1615357030093 : ℚ) / 576460752303423488, (3230714059373 : ℚ) / 1152921504606846976⟩, ⟨(-233911264779 : ℚ) / 72057594037927936, (1871290118229 : ℚ) / 576460752303423488⟩, ⟨(-331258923439 : ℚ) / 144115188075855872, (2650071387509 : ℚ) / 1152921504606846976⟩]]

def state113 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state113, box113⟩

end ABCFlow.N0ReturnTangent.Q3
