Tree structure
==============

To make full use of GRM, it is important to understand its DOM-tree structure. Once created via the container architecture,
every figure, plot and element of the picture can be changed and modified due to that structure. The root element is at
the highest level and contains one or more figures, but only one of these figures can actually be active, as each figure
represents the full image. Each figure, on the other hand, contains one or more plots. Most of these plots are separated
into different regions. The side regions are mostly used for axis labels, titles or colour bars, while the central
region contains the coordinate system and all defined series. There are more elements, but they all share a hierarchical
order, meaning that if an element has not defined a value for an allowed attribute, it takes the value from its parent.
To set or change an attribute on an element, the ``setAttribute(key, value)`` function can be used by calling it on the
relevant element. To select or find that element, the ``querySelectors("element_name")`` function can be used.

How to do what?
---------------

The following section explains how to modify the tree structure in order to achieve your desired outcome. To do this,
the attributes are sorted by their use case. There is also a list of all elements on which that attribute can be set.

Colors
``````

- ``background_color``: The color of the plot's background. Defined with a color index or a rgb value.
  Valid on following elements:

  `plot`
- ``border_color``: The default value is 0. Sets the color of the markers border to the set index or context ref.
  Valid on following elements:

  `series_scatter3`, `series_scatter`, `series_polar_scatter`, `series_polar_line`,
  `series_line`, `polymarker_3d`, `polymarker`
- ``c``: References the color-values stored in the context.
  Valid on following elements:

  `series_scatter3`, `series_scatter`
- ``color_ind_values``: References the color-values stored in the context in index format.
  Valid on following elements:

  `legend`, `series_barplot`, `series_pie`, `nonuniform_polar_cell_array`,
  `polar_cell_array`, `nonuniform_cell_array`, `cell_array`
- ``color_model``: The used color model for the image. Possible options are `hsv` and `rgb`.
  Valid on following elements:

  `draw_image`
- ``color_rgb_values``: References the color-values stored in the context in rgb format.
  Valid on following elements:

   `plot`, `legend`, `cylinder`, `series_barplot`, `series_pie`, `series_molecule`,
  `series_scatter3`, `series_scatter`
- ``color_scheme``: The default value is `jmol`. This is the color scheme used for the molecule series if no color is
  given.
  Valid on following elements:

  `series_molecule`
- ``colored``: The default value is true, which determines that the quiver plot is shown in color.
  Valid on following elements:

  `series_quiver`
- ``colormap``: The default value is `viridis`. This attribute sets the current colormap.
  Valid on following elements:

  `plot`
- ``colormap_inverted``: The default value is false, which determines that the colormap should not be inverted.
  Valid on following elements:

  `plot`
- ``consecutive_colorbars``: Allows to force the same colorbar on all plots that share the same type of coordinate system.
  Therefore the maximum and minimum values of all matching kinds gets calculated and used.
  Valid on following elements:

  `figure`
- ``downwards_cap_color``: The index based color-value for the downwards caps.
  Valid on following elements:

  `error_bars`, `error_bar`
- ``error_bar_color``: The color-value for the error bar excluding the caps.
  Valid on following elements:

  `error_bars`, `error_bar`
- ``fill_color``: Sets the current fill color in index or reference format.
  Valid on following elements:

  `sphere`, `spin`, `series_isosurface`, `unit_cell`, `pie_segment`, `polar_bar`,
  `integral_group`, `integral`, `bar`, `series_wireframe`, `series_polar_histogram`, `series_pie`, `series_histogram`,
  `series_barplot`, `fill_area`, `fill_arc`, `fill_rect`, `error_bars`, `label`, `legend`, `plot`
- ``line_color``: The default value is 1(black). This attribute set the color for all lines in index format or as context reference.
  Valid on following elements:

  `unit_cell`, `polar_bar`, `integral`, `bar`, `series_stem`, `series_stairs`,
  `series_polar_line`, `series_polar_histogram`, `series_line`, `series_histogram`, `series_contourf`, `series_barplot`,
  `draw_arc`, `draw_rect`, `polyline`, `polyline_3d`, `angle_line`, `theta_axes`, `arc_grid_line`, `radial_axes`,
  `label`, `legend`, `tick_group`, `axis`, `coordinate_system`, `plot`
- ``marker_color``: The default value is 989. Sets the color of the marker according to the current colormap.
  Valid on following elements:

  `series_stem`, `series_scatter3`, `series_scatter`, `series_polar_scatter`,
  `series_polar_line`, `series_line`, `polymarker_3d`, `polymarker`
- ``set_text_color_for_background``: The default value is false. If this flag is true, the text color will be changed
  depending on the color of the background to increase the contrast.
  Valid on following elements:

  `text`
- .. _link-textcolor:
  ``text_color``: The index or context reference of the text color.
  Valid on following elements:

  `axes_3d`, `titles_3d`, `series_pie`, `series_barplot`, `angle_line`, `theta_axes`,
  `arc_grid_line`, `radial_axes`, `label`, `text`, `tick_group`, `plot`, `overlay_element`
- ``upwards_cap_color``: The index based color-value for the upwards caps.
  Valid on following elements:

  `error_bars`, `error_bar`

Error(bar) modification
`````````````````````
- ``abs_downwards_e``: A context reference for the absolute errors facing downwards.
  Valid on following elements:

  `error_bars`
- ``abs_upwards_e``: A context reference for the absolute errors facing upwards.
  Valid on following elements:

  `error_bars`
- ``cap_x_max``: The maximum x-value for the error cap.
  Valid on following elements:

  `error_bar`
- ``cap_x_min``: The minimum x-value for the error cap.
  Valid on following elements:

  `error_bar`
- ``downwards_e``: The y-value for the caps of the downward error.
  Valid on following elements:

  `error_bar`
- ``error_bar_style``: The default value is 0 which means lines with caps. A value of 1 uses a fill area to display each
  error. The style of the displayed error bar. Valid on following elements:

  `error_bars`
- ``error_bar_x``: The x-value for the error.
  Valid on following elements:

  `error_bar`
- ``error_bar_y_max``: The upper y-value for the error.
  Valid on following elements:

  `error_bar`
- ``error_bar_y_min``: The lower y-value for the error.
  Valid on following elements:

  `error_bar`
- ``rel_downwards_e``: A context reference for the relative errors facing downward.
  Valid on following elements:

  `error_bars`
- ``rel_upwards_e``: A context reference for the relative errors facing upwards.
  Valid on following elements:

  `error_bars`
- ``uniform_abs_downwards_e``: The uniform absolute error facing downwards. It is applied at all error points.
  Valid on following elements:

  `error_bars`
- ``uniform_abs_upwards_e:`` The uniform absolute error facing upwards. It is applied at all error points.
  Valid on following elements:

  `error_bars`
- ``uniform_rel_downwards_e``: The uniform relative error facing downwards. It is applied at all error points.
  Valid on following elements:

  `error_bars`
- ``uniform_rel_upwards_e``: The uniform relative error facing upwards. It is applied at all error points.
  Valid on following elements:

  `error_bars`
- ``upwards_e``: The y-value for the caps of the upward error.
  Valid on following elements:

  `error_bar`

Visibility
``````````
- ``active``: Determines whether the element is shown/active.
  Valid on following elements:

  `figure`
- ``hide``: The default is false. Determines whether the element will be visible or not.
  Valid on following elements:

  `coordinate_system`
- ``transparency``: Sets the transparency-value. Possible values are between 0.0 and 1.0.
  Valid on following elements:

  `overlay_element`, `plot`, `label`, `polyline`, `fill_area`, `series_barplot`,
  `series_histogram`, `series_polar_histogram`, `unit_cell`

Axes limits
```````````

