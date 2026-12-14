/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg4Data.Q3State68
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg4Tangent.Q3

def box68 : Fin 2 → JetChecker.Box := ![![⟨(-6611860441 : ℚ) / 576460752303423488, (13223718327 : ℚ) / 1152921504606846976⟩, ⟨(-3759235437 : ℚ) / 288230376151711744, (7518470869 : ℚ) / 576460752303423488⟩, ⟨(-13739506413 : ℚ) / 1152921504606846976, (3434876603 : ℚ) / 288230376151711744⟩], ![⟨(-225284163371 : ℚ) / 1152921504606846976, (28160520631 : ℚ) / 144115188075855872⟩, ⟨(-63199697007 : ℚ) / 576460752303423488, (126399394015 : ℚ) / 1152921504606846976⟩, ⟨(-3590305067 : ℚ) / 36028797018963968, (114889762143 : ℚ) / 1152921504606846976⟩]]

def state68 : QuadraticTangentState := ⟨ABCFlow.Leg4Trace.Q3.state68, box68⟩

end ABCFlow.Leg4Tangent.Q3
