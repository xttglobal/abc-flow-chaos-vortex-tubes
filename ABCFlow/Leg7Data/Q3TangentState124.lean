/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.Leg7Data.Q3State124
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.Leg7Tangent.Q3

def box124 : Fin 2 → JetChecker.Box := ![![⟨(-5144973933861 : ℚ) / 1152921504606846976, (2572486966695 : ℚ) / 576460752303423488⟩, ⟨(-659141710367 : ℚ) / 576460752303423488, (329570855187 : ℚ) / 288230376151711744⟩, ⟨(-478728242593 : ℚ) / 1152921504606846976, (239364121299 : ℚ) / 576460752303423488⟩], ![⟨(-16483243642757 : ℚ) / 576460752303423488, (32966487286787 : ℚ) / 1152921504606846976⟩, ⟨(-8290982898009 : ℚ) / 1152921504606846976, (8290982898077 : ℚ) / 1152921504606846976⟩, ⟨(-1482861382937 : ℚ) / 576460752303423488, (1482861382959 : ℚ) / 576460752303423488⟩]]

def state124 : QuadraticTangentState := ⟨ABCFlow.Leg7Trace.Q3.state124, box124⟩

end ABCFlow.Leg7Tangent.Q3
