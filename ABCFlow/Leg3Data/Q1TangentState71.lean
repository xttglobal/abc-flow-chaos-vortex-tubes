/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg3Data.Q1State71
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg3Tangent.Q1

def box71 : Fin 2 → JetChecker.Box := ![![⟨(-3618668111 : ℚ) / 288230376151711744, (3618668289 : ℚ) / 288230376151711744⟩, ⟨(-1434811213 : ℚ) / 72057594037927936, (22956979407 : ℚ) / 1152921504606846976⟩, ⟨(-9071314033 : ℚ) / 576460752303423488, (18142628065 : ℚ) / 1152921504606846976⟩], ![⟨(-188578667009 : ℚ) / 1152921504606846976, (188578667739 : ℚ) / 1152921504606846976⟩, ⟨(-207540466663 : ℚ) / 1152921504606846976, (103770233333 : ℚ) / 576460752303423488⟩, ⟨(-162904254841 : ℚ) / 1152921504606846976, (20363031855 : ℚ) / 144115188075855872⟩]]

def state71 : QuadraticTangentState := ⟨ABCFlow.Leg3Trace.Q1.state71, box71⟩

end ABCFlow.Leg3Tangent.Q1
