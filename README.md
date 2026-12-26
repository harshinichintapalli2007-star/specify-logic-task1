# Digital Controller — Logic Specification

## 1. Project and source inputs
This is a fictional, simulated practice exercise, not a real client engagement.
The working dataset and dictionary below were reconstructed from the CSV contents
pasted into the task conversation. The actual downloadable source attachments were
not available in the conversation, so these files are not claimed to be byte-for-byte
copies of external originals.

Files:
- `practice-data.csv` — 16 supplied practice records, reconstructed from pasted rows.
- `data-dictionary.csv` — field meanings and binary-value constraints.
- `truth-table.csv` — complete 16-row truth table.
- `digital_controller.v` — synthesizable registered Verilog implementation.
- `validation-results.csv` — three validation cases with expected/observed outcomes.
- `workflow-log.csv` — original-to-output processing record.

## 2. Logic decision
The 16 practice rows show output 1 only when reset=0, enable=1, input_a=1,
and input_b=1. The specified Boolean equation is:

    output_y = NOT(reset) AND enable AND input_a AND input_b

Reset is active-high and has priority over enable and data inputs. When reset is
asserted, output_y is forced low. When reset is deasserted, output_y is the AND
of enable, input_a, and input_b.

## 3. Clock and reset assumptions
- `clk` is the controller clock.
- State/output updates occur on the rising edge (`posedge`) of `clk`.
- Reset is active-high and synchronous: it is sampled on the rising clock edge.
- If reset=1 at a rising edge, output_y becomes 0.
- Otherwise output_y becomes enable AND input_a AND input_b.
- `output_y` is a registered output and changes only after a rising clock edge.
- Reset deassertion is assumed to meet setup/hold timing relative to the clock.
- No clock frequency, duty cycle, reset pulse width, or timing constraints were
  supplied; none are invented here.

Important: the provided CSV has no clock field and records only input/output
combinations. Therefore, it establishes the Boolean relationship, not the
sequential timing behavior. The synchronous registered implementation is an
explicit design assumption added for this exercise.

## 4. Input handling
- `case_id` is text and is preserved as text.
- `reset`, `enable`, `input_a`, `input_b`, and `expected_output` must be 0 or 1.
- Missing values are not silently replaced.
- Non-binary values are rejected before logic evaluation.
- Units: all logic fields are dimensionless binary values.

## 5. Validation evidence
`validation-results.csv` records:
1. Normal case T08: valid input combination produces 1.
2. Missing input: blank `input_b` is rejected; no output is calculated.
3. Constraint violation: `input_a=2` is rejected because the field is binary.

The observed values are rule-based results from applying the documented input
validation and Boolean equation to the supplied practice data. They are not
claims of a simulator run or hardware measurement. The evidence column states
the check performed.

## 6. Reproduction steps
1. Open `practice-data.csv` and `data-dictionary.csv`.
2. Review `truth-table.csv`; it lists every combination of the four binary inputs.
3. Inspect `digital_controller.v` in a Verilog simulator or synthesis tool.
4. Apply inputs on clock edges and compare output_y with the equation above.
5. Review `validation-results.csv` for the three documented input checks.

Suggested tools: any spreadsheet application for CSV review and any Verilog
simulator (for example, Icarus Verilog or a compatible educational simulator)
for RTL simulation. No external account or production system is required.

## 7. Limitations
- The actual source CSV files were not attached as downloadable files in this chat;
  the practice data was transcribed from the rows included in the task message.
- No original simulator waveform, testbench run, or hardware evidence was supplied.
- The synchronous reset and registered output are assumptions, not facts encoded
  in the CSV.
- No asynchronous reset behavior, metastability handling, timing closure, or
  physical hardware behavior is claimed.
