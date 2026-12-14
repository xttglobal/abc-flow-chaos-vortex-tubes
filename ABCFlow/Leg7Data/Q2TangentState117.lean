/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-1340985137083 : ℚ) / 1152921504606846976, (670492569209 : ℚ) / 576460752303423488⟩, ⟨(-1024168847583 : ℚ) / 1152921504606846976, (1024168847579 : ℚ) / 1152921504606846976⟩, ⟨(-72731555345 : ℚ) / 144115188075855872, (145463110689 : ℚ) / 288230376151711744⟩], ![⟨(-8791728760553 : ℚ) / 1152921504606846976, (1098966095241 : ℚ) / 144115188075855872⟩, ⟨(-6460754700771 : ℚ) / 1152921504606846976, (1615188675201 : ℚ) / 288230376151711744⟩, ⟨(-1801523601175 : ℚ) / 576460752303423488, (900761800601 : ℚ) / 288230376151711744⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q2.state117, box117⟩

end ABCFlow.Leg7Tangent.Q2
