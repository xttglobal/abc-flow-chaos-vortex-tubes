/-
Copyright (c) 2026 XTT. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ABCFlow.N0ReturnData.Q1State62
import ABCFlow.QuadraticTangentTraceProjection

set_option autoImplicit false

namespace ABCFlow.N0ReturnTangent.Q1

def box62 : Fin 2 → JetChecker.Box := ![![⟨(-4028870005 : ℚ) / 576460752303423488, (8057741039 : ℚ) / 1152921504606846976⟩, ⟨(-4862956511 : ℚ) / 1152921504606846976, (2431478259 : ℚ) / 576460752303423488⟩, ⟨(-708472723 : ℚ) / 144115188075855872, (5667781783 : ℚ) / 1152921504606846976⟩], ![⟨(-96793581267 : ℚ) / 576460752303423488, (12099197743 : ℚ) / 72057594037927936⟩, ⟨(-42353566679 : ℚ) / 1152921504606846976, (21176783341 : ℚ) / 576460752303423488⟩, ⟨(-48682515931 : ℚ) / 1152921504606846976, (12170628983 : ℚ) / 288230376151711744⟩]]

def state62 : QuadraticTangentState := ⟨ABCFlow.N0ReturnTrace.Q1.state62, box62⟩

end ABCFlow.N0ReturnTangent.Q1
