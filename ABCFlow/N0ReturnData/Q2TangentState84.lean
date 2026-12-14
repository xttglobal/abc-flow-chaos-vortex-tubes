/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q2State84
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q2

def box84 : Fin 2 → JetChecker.Box := ![![⟨(-92533032625 : ℚ) / 576460752303423488, (185066063959 : ℚ) / 1152921504606846976⟩, ⟨(-69692742831 : ℚ) / 1152921504606846976, (69692742827 : ℚ) / 1152921504606846976⟩, ⟨(-63160470413 : ℚ) / 1152921504606846976, (63160470411 : ℚ) / 1152921504606846976⟩], ![⟨(-1505933830197 : ℚ) / 1152921504606846976, (1505933830677 : ℚ) / 1152921504606846976⟩, ⟨(-135103578261 : ℚ) / 288230376151711744, (540414313039 : ℚ) / 1152921504606846976⟩, ⟨(-244615168143 : ℚ) / 576460752303423488, (489230336293 : ℚ) / 1152921504606846976⟩]]

def state84 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q2.state84, box84⟩

end ABCFlow.N0ReturnTangent.Q2
