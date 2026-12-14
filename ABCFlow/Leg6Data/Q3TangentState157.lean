/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg6Data.Q3State157
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg6Tangent.Q3

def box157 : Fin 2 → JetChecker.Box := ![![⟨(-1074737386401 : ℚ) / 288230376151711744, (1074737385361 : ℚ) / 288230376151711744⟩, ⟨(-344038895003 : ℚ) / 1152921504606846976, (344038895007 : ℚ) / 1152921504606846976⟩, ⟨(-115921537833 : ℚ) / 576460752303423488, (28980384459 : ℚ) / 144115188075855872⟩], ![⟨(-21983747498839 : ℚ) / 576460752303423488, (43967494996747 : ℚ) / 1152921504606846976⟩, ⟨(-1040765297391 : ℚ) / 576460752303423488, (130095662173 : ℚ) / 72057594037927936⟩, ⟨(-657223365537 : ℚ) / 576460752303423488, (20538230173 : ℚ) / 18014398509481984⟩]]

def state157 : QuadraticTangentState := ⟨ABCFlow.Leg6Trace.Q3.state157, box157⟩

end ABCFlow.Leg6Tangent.Q3
