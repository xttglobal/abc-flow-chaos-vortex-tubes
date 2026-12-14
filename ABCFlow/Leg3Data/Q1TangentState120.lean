/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State120
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box120 : Fin 2 → JetChecker.Box := ![![⟨(-1797138650641 : ℚ) / 1152921504606846976, (1797138651293 : ℚ) / 1152921504606846976⟩, ⟨(-51226801219 : ℚ) / 72057594037927936, (409814409767 : ℚ) / 576460752303423488⟩, ⟨(-287012912107 : ℚ) / 1152921504606846976, (35876614015 : ℚ) / 144115188075855872⟩], ![⟨(-1691230430641 : ℚ) / 144115188075855872, (1691230430733 : ℚ) / 144115188075855872⟩, ⟨(-6036385836695 : ℚ) / 1152921504606846976, (6036385836697 : ℚ) / 1152921504606846976⟩, ⟨(-2079300281365 : ℚ) / 1152921504606846976, (1039650140685 : ℚ) / 576460752303423488⟩]]

def state120 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state120, box120⟩

end ABCFlow.Leg3Tangent.Q1
