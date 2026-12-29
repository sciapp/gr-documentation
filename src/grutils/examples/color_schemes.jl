# Figure of the available color schemes (color.rst)
import GR
import GR: GRUtils
Figure((600, 300))
geoms = [GRUtils.Geometry(:bar, x=[-2,-1], y=[-2,-1],
    color=GRUtils.switchbytes(UInt32(GR.inqcolor(i)))) for i in GRUtils.BASIC_COLORS[3:end]]
axes = GRUtils.Axes(:axes2d, geoms, xlim=(0,1), ylim=(0,1), xticks=(0,0), yticks=(0,0))
for (s, schemename) in enumerate(("LIGHT", "DARK", "SOLARIZED LIGHT", "SOLARIZED DARK"))
    sp = subplot(2, 2, s).attributes[:subplot]
    GRUtils.makeplot!(currentplot(), axes, geoms, subplot=sp, scheme=s)
    legend("red", "green", "blue", "cyan", "yellow", "magenta", location="center", maxrows=3)
    title("\n$schemename")
end
