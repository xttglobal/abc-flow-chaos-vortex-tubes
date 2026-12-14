/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q0State121
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q0

def box121 : Fin 2 → JetChecker.Box := ![![⟨(-186339503415 : ℚ) / 288230376151711744, (745358019361 : ℚ) / 1152921504606846976⟩, ⟨(-7214267259 : ℚ) / 288230376151711744, (7214267297 : ℚ) / 288230376151711744⟩, ⟨(-1818877807 : ℚ) / 144115188075855872, (14551022457 : ℚ) / 1152921504606846976⟩], ![⟨(-5962403754579 : ℚ) / 576460752303423488, (11924807508287 : ℚ) / 1152921504606846976⟩, ⟨(-82458078829 : ℚ) / 288230376151711744, (329832315315 : ℚ) / 1152921504606846976⟩, ⟨(-96172493331 : ℚ) / 1152921504606846976, (24043123333 : ℚ) / 288230376151711744⟩]]

def state121 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q0.state121, box121⟩

end ABCFlow.Leg6Tangent.Q0
