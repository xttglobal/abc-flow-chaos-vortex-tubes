/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q2State40
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q2

def box40 : Fin 2 → JetChecker.Box := ![![⟨(-6932227 : ℚ) / 72057594037927936, (6932227 : ℚ) / 72057594037927936⟩, ⟨(-36051935 : ℚ) / 576460752303423488, (36051931 : ℚ) / 576460752303423488⟩, ⟨(-28174937 : ℚ) / 576460752303423488, (56349869 : ℚ) / 1152921504606846976⟩], ![⟨(-3188851315 : ℚ) / 1152921504606846976, (398606415 : ℚ) / 144115188075855872⟩, ⟨(-533956957 : ℚ) / 288230376151711744, (2135827823 : ℚ) / 1152921504606846976⟩, ⟨(-1743221797 : ℚ) / 1152921504606846976, (1743221795 : ℚ) / 1152921504606846976⟩]]

def state40 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q2.state40, box40⟩

end ABCFlow.Leg6Tangent.Q2
