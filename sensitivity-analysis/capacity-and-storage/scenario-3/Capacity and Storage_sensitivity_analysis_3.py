import numpy as np
import subprocess

# Sets
X = [1, 2, 3, 4]  # Healthcare centers
Y = [1, 2, 3]     # Candidate storage sites

# Static parameters
d_mean = {1: 1769, 2: 1058, 3: 1653, 4: 1496}
v_demand = {1: 22406, 2: 40607.7, 3: 39601.6, 4: 46403.9}  

# GAMS input/output paths
gams_model_file = r"F:\salamat_project\Capacity and Storage\sensitivity_analysis_3\Capacity and Storage_sensitivity_analysis_3.gms"
demand_inc_file = "demand.inc"
lt_inc_file = "lt.inc"
vx_inc_file = "vx.inc"
output_file = "results.txt"

# Simulation settings
num_simulations = 10

# Function to write include files in correct format
def write_includes(demand, lead_time, v_demand):
    with open(demand_inc_file, "w") as f:
        f.write("Parameter d_x(x) /\n")
        f.write(",\n".join([f"    {x} {demand[x]:.5f}" for x in X]))
        f.write("\n/;\n")

    with open(lt_inc_file, "w") as f:
        f.write("Parameter LT_y(y) /\n")
        f.write(",\n".join([f"    {y} {lead_time[y]:.5f}" for y in Y]))
        f.write("\n/;\n")

    with open(vx_inc_file, "w") as f:
        f.write("Parameter V_x(x) /\n")
        f.write(",\n".join([f"    {x} {v_demand[x]}" for x in X]))
        f.write("\n/;\n")

# Store results
results = []
best_result = {
    "z": float("inf"),
    "A": [],
    "F_xy": [],
    "F_my": []
}

# Run simulations
for sim in range(num_simulations):
    print(f"Running simulation {sim + 1}...")

    # Generate random samples
    demand_sample = {x: max(0, np.random.normal(d_mean[x], np.sqrt(v_demand[x]))) for x in X}
    lt_sample = {y: np.random.uniform(1, 3) for y in Y}

    # Write data to GAMS include files
    write_includes(demand_sample, lt_sample, v_demand)

    # Run GAMS
    subprocess.run([r"C:\GAMS\win64\24.1\gams.exe", gams_model_file], check=True)

    # Read GAMS output
    z_value = None
    A_vals = []
    F_xy_vals = []
    F_my_vals = []

    with open(output_file, "r") as f:
        lines = f.readlines()
        if not lines:
            raise RuntimeError("GAMS output is empty.")

        # First line is Z
        z_value = float(lines[0].strip())

        # Parse remaining lines for decision variables
        for line in lines[1:]:
            line = line.strip()
            if line.startswith("A("):
                parts = line[2:-5].split(",")
                A_vals.append((int(parts[0]), int(parts[1])))
            elif line.startswith("F_xy("):
                parts = line[5:-5].split(",")
                F_xy_vals.append((int(parts[0]), int(parts[1])))
            elif line.startswith("F_my("):
                parts = line[5:-5].split(",")
                F_my_vals.append((int(parts[0]), int(parts[1])))

    # Store results
    results.append(z_value)

    # Check for new best result
    if z_value < best_result["z"]:
        best_result["z"] = z_value
        best_result["A"] = A_vals
        best_result["F_xy"] = F_xy_vals
        best_result["F_my"] = F_my_vals

# Final output
print("\nSimulation complete.")
print("Objective values from all runs:")
print(results)

print("\nBest simulation result:")
print(f"Minimum Z: {best_result['z']}")
print("A values:", best_result["A"])
print("F_xy values:", best_result["F_xy"])
print("F_my values:", best_result["F_my"])
