/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg8Data.Q2State117
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg8Tangent.Q2

def box117 : Fin 2 → JetChecker.Box := ![![⟨(-709858118341 : ℚ) / 576460752303423488, (1419716236037 : ℚ) / 1152921504606846976⟩, ⟨(-1003913400213 : ℚ) / 1152921504606846976, (1003913400209 : ℚ) / 1152921504606846976⟩, ⟨(-213519378561 : ℚ) / 576460752303423488, (53379844639 : ℚ) / 144115188075855872⟩], ![⟨(-2184952243617 : ℚ) / 288230376151711744, (4369904487115 : ℚ) / 576460752303423488⟩, ⟨(-1497790050797 : ℚ) / 288230376151711744, (1497790050797 : ℚ) / 288230376151711744⟩, ⟨(-626056044847 : ℚ) / 288230376151711744, (2504224179377 : ℚ) / 1152921504606846976⟩]]

def state117 : QuadraticTangentState := ⟨ABCFlow.Leg8Trace.Q2.state117, box117⟩

end ABCFlow.Leg8Tangent.Q2
