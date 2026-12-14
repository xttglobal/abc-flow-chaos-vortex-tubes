/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State82
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box82 : Fin 2 → JetChecker.Box := ![![⟨(-159558843713 : ℚ) / 1152921504606846976, (79779421735 : ℚ) / 576460752303423488⟩, ⟨(-35402852925 : ℚ) / 576460752303423488, (70805705851 : ℚ) / 1152921504606846976⟩, ⟨(-5940099229 : ℚ) / 72057594037927936, (95041587659 : ℚ) / 1152921504606846976⟩], ![⟨(-641540612061 : ℚ) / 576460752303423488, (160385153125 : ℚ) / 144115188075855872⟩, ⟨(-8477255371 : ℚ) / 18014398509481984, (135636085935 : ℚ) / 288230376151711744⟩, ⟨(-726875645359 : ℚ) / 1152921504606846976, (726875645379 : ℚ) / 1152921504606846976⟩]]

def state82 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state82, box82⟩

end ABCFlow.Leg7Tangent.Q3
