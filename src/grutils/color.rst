.. _grutils-color:

Color management
================

GRUtils uses various color sets for different purposes: color schemes for the general design of the plots, continuous colormaps to represent numeric data in a color scale, and a set of predefined colors with maximum contrast that are used to distinguish different data series in the same plot. Moreover, there is a space available for arbitrary user-defined colors based on RGB codes.

Color scheme
------------

Color schemes are based on a monochromatic scale between a "foreground" and a "background" color (e.g. black and white), and a set of basic or "accent" colors that approximate the six standard secondary colors: red, green, blue, cyan, yellow and magenta.

By default there are light and dark flavours of both standard and solarized schemes, whose background, foreground and the other basic colors can be seen below.

.. image:: /_static/img/grutils/color_schemes.png
   :alt: Basic colors of the available color schemes

Colormaps
---------

Colormaps are based on a scale of 256 contiguous colors that can be used to represent numeric ranges. GRUtils uses the "Viridis" colormap by default (see below), with the option of changing to any of the :doc:`48 built-in colormaps of GR </colormaps>`.

.. image:: /_static/img/grutils/viridis.png
   :alt: The Viridis colormap

High-contrast color set
-----------------------

When various geometries of the same kind are included in the same plot (e.g. line plots with multiple data series), they are drawn using the predefined sequence of colors that is shown below – unless a specific color is explicitly set by the user. That sequence has 20 different colors that approach `Kelly’s list of colors with maximum contrast <http://www.iscc-archive.org/pdf/PC54_1724_001.pdf>`__ (leaving aside white and black), and the order of the first colors is reminiscent of the sequence used by GNU Octave or Matlab.

.. image:: /_static/img/grutils/series_colors.png
   :alt: The sequence of 20 colors with high contrast

User-defined colors
-------------------

Custom colors can be defined as hexadecimal codes joining the values of 8-bit RGB channels. E.g. the number #FF6600 defines a bright orange color (R = #FF, G = #66, B = #00). Those codes can be defined directly as integer numbers, or from the RGB values normalized between 0 and 1, with the function ``color`` (not exported, thus the module name ``GRUtils`` is needed to call it). For instance, the code #FF6600 can be defined in any of the following ways:

.. code-block:: julia

   using GR: GRUtils
   0xff6600                   # UInt32 number, equivalent to 16_737_792
   GRUtils.color(1, 0.4, 0)   # R = 1, G = 0.4, B= 0

.. warning::

   The RGB channels in those hexadecimal color codes are assumed to be "word-ordered" in a little-endian system, i.e. the red-green-blue bytes are ordered from the most to the least significant. Take care of the byte order if you use integer color codes calculated from other sources.

The color system of GR, used by GRUtils, has room for nearly 1,000 colors defined ad hoc by the user in each session – let aside the color sets that have already been commented. There are more than 16 million of possible RGB combinations, although in practice you will never need more than a small fraction of the space for user-defined colors.

Transparency
------------

By default, colors are assumed to be "opaque", but an *alpha* level of transparency can be added to user-defined colors: this is a value that can vary between ``0`` (fully transparent) and ``1`` (fully opaque).

.. image:: /_static/img/grutils/transparency.png
   :alt: Bars with levels of transparency between 1 and 0

Using colors with GRUtils
-------------------------

General scheme and color map
^^^^^^^^^^^^^^^^^^^^^^^^^^^^

The general color scheme and the colormap are set globally, but they can be changed at any time during the session with the functions :ref:`colorscheme <grutils-colorscheme>` and :ref:`colormap <grutils-colormap>`, or chosen specifically for particular plots with :ref:`colorscheme! <grutils-colorscheme-in-place>` and :ref:`colormap! <grutils-colormap-in-place>`. See the documentation of those functions for more details.

Color of geometries
^^^^^^^^^^^^^^^^^^^

The high-contrast color set is managed automatically during the creation of plots, if no other colors are selected by the user. There are two ways to specify particular colors, depending on the kind of geometry:

* Geometries based on lines and markers (e.g. in 2D or 3D line plots, among others), can receive a format string, as in `matplotlib <https://matplotlib.org/3.1.1/api/_as_gen/matplotlib.pyplot.plot.html>`__. Such strings may contain characters that correspond to the basic colors of the scheme:

  * ``'r'`` for **r**\ ed,
  * ``'g'`` for **g**\ reen,
  * ``'b'`` for **b**\ lue,
  * ``'c'`` for **c**\ yan,
  * ``'y'`` for **y**\ ellow,
  * ``'m'`` for **m**\ agenta,
  * ``'w'`` for the background color (**w**\ hite in the default scheme).
  * ``'k'`` for the foreground color (blac\ **k** in the default scheme),

* Moreover, user-defined colors can be specified for the following attributes of some geometries:

  * ``linecolor`` for lines,
  * ``markercolor`` for markers,
  * ``color`` for filled areas in bars, isosurfaces, etc.

This can be done during the creation of the plots, as in the following examples:

.. literalinclude:: examples/line_colors.jl
   :language: julia

.. image:: /_static/img/grutils/line_colors.png
   :alt: A red line and a purple line

The alpha channel of transparency can be also defined for all geometries using the keyword argument ``alpha``, with any value between 0 and 1.

Background colors
^^^^^^^^^^^^^^^^^

The background color of the areas that enclose the plot axes and legends is defined by the color scheme. By default, the outer area of the plots is either transparent or has the same background color, depending on the selected scheme (cf. :ref:`colorscheme <grutils-colorscheme>`).

The function :ref:`background <grutils-background>` can be used to change the outer background of the figure, filling it with a user-defined color and a custom transparency level. This can be also done during the creation of the plot, using the keyword arguments ``backgroundcolor`` and ``backgroundalpha``. This only affects the area outside the axes and legends.
