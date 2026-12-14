/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q1State166
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q1

def box166 : Fin 2 → JetChecker.Box := ![![⟨(-300891907123 : ℚ) / 144115188075855872, (2407135261969 : ℚ) / 1152921504606846976⟩, ⟨(-506370992637 : ℚ) / 576460752303423488, (63296374085 : ℚ) / 72057594037927936⟩, ⟨(-441627441627 : ℚ) / 1152921504606846976, (441627441633 : ℚ) / 1152921504606846976⟩], ![⟨(-23515477152571 : ℚ) / 1152921504606846976, (23515477147407 : ℚ) / 1152921504606846976⟩, ⟨(-1360547030273 : ℚ) / 288230376151711744, (5442188121043 : ℚ) / 1152921504606846976⟩, ⟨(-136646334531 : ℚ) / 72057594037927936, (2186341352491 : ℚ) / 1152921504606846976⟩]]

def state166 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q1.state166, box166⟩

end ABCFlow.Leg6Tangent.Q1