- ``adjust_x_lim``: The default is true, which determines that the x-limits should be automatically adjusted.
  Valid on following elements:

  `plot`, `axis`
- ``adjust_y_lim``: The default is true, which determines that the y-limits should be automatically adjusted.
  Valid on following elements:

  `plot`, `axis`
- ``adjust_z_lim``: The default is true, which determines that the z-limits should be automatically adjusted.
  Valid on following elements:

  `plot`, `axis`
- ``c_lim_max``: The default value is NAN, which means no limit is set. it represents the upper color-limit.
  Valid on following elements:

  `plot`
- ``c_lim_min``: The default value is NAN, which means no limit is set. it represents the lower color-limit.
  Valid on following elements:

  `plot`
- ``keep_radii_axes``: The default value is false. Determines whether the radii axes respect the ranges defined by r_lim_max/min.
  Valid on following elements:

  `plot`
- ``r_lim_max``: The upper radius-limit.
  Valid on following elements:

  `plot`
- ``r_lim_min``: The lower radius-limit.
  Valid on following elements:

  `plot`
- ``theta_data_lim_max``: The upper theta limit only for the data.
  Valid on following elements:

  `series_polar_histogram`
- ``theta_data_lim_min``: The lower theta limit only for the data.
  Valid on following elements:

  `series_polar_histogram`
- ``theta_lim_max``: The upper theta limit.
  Valid on following elements:

  `plot`
- ``theta_lim_min``: The lower theta limit.
  Valid on following elements:

  `plot`
- ``x_lim_max``: The upper x-limit.
  Valid on following elements:

  `plot`, `axis`
- ``x_lim_min``: The lower x-limit.
  Valid on following elements:

  `plot`, `axis`
- ``y_lim_max``: The upper y-limit.
  Valid on following elements:

  `plot`, `axis`
- ``y_lim_min``: The lower y-limit.
  Valid on following elements:

  `plot`, `axis`
- ``z_lim_max``: The default value is NAN, which means no limit is set. The upper z-limit.
  Valid on following elements:

  `plot`
- ``z_lim_min``: The default value is NAN, which means no limit is set. The lower z-limit.
  Valid on following elements:

  `plot`

Lighting
````````

- ``ambient``: The default value for the ambient light is 0.2. Values between 0.0 and 1.0 are possible.
  Valid on following elements:

  `series_isosurface`, `series_molecule`
- ``diffuse``: The default value for the diffuse light is 0.8. Values between 0.0 and 1.0 are possible.
  Valid on following elements:

  `series_isosurface`, `series_molecule`
- ``specular``: The default vale for the specular light is 0.7. Values between 0.0 and 1.0 are possible.
  Valid on following elements:

  `series_isosurface`, `series_molecule`
- ``specular_power``: The default for the specular light power is 128.
  Valid on following elements:

  `series_isosurface`, `series_molecule`

Text content
````````````

- ``angle_label``: The angle labels for the theta axes.
  Valid on following elements:

  `angle_line`
- ``arc_label``: The arc labels for the radial axes.
  Valid on following elements:

  `arc_grid_line`
- ``label``: The series label which will be displayed in the legend.
  Valid on following elements:

  `series_barplot`, `series_line`, `series_line3`, `series_polar_line`,
  `series_polar_scatter`, `series_scatter`, `series_scatter3`, `series_stairs`, `series_stem`
- ``labels``: The labels for all pie segments which will be displayed in the legend.
  Valid on following elements:

  `series_pie`
- ``molecule_symbols``: References the molecule symbol of each sphere/spin.
  Valid on following elements:

  `series_molecule`
- ``symbol``: The symbol of the element.
  Valid on following elements:

  `sphere`, `spin`
- ``text``: The text displayed by this element.
  Valid on following elements:

  `text`, `bar`, `pie_segment`
- ``tick_label``: The label which will be placed next to the tick.
  Valid on following elements:

  `tick_group`
- ``text_is_title``: The plot title.
  Valid on following elements:

  `side_region`
- ``x_label``: The label of the x axis.
  Valid on following elements:

  `coordinate_system`
- ``x_label_3d``: The label of the 3D x axis.
  Valid on following elements:

  `titles_3d`
- ``y_label``: The label of the y axis.
  Valid on following elements:

  `coordinate_system`
- ``y_label_3d``: The label of the 3D y axis.
  Valid on following elements:

  `titles_3d`
- ``y_labels``: References the y labels stored in the context.
  Valid on following elements:

  `series_barplot`
- ``z_label_3d``: The label of the 3D z axis.
  Valid on following elements:

  `titles_3d`

Ranges
``````

