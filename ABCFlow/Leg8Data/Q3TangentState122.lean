/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q3State122
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q3

def box122 : Fin 2 → JetChecker.Box := ![![⟨(-451030548921 : ℚ) / 144115188075855872, (902061097937 : ℚ) / 288230376151711744⟩, ⟨(-281901389309 : ℚ) / 288230376151711744, (1127605557195 : ℚ) / 1152921504606846976⟩, ⟨(-191060003561 : ℚ) / 576460752303423488, (382120007097 : ℚ) / 1152921504606846976⟩], ![⟨(-21927782822405 : ℚ) / 1152921504606846976, (21927782822763 : ℚ) / 1152921504606846976⟩, ⟨(-3361310687289 : ℚ) / 576460752303423488, (6722621374617 : ℚ) / 1152921504606846976⟩, ⟨(-280355315289 : ℚ) / 144115188075855872, (1121421261165 : ℚ) / 576460752303423488⟩]]

def state122 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q3.state122, box122⟩

end ABCFlow.Leg8Tangent.Q3
