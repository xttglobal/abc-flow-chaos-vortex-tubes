/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q1State118
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q1

def box118 : Fin 2 → JetChecker.Box := ![![⟨(-1793809658849 : ℚ) / 1152921504606846976, (896904829459 : ℚ) / 576460752303423488⟩, ⟨(-563620648885 : ℚ) / 576460752303423488, (1127241297781 : ℚ) / 1152921504606846976⟩, ⟨(-218556714473 : ℚ) / 576460752303423488, (437113428957 : ℚ) / 1152921504606846976⟩], ![⟨(-1369744052437 : ℚ) / 144115188075855872, (5478976210013 : ℚ) / 576460752303423488⟩, ⟨(-419372643997 : ℚ) / 72057594037927936, (3354981151983 : ℚ) / 576460752303423488⟩, ⟨(-2558441879027 : ℚ) / 1152921504606846976, (2558441879049 : ℚ) / 1152921504606846976⟩]]

def state118 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q1.state118, box118⟩

end ABCFlow.Leg8Tangent.Q1