- ``c_range_max``: The upper color-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``c_range_min``: The lower color-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``r_range_max``: The upper radius-value.
  Valid on following elements:

  `series_polar_heatmap`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``r_range_min``: The lower radius-value.
  Valid on following elements:

  `series_polar_heatmap`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``theta_range_max``: The upper theta value.
  Valid on following elements:

  `series_polar_heatmap`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``theta_range_min``: The lower theta value.
  Valid on following elements:

  `series_polar_heatmap`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``x_range_max``: The upper x-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``x_range_min``: The lower x-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``y_range_max``: The upper y-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``y_range_min``: The lower y-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``z_range_max``: The upper z-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`
- ``z_range_min``: The lower z-value.
  Valid on following elements:

  `series_contourf`, `series_contour`, `series_wireframe`, `series_volume`,
  `series_trisurface`, `series_tricontour`, `series_surface`, `series_stem`, `series_stairs`, `series_shade`,
  `series_scatter3`, `series_scatter`, `series_quiver`, `series_molecule`, `series_line3`, `series_pie`, `series_line`,
  `series_isosurface`, `series_imshow`, `series_histogram`, `series_hexbin`, `series_heatmap`, `series_barplot`,
  `marginal_heatmap_plot`

Appearance (excluded colors)
````````````````````````````

- ``algorithm``: The algorithm used for the calculation. For the marginal_heatmap it can be `sum`(default) or `line`. If the
  kind is volume `emission`, `absorption`, `mip` and `maximum` are the possible values.
  Valid on following elements:

  `marginal_heatmap_plot`, `series_volume`
- ``clip_negative``: Determines whether negative radii are clipped, otherwise they will be mirrored which is also the
  default.
  Valid on following elements:

  `series_polar_line`, `series_polar_scatter`
- ``connection_threshold``: If given used to calculate connections between molecule spheres.
  Valid on following elements:

  `series_molecule`
- ``draw_edges``: Used in combination with theta- and r-colormap to determine whether edges should be drawn. The default
  is false which means no edges.
  Valid on following elements:

  `series_polar_histogram`, `polar_bar`
- ``fill_int_style``: Sets the index of the current fill interior style.
  Valid on following elements:

  `plot`, `legend`, `label`, `error_bars`, `fill_rect`, `fill_arc`, `fill_area`,
  `series_barplot`, `series_histogram`, `series_pie`, `series_polar_histogram`, `series_wireframe`, `bar`, `integral`,
  `integral_group`, `polar_bar`, `pie_segment`
- ``fill_style``: If the fill_int_style is set to hatch or pattern the fill style defines which pattern or hatch should be
  used.
  Valid on following elements:

  `plot`, `legend`, `label`, `error_bars`, `fill_rect`, `fill_arc`, `fill_area`,
  `series_barplot`, `series_histogram`, `series_pie`, `series_polar_histogram`, `series_wireframe`, `bar`, `integral`,
  `integral_group`, `polar_bar`, `pie_segment`
- ``font``: The used text font with computermodern as default.
  Valid on following elements:

  `overlay_element`, `plot`, `tick_group`, `text`, `label`, `radial_axes`, `arc_grid_line`,
  `theta_axes`, `angle_line`, `series_barplot`, `series_pie`
- ``font_precision``: The precision of the text font. Possible values are `string`, `char`, `stroke` and the default
  `outline`.
  Valid on following elements:

  `overlay_element`, `plot`, `tick_group`, `text`, `label`, `radial_axes`, `arc_grid_line`,
  `theta_axes`, `angle_line`, `series_barplot`, `series_pie`
- ``isovalue``: The used isovalue with 0.5 as default value.
  Valid on following elements:

  `series_isosurface`
- ``levels``: Number of contour levels with 20 as default value.
  Valid on following elements:

  `series_tricontour`, `series_contourf`, `series_contour`
- ``line_spec``: Sets the string specifier for line styles with "" as default value;
  Valid on following elements:

  `polar_bar`, `integral`, `bar`, `series_stem`, `series_stairs`,
  `series_polar_line`, `series_polar_histogram`, `series_line`, `series_histogram`, `series_contourf`, `series_barplot`,
  `draw_arc`, `draw_rect`, `polyline`, `polyline_3d`, `angle_line`, `theta_axes`, `arc_grid_line`, `radial_axes`,
  `label`, `legend`, `tick_group`, `axis`, `coordinate_system`, `plot`
- ``line_type``: The type of the line.
  Valid on following elements:

  `polar_bar`, `integral`, `bar`, `series_stem`, `series_stairs`,
  `series_polar_line`, `series_polar_histogram`, `series_line`, `series_histogram`, `series_contourf`, `series_barplot`,
  `draw_arc`, `draw_rect`, `polyline`, `polyline_3d`, `angle_line`, `theta_axes`, `arc_grid_line`, `radial_axes`,
  `label`, `legend`, `tick_group`, `axis`, `coordinate_system`, `plot`
- ``kind``: Defines which kind the displayed series has. Depending on the set kind the kind can be changed.
  Valid on following elements:

  `marginal_heatmap_plot`, `series_barplot`, `series_hexbin`, `series_histogram`,
  `series_imshow`, `series_isosurface`, `series_line`, `series_pie`, `series_line3`, `series_molecule`,
  `series_polar_heatmap`, `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`,
  `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`, `series_trisurface`,
  `series_volume`, `series_wireframe`, `series_contour`, `series_contourf`, `series_heatmap`
- ``major_h``: The default value is 0 for contour and 1000 for contourf series. Determines whether contour lines are
  labeled. An offset of 1000 will colors the contour lines.
  Valid on following elements:

  `series_contourf`, `series_contour`
- ``marginal_heatmap_kind``: The marginal heatmap kind (all, line) with all as default.
  Valid on following elements:

  `marginal_heatmap_plot`
- ``marker_type``: Sets the marker type.
  Valid on following elements:

  `series_stem`, `series_scatter3`, `series_scatter`, `series_polar_scatter`,
  `series_polar_line`, `series_line`, `polymarker_3d`, `polymarker`
- ``norm``: Specify the used normalisation.
  Valid on following elements:

  `series_polar_histogram`, `polar_bar`
- ``orientation``: The orientation of all elements. Only works for some 2D kinds with horizontal as default.
  Valid on following elements:

  `central_region`, `side_plot_region`
- ``radius_kind``: The used radius for spheres inside molecule series with van_der_waal as default value.
  Valid on following elements:

  `series_molecule`
- ``resample_method``: The used resample method. possible values are `default`, `nearest`, `linear` and `lanczos`.
  Valid on following elements:

  `central_region`, `draw_image`
- ``show_mesh``: This determines whether the mesh of the unit cell is displayed when the unit cell is already visible. This
  parameter should be used at the end of the interaction cause it slows down the performance significant that`s why the
  default is false as well.
  Valid on following elements:

  `unit_cell`
- ``show_unit_cell``: This defines whether or not the unit cell is shown, if it has been defined. The default is false.
  Valid on following elements:

  `series_molecule`
- ``spin_style``: Defines if spins or spheres get used to show the single elements.
  Valid on following elements:

  `series_molecule`
- ``stairs``: This is a format of the polar histogram where only outline edges are drawn. The default is false.
  Valid on following elements:

  `series_polar_histogram`
- ``step_where``: Sets where the next stair step should start.
  Valid on following elements:

  `series_stairs`
- ``style``: The barplot style (default, lined, stacked).
  Valid on following elements:

  `series_barplot`
- ``transformation``: The used transformation with histogram_equalized as default.
  Valid on following elements:

  `series_shade`
- ``unified_connection_radius``: Defines if all displayed connections have the same radius or if the radius
  scales with the distance of the two elements.
  Valid on following elements:

  `series_molecule`
- ``weights``: References the weights stored in the context which get applied to the histogram bins.
  Valid on following elements:

  `series_histogram`
- ``x_bins``: Bins in x direction with a number of 1200 as default.
  Valid on following elements:

  `series_shade`
- ``y_bins``: Bins in y direction with a number of 1200 as default.
  Valid on following elements:

  `series_shade`

