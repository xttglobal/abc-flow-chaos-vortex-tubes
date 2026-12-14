/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q0State77
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q0

def box77 : Fin 2 → JetChecker.Box := ![![⟨(-67493915617 : ℚ) / 1152921504606846976, (33746957315 : ℚ) / 576460752303423488⟩, ⟨(-52996237315 : ℚ) / 1152921504606846976, (26498118647 : ℚ) / 576460752303423488⟩, ⟨(-58786710359 : ℚ) / 1152921504606846976, (58786710355 : ℚ) / 1152921504606846976⟩], ![⟨(-565827124085 : ℚ) / 1152921504606846976, (565827124131 : ℚ) / 1152921504606846976⟩, ⟨(-406006174885 : ℚ) / 1152921504606846976, (101501543723 : ℚ) / 288230376151711744⟩, ⟨(-28005006247 : ℚ) / 72057594037927936, (448080099961 : ℚ) / 1152921504606846976⟩]]

def state77 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q0.state77, box77⟩

end ABCFlow.Leg7Tangent.Q0
