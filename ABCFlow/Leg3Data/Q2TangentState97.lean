/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q2State97
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q2

def box97 : Fin 2 → JetChecker.Box := ![![⟨(-596076237419 : ℚ) / 1152921504606846976, (298038116655 : ℚ) / 576460752303423488⟩, ⟨(-71473490337 : ℚ) / 1152921504606846976, (71473490329 : ℚ) / 1152921504606846976⟩, ⟨(-52059549039 : ℚ) / 1152921504606846976, (3253721815 : ℚ) / 72057594037927936⟩], ![⟨(-2769984307541 : ℚ) / 576460752303423488, (2769984307763 : ℚ) / 576460752303423488⟩, ⟨(-609209519667 : ℚ) / 1152921504606846976, (609209519661 : ℚ) / 1152921504606846976⟩, ⟨(-433599038255 : ℚ) / 1152921504606846976, (27099939891 : ℚ) / 72057594037927936⟩]]

def state97 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q2.state97, box97⟩

end ABCFlow.Leg3Tangent.Q2