Axis modification
`````````````````

- limits_
- ``angle_line_num``: The number of angle lines with 8 as default.
  Valid on following elements:

  `theta_axes`
- ``axis_type``: Determines whether the axis is used for x or y.
  Valid on following elements:

  `axis`
- ``draw_grid``: Determines whether the axis has grid lines or not.
  Valid on following elements:

  `axis`
- ``is_major``: Determines whether the tick is a major tick.
  Valid on following elements:

  `tick_group`, `tick`, `grid_line`
- ``is_mirrored``: Determines whether the tick is mirrored.
  Valid on following elements:

  `tick`
- ``major_count``: Defines the how many tick is a major tick.
  Valid on following elements:

  `axis`
- ``max_value``: The maximum-value of the axis.
  Valid on following elements:

  `axis`
- ``min_value``: The minimum-value of the axis.
  Valid on following elements:

  `axis`
- ``mirrored_axis``: Determines whether the axis should be mirrored. The default is false.
  Valid on following elements:

  `axis`
- ``num_ticks``: Number of ticks.
  Valid on following elements:

  `axis`
- ``origin``: The origin of the axis. Needed if org != min_value.
  Valid on following elements:

  `axis`
- ``plot_type``: The type of the plot. It can be 2D, 3D or polar.
  Valid on following elements:

  `coordinate_system`
- ``pos``: F.e. where the x axis should be placed in relation to the y axis (position on the y axis).
  Valid on following elements:

  `axis`
- ``r_log``: Set if the r-values are logarithmic. The default is false.
  Valid on following elements:

  `plot`
- ``theta_flip``: Set if the theta-values gets flipped. The default is false.
  Valid on following elements:

  `plot`, `coordinate_system`, `polar_bar`
- ``tick``: The polar ticks or the interval between minor ticks.
  Valid on following elements:

  `central_region`, `axis`, `series_polar_histogram`
- ``tick_orientation``: The orientation of the axes ticks.
  Valid on following elements:

  `axis`, `axes_3d`
- ``tick_size``: The size of the ticks with 0.005 as default.
  Valid on following elements:

  `axis`, `tick_group`, `axes_3d`
- ``value``: The value/number of the tick.
  Valid on following elements:

  `tick_group`, `tick`, `grid_line`, `arc_grid_line`
- ``x_flip``: Determines whether the x axis should be flipped. The default is false.
  Valid on following elements:

  `colorbar`, `side_plot_region`, `plot`, `side_region`
- ``x_grid``: Determines whether a x grid is shown. The default is true.
  Valid on following elements:

  `coordinate_system`
- ``x_log``: Determines whether the x-values are logarithmic. The default is false.
  Valid on following elements:

  `plot`
- ``x_major``: Unitless integer-values specifying the number of minor tick intervals between major tick marks. The default
  is 5. Values of 0 or 1 imply no minor ticks. Negative values specify no labels will be drawn for the x axis.
  Valid on following elements:

  `grid_3d`, `axis`, `axes_3d`
- ``x_origin``: The world-coordinates of the origin (point of intersection) of the x axis. The default is 0.
  Valid on following elements:

  `axes_3d`, `grid_3d`
- ``x_origin_pos``: The world-coordinates position of the origin (point of intersection) of the x axis. The default is low.
  Valid on following elements:

  `axes_3d`, `grid_3d`
- ``x_tick``: The interval between minor tick marks on the x axis. The default is 1.
  Valid on following elements:

  `axis`, `axes_3d`, `grid_3d`
- ``y_flip``: Determines whether the y axis should be flipped. The default is false.
  Valid on following elements:

  `colorbar`, `side_plot_region`, `plot`, `side_region`
- ``y_grid``: If set a y grid is created. That`s the default.
  Valid on following elements:

  `coordinate_system`
- ``y_line``: Determines whether there is a y line.
  Valid on following elements:

  `coordinate_system`
- ``y_log``: Determines whether the y-values are logarithmic. The default is false.
  Valid on following elements:

  `plot`
- ``y_major``:  Unitless integer-values specifying the number of minor tick intervals between major tick marks. The default
  is 5. Values of 0 or 1 imply no minor ticks. Negative values specify no labels will be drawn for the y axis.
  Valid on following elements:

  `axis`, `grid_3d`, `axes_3d`
- ``y_origin``: The world-coordinates of the origin (point of intersection) of the y axis. The default is 0.
  Valid on following elements:

  `axes_3d`, `grid_3d`
- ``y_origin_pos``: The world-coordinates position of the origin (point of intersection) of the y axis. The default is low.
  Valid on following elements:

  `axes_3d`, `grid_3d`
- ``y_tick``: The interval between minor tick marks on the y axis. The default is 1.
  Valid on following elements:

  `axis`, `axes_3d`, `grid_3d`
- ``z_flip``: Determines whether the z axis should be flipped. The default is false.
  Valid on following elements:

  `plot`
- ``z_grid``: If set a z grid is created. The default is true.
  Valid on following elements:

  `coordinate_system`
- ``z_log``: Determines whether the z-values are logarithmic. The default is false.
  Valid on following elements:

  `plot`
- ``z_major``: Unitless integer-values specifying the number of minor tick intervals between major tick marks. 5 is the
  default. Values of 0 or 1 imply no minor ticks. Negative values specify no labels will be drawn for the z axis.
  Valid on following elements:

  `grid_3d`, `axes_3d`
- ``z_origin``: The world-coordinates of the origin (point of intersection) of the z axis. The default is 0.
  Valid on following elements:

  `grid_3d`, `axes_3d`
- ``z_origin_pos``: The world-coordinates position of the origin (point of intersection) of the z axis. The default is low.
  Valid on following elements:

  `grid_3d`, `axes_3d`
- ``z_tick``: The interval between minor tick marks on the z axis. The default is 1.
  Valid on following elements:

  `grid_3d`, `axes_3d`

