/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q0State19
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q0

def box19 : Fin 2 → JetChecker.Box := ![![⟨(-634331 : ℚ) / 1152921504606846976, (634329 : ℚ) / 1152921504606846976⟩, ⟨(-253993 : ℚ) / 576460752303423488, (507983 : ℚ) / 1152921504606846976⟩, ⟨(-7567 : ℚ) / 72057594037927936, (121069 : ℚ) / 1152921504606846976⟩], ![⟨(-138398971 : ℚ) / 1152921504606846976, (138398979 : ℚ) / 1152921504606846976⟩, ⟨(-27721145 : ℚ) / 288230376151711744, (27721147 : ℚ) / 288230376151711744⟩, ⟨(-6422841 : ℚ) / 288230376151711744, (3211421 : ℚ) / 144115188075855872⟩]]

def state19 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q0.state19, box19⟩

end ABCFlow.Leg8Tangent.Q0
