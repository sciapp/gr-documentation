# Example data
x = 1:20
y = randn(20)
z = exp.(y) .+ randn(20)
leftplot = subplot(1,2,1)
plot(x, y)     # Line plot on the left hand side
rightplot = subplot(1,2,2)
scatter(y, z)  # Scatter plot to the right hand side

fig = gcf()
title!(fig, "Nice plot")        # Same as `title("Nice plot")`
title!(leftplot, "First plot")  # Set the title of the first plot
fig   # The function `title!` does not update the visualization