Location/Element movement
`````````````````````````

- ``disable_x_trans``: Determines whether the parameters for movable transformation in x direction are ignored. The
  default is false.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``disable_y_trans``: Determines whether the parameters for movable transformation in y direction are ignored. The
  default is false.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``fit_parents_height``: Toggle if the parent grid should match the element`s height.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``fit_parents_width``: Toggle if the parent grid should match the element`s width.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``label_pos``: The offset from the axis where the label should be placed.
  Valid on following elements:

  `axis`
- ``location``: The elements location.
  Valid on following elements:

  `plot`, `side_region`, `side_plot_region`, `text_region`, `axis`, `legend`
- ``movable`` Determines whether the element can be moved via interaction. This attribute allows to only move
  certain parts.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``position``: Defines the position of a layout_grid_element. The first numbers defines the row the second the column.
  Between both numbers must stand a space.
  Valid on following elements:

  `layout_grid_element`
- ``x_max_shift_ndc``: The upper x border shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``x_max_shift_wc``: The upper x border shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``x_min_shift_ndc``: The lower x border shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``x_min_shift_wc``: The lower x border shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``x_shift_ndc``: The x direction shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``x_shift_wc``: The x direction shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``y_max_shift_ndc``: The upper y border shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``y_max_shift_wc``: The upper y border shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``y_min_shift_ndc``: The lower y border shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``y_min_shift_wc``: The lower y border shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`
- ``y_shift_ndc``: The y direction shift for movable transformation in NDC space. The default is 0.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``y_shift_wc``: The y direction shift for movable transformation in WC space. The default is 0.
  Valid on following elements:

  `grid_3d`, `tick`, `grid_line`, `axes_3d`, `radial_axes`, `arc_grid_line`, `theta_axes`,
  `angle_line`, `error_bars`, `polyline_3d`, `polyline`, `polymarker`, `polymarker_3d`, `fill_rect`, `draw_rect`,
  `cell_array`, `nonuniform_cell_array`, `polar_cell_array`, `nonuniform_polar_cell_array`, `draw_image`, `draw_arc`,
  `fill_arc`, `fill_area`, `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`, `series_hexbin`,
  `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_molecule`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`,
  `series_scatter3`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`,
  `series_trisurface`, `series_volume`, `series_wireframe`, `error_bar`, `bar`, `integral`, `integral_group`,
  `polar_bar`, `pie_segment`

Size/Expansion
``````````````

- window_
- viewport_
- .. _link-aspectratio1:
  ``aspect_ratio``: Defines the aspect ratio of the layout element which will define its width and
  height.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``bar_width``: The width of all bars.
  Valid on following elements:

  `series_barplot`
- ``bin_width``: The width all bins have.
  Valid on following elements:

  `series_polar_histogram`, `polar_bar`
- ``bin_widths``: References the bin widths stored in the context.
  Valid on following elements:

  `series_polar_histogram`, `polar_bar`
- ``border_width``: Sets the width of the markers border.
  Valid on following elements:

  `series_stem`, `series_scatter3`, `series_scatter`, `series_polar_scatter`,
  `series_polar_line`, `series_line`, `polymarker_3d`, `polymarker`
- .. _link-charheight:
  ``char_height``: The height of the characters in percentage of NDC-space.
  Valid on following elements:

  `plot`, `coordinate_system`, `tick_group`, `text`, `label`, `colorbar`
- ``edge_width``: The width of all edges.
  Valid on following elements:

  `series_barplot`
- ``height``: The height of the element.
  Valid on following elements:

  `text`, `draw_image`
- ``height_abs``: The absolut height of the imported graphic. The value has to be between 0.0 and 1.0.
  Valid on following elements:

  `overlay_element`
- .. _link-keepaspectratio1:
  ``keep_aspect_ratio``: Determines whether the aspect ratio should be kept. The default is true.
  Valid on following elements:

  `plot`
- ``keep_size_if_swapped``: If the position of this layout grid element is changed it's size is kept. The default is true.
  Valid on following elements:

  `layout_grid_element`
- ``length``: The length of the 3d spin. It also gets used for the radius.
  Valid on following elements:

  `cylinder`, `spin`
- ``line_width``: The width of the line.
  Valid on following elements:

  `polar_bar`, `integral`, `bar`, `series_stem`, `series_stairs`,
  `series_polar_line`, `series_polar_histogram`, `series_line`, `series_histogram`, `series_contourf`, `series_barplot`,
  `draw_arc`, `draw_rect`, `polyline`, `polyline_3d`, `angle_line`, `theta_axes`, `arc_grid_line`, `radial_axes`,
  `label`, `legend`, `tick_group`, `axis`, `coordinate_system`, `plot`
- ``marker_size``: Sets the size of the displayed markers.
  Valid on following elements:

  `series_stem`, `series_scatter3`, `series_scatter`, `series_polar_scatter`,
  `series_polar_line`, `series_line`, `polymarker_3d`, `polymarker`
- ``marker_sizes``: References the marker sizes stored in the context.
  Valid on following elements:

  `series_stem`, `series_scatter3`, `series_scatter`, `series_polar_scatter`,
  `series_polar_line`, `series_line`, `polymarker_3d`, `polymarker`
- .. _link-onlysquareaspectratio1:
  ``only_square_aspect_ratio``: Determines whether the aspect ratio must be square and
  should be retained. The default is false.
  Valid on following elements:

  `plot`
- ``scale``: The set scale.
  Valid on following elements:

  `plot`, `axis`, `legend`, `series_imshow`
- ``size_x``: The figure width.
  Valid on following elements:

  `figure`
- ``size_x_type``: The figure width type (integer, double which is the default, ...).
  Valid on following elements:

  `figure`
- ``size_x_unit``: The figure width unit with px as default.
  Valid on following elements:

  `figure`
- ``size_y``: The figure height.
  Valid on following elements:

  `figure`
- ``size_y_type``: The figure height type (integer, double which is the default, ...).
  Valid on following elements:

  `figure`
- ``size_y_unit``: The figure height unit with px as default.
  Valid on following elements:

  `figure`
- ``width``: The width of the side region element - inflicting the viewport.
  Valid on following elements:

  `side_region`, `tick_group`, `text`, `draw_image`
- ``width_abs``: The absolut width of the imported graphic. The value has to be between 0 and 1.
  Valid on following elements:

  `overlay_element`

