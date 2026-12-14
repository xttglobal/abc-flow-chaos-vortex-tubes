/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q3State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q3

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-58059760245 : ℚ) / 1152921504606846976, (58059760431 : ℚ) / 1152921504606846976⟩, ⟨(-37277599721 : ℚ) / 1152921504606846976, (18638799867 : ℚ) / 576460752303423488⟩, ⟨(-48393303137 : ℚ) / 1152921504606846976, (48393303135 : ℚ) / 1152921504606846976⟩], ![⟨(-245338280169 : ℚ) / 576460752303423488, (122669139939 : ℚ) / 288230376151711744⟩, ⟨(-36354360027 : ℚ) / 144115188075855872, (36354360025 : ℚ) / 144115188075855872⟩, ⟨(-187939384433 : ℚ) / 576460752303423488, (93969692217 : ℚ) / 288230376151711744⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q3.state77, box77⟩

end ABCFlow.N0ReturnTangent.Q3
