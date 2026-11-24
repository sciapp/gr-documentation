Container-structure
===================

One of the simplest methods of creating a figure in GRM is to use the container structure. Another option is GRPlot,
which also uses the container structure internally. But how does it work? Multiple key-value pairs are used to define
the key aspects of the figure. First, the container needs to be created using ``grm_args_new``, and then it is filled
using ``grm_args_push``. Depending on the figure to be created, multiple containers need to be created and filled.
Finally, ``grm_plot`` must be called with the highest-level container to create the figure. After that,
``grm_args_delete`` can be used to delete any unnecessary containers, and ``grm_finalize`` can be used to clear all
internally set values.

The following code sample illustrates this more clearly. It creates a figure containing a single plot with two line
series.

.. code-block:: c++

  double plots[2][2][1000];
  int n = sizeof(plots[0][0]) / sizeof(plots[0][0][0]);
  const char *labels[] = {"sin", "cos"};
  grm_args_t *args, *series[2];
  int i;

  for (i = 0; i < n; ++i)
    {
      plots[0][0][i] = i * 2 * M_PI / n;
      plots[0][1][i] = sin(i * 2 * M_PI / n);
    }
  for (i = 0; i < n; ++i)
    {
      plots[1][0][i] = i * 2 * M_PI / n;
      plots[1][1][i] = cos(i * 2 * M_PI / n);
    }

  for (i = 0; i < 2; ++i)
    {
      series[i] = grm_args_new();
      grm_args_push(series[i], "x", "nD", n, plots[i][0]);
      grm_args_push(series[i], "y", "nD", n, plots[i][1]);
      grm_args_push(series[i], "label", "s", labels[i]);
    }

  args = grm_args_new();
  grm_args_push(args, "series", "nA", 2, series);
  grm_args_push(args, "kind", "s", "line");

  grm_plot(args)

  grm_args_delete(args);
  grm_finalize();


|container_example|

Attributes
----------

The following table lists all the possible attributes, together with a brief description of their function. The type
determines the required values for each attribute. Capital values are used for arrays. The letter `i` means integer, `d`
means double, `s` means string, and `a` means an argument container of its own.