Data values
```````````

- ``bin_counts``: References the bin counts stored in the context.
  Valid on following elements:

  `series_polar_histogram`
- ``bin_edges``: References the bin edges stored in the context.
  Valid on following elements:

  `series_polar_histogram`, `polar_bar`
- ``bins``: References the bin-values stored in the context.
  Valid on following elements:

  `series_histogram`
- ``cell``: References the unit cell data stored in the context.
  Valid on following elements:

  `series_molecule`
- ``data``: References the data values in the context which will be displayed in the graphic.
  Valid on following elements:

  `draw_graphics`, `overlay_element`, `draw_image`, `series_imshow`
- ``indices``: References the bars which are calculated as inner bars stored in the context.
  Valid on following elements:

  `series_barplot`
- ``px``: References the px-values stored in the context. The px-values are the modified version of the x-values.
  Valid on following elements:

  `series_contour`, `series_contourf`
- ``py``: References the py-values stored in the context. The py-values are the modified version of the y-values.
  Valid on following elements:

  `series_contour`, `series_contourf`
- ``pz``: References the pz-values stored in the context. The pz-values are the modified version of the z-values.
  Valid on following elements:

  `series_contour`, `series_contourf`
- ``r``: References the radius-values stored in the context.
  Valid on following elements:

  `angle_line`, `nonuniform_polar_cell_array`, `series_polar_heatmap`, `series_polar_line`,
  `series_polar_scatter`
- ``radius``: The radius of the 3d object.
  Valid on following elements:

  `cylinder`, `sphere`
- ``spin_x``: References the spin x-data stored in the context.
  Valid on following elements:

  `series_molecule`
- ``spin_y``: References the spin y-data stored in the context.
  Valid on following elements:

  `series_molecule`
- ``spin_z``: References the spin z-data stored in the context.
  Valid on following elements:

  `series_molecule`
- ``theta``: References the theta-values stored in the context.
  Valid on following elements:

  `angle_line`, `nonuniform_polar_cell_array`, `series_polar_heatmap`,
  `series_polar_histogram`, `series_polar_line`, `series_polar_scatter`
- ``u``: References the u-values stored in the context.
  Valid on following elements:

  `series_quiver`
- ``v``: References the v-values stored in the context.
  Valid on following elements:

  `series_quiver`
- ``x``: References the x-values stored in the context.
  Valid on following elements:

  `overlay_element`, `marginal_heatmap_plot`, `text`, `error_bars`, `nonuniform_cell_array`,
  `fill_area`, `cylinder`, `sphere`, `spin`, `series_barplot`, `series_hexbin`, `series_histogram`, `series_imshow`,
  `series_line`, `series_pie`, `series_line3`, `series_molecule`, `series_quiver`, `series_shade`, `series_stairs`,
  `series_stem`, `series_surface`, `series_tricontour`, `series_trisurface`, `series_wireframe`, `series_contour`,
  `series_contourf`, `series_heatmap`, `polyline`, `polyline_3d`, `polymarker_3d`, `polymarker`, `fill_rect`,
  `draw_rect`, `series_scatter`, `series_scatter3`
- ``x_dir``: The x component of the 3 dimensional direction vector.
  Valid on following elements:

  `cylinder`, `spin`
- ``x1``: The lower x-coordinate.
  Valid on following elements:

  `polyline`, `bar`
- ``x2``: The upper x-coordinate.
  Valid on following elements:

  `polyline`, `bar`
- ``y``: References the y-values stored in the context.
  Valid on following elements:

  `overlay_element`, `marginal_heatmap_plot`, `text`, `error_bars`, `nonuniform_cell_array`,
  `fill_area`, `cylinder`, `sphere`, `spin`, `series_barplot`, `series_hexbin`, `series_imshow`, `series_line`,
  `series_line3`, `series_molecule`, `series_quiver`, `series_shade`, `series_stairs`, `series_stem`, `series_surface`,
  `series_tricontour`, `series_trisurface`, `series_wireframe`, `series_contour`, `series_contourf`, `series_heatmap`,
  `polyline`, `polyline_3d`, `polymarker_3d`, `polymarker`, `fill_rect`, `draw_rect`, `series_scatter`,
  `series_scatter3`
- ``y_dir``: The y component of the 3 dimensional direction vector.
  Valid on following elements:

  `cylinder`, `spin`
- ``y1``: The lower y-coordinate.
  Valid on following elements:

  `polyline`, `bar`
- ``y2``: The upper y-coordinate.
  Valid on following elements:

  `polyline`, `bar`
- ``z``: References the z-values stored in the context.
  Valid on following elements:

  `marginal_heatmap_plot`, `polyline_3d`, `polymarker_3d`, `cylinder`, `sphere`, `spin`,
  `series_imshow`, `series_isosurface`, `series_line3`, `series_molecule`, `series_polar_heatmap`, `series_heatmap`,
  `series_scatter`, `series_scatter3`, `series_stairs`, `series_surface`, `series_tricontour`, `series_trisurface`,
  `series_volume`, `series_wireframe`, `series_contourf`, `series_contour`
- ``z_dir``: The z component of the 3 dimensional direction vector.
  Valid on following elements:

  `cylinder`, `spin`

(Ws)Viewport
````````````

- :ref:`aspect_ratio <link-aspectratio1>`
- :ref:`keep_aspect_ratio <link-keepaspectratio1>`
- :ref:`only_square_aspect_ratio <link-onlysquareaspectratio1>`
- ``viewport_height_abs``: Absolut viewport height as a percentage. Values between 0.0 and 1.0 are possible.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``viewport_height_rel``: Viewport height as a percentage in relation to the other plots with relative height. Values
  between 0.0 and 1.0 are possible.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``viewport_normalized_x_max``: The upper normalized viewport x-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `plot`
- ``viewport_normalized_x_min``: The lower normalized viewport x-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `plot`
- ``viewport_normalized_y_max``: The upper normalized viewport y-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `plot`
- ``viewport_normalized_y_min``: The lower normalized viewport y-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `plot`
- ``viewport_offset``: The offset for the side region viewport.
  Valid on following elements:

  `side_region`
- ``viewport_x_max``: The upper viewport x-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``viewport_x_min``: The lower viewport x-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``viewport_y_max``: The upper viewport y-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``viewport_y_min``: The lower viewport y-coordinate.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`, `draw_graphics`, `overlay`, `overlay_element`,
  `plot`, `marginal_heatmap_plot`, `central_region`, `side_region`, `side_plot_region`, `text_region`,
  `coordinate_system`, `axis`, `tick_group`, `text`, `titles_3d`, `legend`, `label`, `colorbar`
- ``viewport_width_abs``: Absolute viewport width as a percentage. Values between 0.0 and 1.0 are possible.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``viewport_width_rel``: Viewport width as a percentage in relation to the other plots with relative width. Values between
  0.0 and 1.0 are possible.
  Valid on following elements:

  `layout_grid`, `layout_grid_element`
- ``ws_viewport_x_max``: The upper workstation viewport x-coordinate.
  Valid on following elements:

  `figure`
- ``ws_viewport_x_min``: The lower workstation viewport x-coordinate.
  Valid on following elements:

  `figure`
- ``ws_viewport_y_max``: The upper workstation viewport y-coordinate.
  Valid on following elements:

  `figure`
- ``ws_viewport_y_min``: The lower workstation viewport y-coordinate.
  Valid on following elements:

  `figure`

Window
``````

- ``keep_window``: Determines whether the window will be inflicted by attribute changes. The default is true.
  Valid on following elements:

  `central_region`
- ``window_x_max``: The upper window x-coordinate
  Valid on following elements:

  `overlay_element`, `central_region`, `side_region`, `side_plot_region`, `axis`
- ``window_x_min``: The lower window x-coordinate.
  Valid on following elements:

  `overlay_element`, `central_region`, `side_region`, `side_plot_region`, `axis`
- ``window_y_max``: The upper window y-coordinate.
  Valid on following elements:

  `overlay_element`, `central_region`, `side_region`, `side_plot_region`, `axis`
- ``window_y_min``: The lower window y-coordinate.
  Valid on following elements:

  `overlay_element`, `central_region`, `side_region`, `side_plot_region`, `axis`
