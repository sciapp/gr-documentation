using GR: GRUtils
# Format string for a red line (straight)
plot(LinRange(0, 1, 10), "-r")
hold(true)
# Add a purple line (curved)
plot(exp.(LinRange(-1, 0, 10)),
    linecolor=GRUtils.color(0.5, 0, 0.75))