+------------------------------+-------+-------------------------------------------------------------------------------+
| Attribute                    | Type  | Description                                                                   |
+==============================+=======+===============================================================================+
| ``abs_height``               | d     | Defines the absolute height of the elements inside a grid layout              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``abs_width``                | d     | Defines the absolute width of the elements inside a grid layout               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``algorithm``                | i/s   | The algorithm used for the calculation                                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``adjust_x_lim``             | i     | Determines whether the x-limits should be automatically adjusted              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``adjust_y_lim``             | i     | Determines whether the y-limits should be automatically adjusted              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``adjust_z_lim``             | i     | Determines whether the z-limits should be automatically adjusted              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``alpha``                    | d     | Sets the transparency-value. Valid values are between 0.0 and 1.0             |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``annotations``              | a     | Defines an argument container which includes all necessary information to     |
|                              |       | create one one more annotations. It can contain x, y, text, world_coordinates |
|                              |       | and char_height.                                                              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``aspect_ratio``             | d     | Defines the aspect ratio of the layout element which will define its width and|
|                              |       | height                                                                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``append_plots``             | i     | If set appends the plot to the previous one                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``axes_mod``                 | a     | Defines a argument container with modifications of the axis                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``background_color``         | i     | The color of the plot's background. Defined with a color index or a rgb value |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``bar_color``                | D/i   | Defines the color of a bar in index or rgb format                             |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``border_color_ind``         | i     | Defines the color in index format of fe. the markers border                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``border_width``             | d     | Sets the width of fe. the markers border                                      |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``c``                        | D/I   | References the color-values                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``c_dims``                   | I     | The dimension of the color value arrays                                       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``c_range``                  | D     | The upper and lower color-value                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``cell``                     | D     | References the unit cell data                                                 |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``col``                      | i/I   | Defines the cols in case of a grid label                                      |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``col_span``                 | i/I   | Define the number of columns the grid element contains                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``color_rgb_values``         | D     | References the color-values in rgb format and stores them in a data context   |
|                              |       | for later use                                                                 |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``colormap``                 | i     | Sets the current colormap. The default is `viridis`                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``connection_threshold``     | d     | If given used to calculate connections between molecule spheres               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``d_max``                    | d     | Used as maximum data value when applying the colormap. If it is negative, the |
|                              |       | variable will be set to the actual occurring maximum and that value will be   |
|                              |       | used instead                                                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``d_min``                    | d     | Used as minimum data value when applying the colormap. If it is negative, the |
|                              |       | variable will be set to the actual occurring maximum and that value will be   |
|                              |       | used instead                                                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``edge_color``               | D/i   | Defines the color in index or rgb format of fe. the barplot edges             |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``edge_width``               | d     | The width of all edges                                                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``error``                    | a     | Defines an argument container which includes all necessary information about  |
|                              |       | the error at each data point                                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``error_bar_style``          | i     | The style of the displayed error bar. The value 0 uses a line with caps while |
|                              |       | the value 1 uses a fill area to display each error                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``fill_int_style``           | i     | Sets the index of the current fill interior style                             |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``fill_style``               | i     | If the fill_int_style is set to hatch or pattern the fill style defines which |
|                              |       | pattern or hatch should be used                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``fit_parents_height``       | i     | Toggle if the parent grid should match the element`s height                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``fit_parents_width``        | i     | Toggle if the parent grid should match the element`s width                    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``font``                     | i     | The used text font                                                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``font_precision``           | i     | The precision of the text font                                                |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``foreground_color``         | D     | Sets the color of an isosurface                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``hold_plots``               | i     | Hold the existing plot so it doesnt get cleared                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``int_limits_high``          | D     | References the upper integral-limits                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``int_limits_low``           | D     | References the lower integral-limits                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``isovalue``                 | d     | The used isovalue. Its important for the isosurface series                    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``keep_aspect_ratio``        | i     | Determines whether the aspect ratio should be kept                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``kind``                     | s/S   | This parameter determines which plot type is displayed. The possible options  |
|                              |       | are:                                                                          |
|                              |       | `barplot`, `contour`, `contourf`, `heatmap`, `hexbin`, `histogram`, `imshow`, |
|                              |       | `isosurface`, `line`, `marginal_heatmap`, `molecule`, `polar_heatmap`,        |
|                              |       | `polar_histogram`, `polar_line`, `polar_scatter`, `pie`, `line3`, `scatter`,  |
|                              |       | `scatter3`, `shade`, `surface`, `stairs`, `stem`, `tricontour`, `trisurface`, |
|                              |       | `quiver`, `volume`, `wireframe`                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``label``                    | s     | The series label which will be displayed in the legend                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``labels``                   | S     | The labels for all pie segments which will be displayed in the legend         |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``levels``                   | i     | Number of contour levels                                                      |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``line_color_ind``           | i     | Color for the lines in index format                                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``line_spec``                | s     | Sets the string specifier for line styles                                     |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``line_type``                | i     | The type of the line                                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``line_width``               | d     | The width of the line                                                         |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``location``                 | i     | The elements location                                                         |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``marginal_heatmap_kind``    | s     | The marginal heatmap kind (all, line)                                         |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``marker_color_ind``         | i     | Sets the color of the marker in index format                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``marker_size``              | d     | Sets the size of the displayed markers                                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``marker_type``              | i/D   | Sets the marker type                                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``molecule_symbols``         | S     | References the molecule symbol of each sphere/spin                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``num_bins``                 | i     | Number of bins                                                                |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``only_square_aspect_ratio`` | i     | Determines whether the aspect ratio must be square and should be retained     |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``orientation``              | s     | The orientation of all elements. Only works for some 2D kinds                 |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``r``                        | D/I   | References the radius-values stored in the context                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``r_lim``                    | D     | The upper and lower radius-limit                                              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``r_range``                  | D     | The upper and lower radius-value                                              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``radius_kind``              | i     | The used radius for spheres inside molecule series                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``raw``                      | s     | References a xml.base64 file which will be displayed                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``ref_x_axis_location``      | s     | The by the series referenced x axis                                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``ref_y_axis_location``      | s     | The by the series referenced y axis                                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``rel_height``               | d     | Defines the relative height of the elements inside a grid layout              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``rel_width``                | d     | Defines the relative width of the elements inside a grid layout               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``resample_method``          | s/i   | The used resample method                                                      |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``rotation``                 | d     | Defines the rotation of the 3d scene                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``row``                      | i/I   | Defines the rows in case of a grid label                                      |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``row_span``                 | i/I   | Define the number of rows the grid element contains                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``size``                     | D/I/A | Defines the size of the resulting picture. On each size the type and unit must|
|                              |       | be set                                                                        |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``spin_style``               | i     | Defines if spins or spheres get used to show the single elements              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``spin_x``                   | D     | References the spin x-data and stores them in a data context for later use    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``spin_y``                   | D     | References the spin y-data and stores them in a data context for later use    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``spin_z``                   | D     | References the spin z-data and stores them in a data context for later use    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``step_where``               | s     | Sets where the next stair step should start                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``style``                    | s     | The barplot style (default, lined, stacked)                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``subplot``                  | D     | This parameter is needed for multi plots. Each plot has its own viewport set  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``theta``                    | D/I   | References the theta-values and stores them in a data context for later use   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``theta_lim``                | D     | The upper and lower theta limit                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``theta_range``              | D     | The upper and lower theta value                                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``tilt``                     | d     | Defines the tilt of the 3d scene                                              |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``timestamp``                | i     | Interpret the x-axis as the time axis if it is set                            |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``title``                    | s     | The plot title                                                                |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``transformation``           | i     | The used transformation                                                       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``transparency``             | d     | Sets the transparency-value. Valid values are between 0.0 and 1.0             |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``u``                        | D     | References the u-values and stores them in a data context for later use       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``update``                   | i     | Updates the picture inside the workstation                                    |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``use_gr3``                  | i     | Determines whether the GR3 or the GR surface should be used                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``use_grplot_changes``       | i     | If set some aspects in the code gets handled different which should lead to   |
|                              |       | more uniform results. This could change some aspects in the displayed plot if |
|                              |       | compared to GR                                                                |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``v``                        | D     | References the v-values and stores them in a data context for later use       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x``                        | D/I   | References the x-values and stores them in a data context for later use       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_bins``                   | i     | Bins in x direction                                                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_flip``                   | i     | Determines whether the x axis should be flipped                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_grid``                   | i     | Determines whether a x grid is shown                                          |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_ind``                    | i     | An index which is used to highlight a specific x position                     |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_label``                  | s     | The label of the x axis                                                       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_lim``                    | D     | The upper and lower x-limit                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_log``                    | i     | Determines whether the x-values are logarithmic                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``x_range``                  | D     | The upper and lower x-value                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y``                        | D     | References the y-values and stores them in a data context for later use       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_bins``                   | i     | Bins in y direction                                                           |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_flip``                   | i     | Determines whether the y axis should be flipped                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_grid``                   | i     | When set a y grid is created                                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_ind``                    | i     | An index which is used to highlight a specific y position                     |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_label``                  | s     | The label of the y axis                                                       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_lim``                    | D     | The upper and lower y-limit                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_line_pos``               | d     | Determines whether there is a y line and where its placed                     |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_log``                    | i     | Determines whether the y-values are logarithmic                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``y_range``                  | D     | The upper and lower y-value                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z``                        | D     | References the z-values and stores them in a data context for later use       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_dims``                   | I     | References the z dimensions                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_flip``                   | i     | Determines whether the z axis should be flipped                               |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_grid``                   | i     | When set a z grid is created                                                  |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_label``                  | s     | The label of the z axis                                                       |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_lim``                    | D     | The upper and lower z-limit                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_range``                  | D     | The upper and lower z-value                                                   |
+------------------------------+-------+-------------------------------------------------------------------------------+
| ``z_log``                    | i     | Determines whether the z-values are logarithmic                               |
+------------------------------+-------+-------------------------------------------------------------------------------+

.. |container_example| image:: images/container_example.png