- ``window_z_max``: The upper window z-coordinate.
  Valid on following elements:

  `central_region`
- ``window_z_min``: The lower window z-coordinate.
  Valid on following elements:

  `central_region`
- ``ws_window_x_max``: The lower workstation window x-coordinate.
  Valid on following elements:

  `figure`
- ``ws_window_x_min``: The upper workstation window x-coordinate.
  Valid on following elements:

  `figure`
- ``ws_window_y_max``: The lower workstation window y-coordinate.
  Valid on following elements:

  `figure`
- ``ws_window_y_min``: The upper workstation window y-coordinate.
  Valid on following elements:

  `figure`

Rotation/Camera
```````````````

- ``char_up_x``: X component of the character up vector. Used to rotate the text.
  Valid on following elements:

  `axis`, `text`
- ``char_up_y``: Y Component of the character up vector. Used to rotate the text.
  Valid on following elements:

  `axis`, `text`
- ``space_rotation``: The rotation for space with 0 as default value.
  Valid on following elements:

  `central_region`
- ``space_tilt``: The tilt for space with 90 as default value.
  Valid on following elements:

  `central_region`
- ``space_z_max``: The upper z-coordinate for space.
  Valid on following elements:

  `central_region`
- ``space_z_min``: The lower z-coordinate for space.
  Valid on following elements:

  `central_region`
- ``space_3d_camera_distance``: The camera distance for the 3D space.
  Valid on following elements:

  `central_region`
- ``space_3d_fov``: The field of view for the 3D space. If the fov is NaN or 0 an orthographic projection will be used,
  while every other value will apply a perspective projection to the displayed plot.
  Valid on following elements:

  `central_region`
- ``space_3d_phi``: The phi angle for the 3D space with 40 as default value.
  Valid on following elements:

  `central_region`
- ``space_3d_theta``: The theta angle for the 3D space with 60 as default value.
  Valid on following elements:

  `central_region`

Integral
````````

- ``int_lim_high``: Sets the upper-limit for the integral.
  Valid on following elements:

  `integral`
- ``int_lim_low``: Sets the lower-limit for the integral with 0 as default value.
  Valid on following elements:

  `integral`
- ``int_limits_high``: References the upper integral-limits stored in the context.
  Valid on following elements:

  `integral_group`
- ``int_limits_low``: References the lower integral-limits stored in the context.
  Valid on following elements:

  `integral_group`

Min-/Max-values
```````````````

- ``d_max``: Used as maximum data value when applying the colormap. If it is negative, the variable will be set to the
  actual occurring maximum and that value will be used instead.
  Valid on following elements:

  `series_isosurface`, `series_volume`
- ``d_min``: Used as minimum data value when applying the colormap. If it is negative, the variable will be set to the
  actual occurring maximum and that value will be used instead.
  Valid on following elements:

  `series_isosurface`, `series_volume`
- ``r_max``: The upper-value for the radius.
  Valid on following elements:

  `central_region`, `polar_cell_array`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``r_min``: The lower-value for the radius.
  Valid on following elements:

  `central_region`, `polar_cell_array`, `series_polar_histogram`, `series_polar_line`,
  `series_polar_scatter`
- ``theta_max``: The upper theta angle of the polar cell array.
  Valid on following elements:

  `polar_cell_array`
- ``theta_min``: The lower theta angle of the polar cell array.
  Valid on following elements:

  `polar_cell_array`
- ``x_max``: The upper x-coordinate of the element.
  Valid on following elements:

  `cell_array`, `draw_image`, `fill_arc`, `draw_arc`, `draw_rect`, `fill_rect`
- ``x_min``: The lower x-coordinate of the element.
  Valid on following elements:

  `cell_array`, `draw_image`, `fill_arc`, `draw_arc`, `draw_rect`, `fill_rect`
- ``y_max``: The upper y-coordinate of the element.
  Valid on following elements:

  `cell_array`, `draw_image`, `fill_arc`, `draw_arc`, `draw_rect`, `fill_rect`
- ``y_min``: The lower y-coordinate of the element.
  Valid on following elements:

  `cell_array`, `draw_image`, `fill_arc`, `draw_arc`, `draw_rect`, `fill_rect`
- ``z_max``: The maximum z-coordinate of a contour(f) plot (after transforming the input data to a rectangular grid).
  Valid on following elements:

  `series_contour`, `series_contourf`
- ``z_min``: The minimum z-coordinate of a contour(f) plot (after transforming the input data to a rectangular grid).
  Valid on following elements:

  `series_contour`, `series_contourf`

Layout Modification
```````````````````

- ``col_span``: Define the number of columns the grid element contains.
  Valid on following elements:

  `layout_grid_element`
- ``flip_col_and_row``: Define if the rows and cols inside the layout should be flipped. The default is false.
  Valid on following elements:

  `layout_grid`
- ``num_col``: Number of columns.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``num_row``: Number of rows.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``row_span``: Define the number of rows the grid element contains
  Valid on following elements:

  `layout_grid_element`
- ``start_col`` The start column.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``start_row``: The start row.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``stop_col``: The stop column.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``stop_row``: The stop row.
  Valid on following elements:

  `layout_grid`, `cell_array`
- ``trim_col``: Define if the program should remove empty cells columnwise inside the layout grid if this
  reduces the number of columns. The default is false.
  Valid on following elements:

  `layout_grid`
- ``trim_row``: Define if the program should remove empty cells rowwise inside the layout grid if this reduces
  the number of rows. The default is false.
  Valid on following elements:

  `layout_grid`

Polar/Angles
````````````

- ``clip_region``: Defines whether a `rectangular`(0, default) or `elliptic`(1) clip region will be used to clip the displayed
  plot.
  Valid on following elements:

  `central_region`, `side_region`, `nonuniform_polar_cell_array`, `polar_cell_array`,
  `nonuniform_cell_array`, `cell_array`
- ``end_angle``: The end angle of the element.
  Valid on following elements:

  `pie_segment`, `fill_arc`, `draw_arc`
- ``polar_with_pan``: Determines whether panning is allowed on polar plots. The default is false.
  Valid on following elements:

  `plot`
- ``start_angle``: The start angle of the element.
  Valid on following elements:

  `pie_segment`, `fill_arc`, `draw_arc`

Number/Dimension attributes
`````````````````

- ``bin_nr``: Specify the polar bar by a number.
  Valid on following elements:

  `polar_bar`
- ``count``: The count value of a polar bar.
  Valid on following elements:

  `polar_bar`
- ``counts`` References the polar histogram counts stored in the context.
  Valid on following elements:

  `series_polar_histogram`
- ``num_bins``: Number of bins.
  Valid on following elements:

  `series_hexbin`, `series_histogram`, `series_polar_histogram`
- ``num_color_values``: Number of displayed color-values.
  Valid on following elements:

  `colorbar`
