/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State169
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box169 : Fin 2 → JetChecker.Box := ![![⟨(-1845824864893 : ℚ) / 1152921504606846976, (1845824863393 : ℚ) / 1152921504606846976⟩, ⟨(-146193499047 : ℚ) / 144115188075855872, (292386998097 : ℚ) / 288230376151711744⟩, ⟨(-381075805211 : ℚ) / 576460752303423488, (762151610431 : ℚ) / 1152921504606846976⟩], ![⟨(-17308592905905 : ℚ) / 1152921504606846976, (17308592905567 : ℚ) / 1152921504606846976⟩, ⟨(-6231223287657 : ℚ) / 1152921504606846976, (6231223287639 : ℚ) / 1152921504606846976⟩, ⟨(-235356913227 : ℚ) / 72057594037927936, (1882855305815 : ℚ) / 576460752303423488⟩]]

def state169 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state169, box169⟩

end ABCFlow.Leg6Tangent.Q3
