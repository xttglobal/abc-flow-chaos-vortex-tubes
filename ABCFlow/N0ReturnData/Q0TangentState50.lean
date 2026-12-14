/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q0State50
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q0

def box50 : Fin 2 → JetChecker.Box := ![![⟨(-6874543 : ℚ) / 18014398509481984, (219985361 : ℚ) / 576460752303423488⟩, ⟨(-25341379 : ℚ) / 288230376151711744, (101365515 : ℚ) / 1152921504606846976⟩, ⟨(-44027835 : ℚ) / 576460752303423488, (11006959 : ℚ) / 144115188075855872⟩], ![⟨(-35838289553 : ℚ) / 1152921504606846976, (35838289697 : ℚ) / 1152921504606846976⟩, ⟨(-2173686579 : ℚ) / 1152921504606846976, (2173686585 : ℚ) / 1152921504606846976⟩, ⟨(-85356109 : ℚ) / 72057594037927936, (85356109 : ℚ) / 72057594037927936⟩]]

def state50 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q0.state50, box50⟩

end ABCFlow.N0ReturnTangent.Q0