- ``num_tick_labels``: Number of tick labels.
  Valid on following elements:

  `axis`
- ``r_dim``: The dimension of the radius-values.
  Valid on following elements:

  `polar_cell_array`, `nonuniform_polar_cell_array`
- ``theta_dim``: The dimension of the theta angles.
  Valid on following elements:

  `polar_cell_array`, `nonuniform_polar_cell_array`
- ``x_dim``: The dimension of the x-values.
  Valid on following elements:

  `cell_array`, `nonuniform_cell_array`
- ``y_dim``: The dimension of the y-values.
  Valid on following elements:

  `cell_array`, `nonuniform_cell_array`
- ``z_dims``: References the z dimensions stored in the context.
  Valid on following elements:

  `series_imshow`, `series_isosurface`, `series_polar_heatmap`, `series_surface`,
  `series_volume`, `series_heatmap`

Text Modification
`````````````````

- :ref:`text_color <link-textcolor>`
- :ref:`char_height <link-charheight>`
- ``scientific_format``: Set the used format which will determine how a specific text will be drawn. The text can be plain
  (default) or for example interpreted with LaTeX (`textex` or `mathtex`).
  Valid on following elements:

  `axis`, `tick_group`, `text`, `titles_3d`, `radial_axes`
- ``text_align_horizontal``: The horizontal text alignment. Defines where the horizontal anker point of the test is placed.
  Possible values are `normal`, `left`, `center` and `right`.
  Valid on following elements:

  `overlay_element`, `plot`, `tick_group`, `text`, `label`, `radial_axes`, `arc_grid_line`,
  `theta_axes`, `angle_line`, `series_barplot`, `series_pie`
- ``text_align_vertical``: The vertical text alignment. Defines where the vertical anker point of the test is placed.
  Possible values are `normal`, `top`, `cap`, `half`, `base` and `bottom`.
  Valid on following elements:

  `overlay_element`, `plot`, `tick_group`, `text`, `label`, `radial_axes`, `arc_grid_line`,
  `theta_axes`, `angle_line`, `series_barplot`, `series_pie`
- ``text_encoding``: The internal text encoding with utf8 as default.
  Valid on following elements:

  `figure`
- ``text_scale``: A scaling factor that gets applied to each text. The default value is 1.0.
  Valid on following elements:

  `figure`
- ``text_x0``: The left x position of the text.
  Valid on following elements:

  `angle_line`
- ``text_y0``: The left y position of the text.
  Valid on following elements:

  `angle_line`
- ``world_coordinates``: The used world space (ndc or wc).
  Valid on following elements:

  `text`

Index attributes
````````````````

- ``plot_group``: The plot group. Its used when more than one plot exists in the tree.
  Valid on following elements:

  `plot`
- ``series_index``: The index of the inner series.
  Valid on following elements:

  `series_barplot`
- ``x_ind``: An index which is used to highlight a specific x position. The default is -1 which means no highlight.
  Valid on following elements:

  `marginal_heatmap_plot`, `coordinate_system`
- ``y_ind``: An index which is used to highlight a specific y position. The default is -1 which means no highlight.
  Valid on following elements:

  `marginal_heatmap_plot`
- ``z_index``: Sets the render order compared to the other elements. The default vale is 0.
  Valid on following elements:

  `overlay_element`, `axis`, `tick_group`, `tick`, `grid_line`, `axes_3d`, `text`,
  `titles_3d`, `legend`, `arc_grid_line`, `error_bars`, `polyline`, `polymarker`, `draw_rect`, `draw_arc`, `fill_arc`,
  `fill_area`, `cylinder`, `sphere`, `spin`, `gr3_draw_image`, `unit_cell`

Multiaxes
`````````

- ``ref_x_axis_location``: The by the series referenced x axis. Possible values are `x`(default), `twin_x`, `top` and
  `bottom`.
  Valid on following elements:

  `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`,
  `series_hexbin`, `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_polar_heatmap`, `series_polar_histogram`,
  `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`, `series_scatter3`, `series_shade`,
  `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`, `series_trisurface`, `series_volume`,
  `series_wireframe`
- ``ref_y_axis_location``: The by the series referenced y axis. Possible values are `y`(default), `twin_y`, `right`, `left`.
  Valid on following elements:

  `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`,
  `series_hexbin`, `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_polar_heatmap`, `series_polar_histogram`,
  `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`, `series_scatter3`, `series_shade`,
  `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`, `series_trisurface`, `series_volume`,
  `series_wireframe`

Multi series
````````````

- ``move_to_plot``: This attribute can be used to move a single series into a existing or a complety new generated plot.
  For this the existing plot gets copied.
  Valid on following elements:

  `series_barplot`, `series_contour`, `series_contourf`, `series_heatmap`,
  `series_hexbin`, `series_histogram`, `series_imshow`, `series_isosurface`, `series_line`, `series_nonuniform_heatmap`,
  `series_nonuniform_polar_heatmap`, `series_pie`, `series_line3`, `series_polar_heatmap`, `series_polar_histogram`,
  `series_polar_line`, `series_polar_scatter`, `series_quiver`, `series_scatter`, `series_scatter3`, `series_shade`,
  `series_stairs`, `series_stem`, `series_surface`, `series_tricontour`, `series_trisurface`, `series_volume`,
  `series_wireframe`, `series_molecule`

Other attributes
````````````````

- ``element_type``: The type of the overlay element.
  Valid on following elements:

  `overlay_element`
- ``marginal_heatmap_side_plot``: Used in marginal heatmap children to specify that the viewport and window from the
  marginal heatmap is used to calculate the ones of the current element. Possible values are true and false.
  Valid on following elements:

  `side_region`
- ``max_y_length``: The maximum y length inside the barplot.
  Valid on following elements:

  `series_barplot`
- ``name``: The name of the element.
  Valid on following elements:

  `draw_graphics`, `axis`, `text`, `polymarker`, `cell_array`, `fill_area`, `draw_arc`,
  `fill_arc`, `polyline`, `polyline_3d`
- ``select_specific_xform``: Selects a predefined transformation from world-coordinates to normalized device-coordinates.
  Valid on following elements:

  `central_region`, `legend`, `series_imshow`, `nonuniform_polar_cell_array`,
  `polar_cell_array`, `nonuniform_cell_array`, `cell_array`
- ``use_gr3``: Determines whether the GR3 or the GR surface should be used. The default is true.
  Valid on following elements:

  `series_surface`
- ``use_grplot_changes``: If set some aspects in the code gets handled different which should lead to more
  uniform results. This could change some aspects in the displayed plot if compared to GR. The default is false.
  Valid on following elements:

  `plot`

.. _limits: /grm/tree.html#axes-limits
.. _window: /grm/tree.html#ws-window
.. _viewport: /grm/tree.html#ws-viewport
