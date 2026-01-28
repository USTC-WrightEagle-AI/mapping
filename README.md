# Team Mapping Repo

This repository handles the mapping pipeline using Livox MID360 and FAST_LIO.

## Structure

- `src/mapping_bringup`: Launch files for recording and mapping.
- `src/FAST_LIO`: LiDAR SLAM algorithm.
- `src/livox_ros_driver2`: Driver for Livox LiDARs (source build).
- `src/pointcloud_to_laserscan`: Utility for 2D scan generation.

## Dependencies

Run the installation script:

```bash
./install_dependencies.sh
```

## Workflow

### 1. Record Data

Connect the Livox MID360 and run:

```bash
roslaunch mapping_bringup record_mapping_data.launch
```
This will start the driver and record `/livox/lidar` and `/livox/imu` to a bag file in your home directory (`~/mapping_data_....bag`).

### 2. Generate PCD Map (Offline)

Play the bag file while running FAST_LIO:

**Terminal 1:**
```bash
roslaunch mapping_bringup start_fast_lio.launch
```

**Terminal 2:**
```bash
rosbag playYOUR_BAG_FILE.bag
```

Wait for the bag to finish. FAST_LIO should automatically save the `Scans.pcd` (or configured name) in its `Log` or root directory upon exit (or you may need to call a service/script depending on FAST_LIO config).

### 3. Generate Costmap (PCD to PGM/YAML)

Use your custom script or the provided place holder:

```bash
python src/mapping_bringup/scripts/pcd_to_costmap.py path/to/Scans.pcd output_map_name
```

(Note: You need to implement the actual conversion logic in `src/mapping_bringup/scripts/pcd_to_costmap.py` or replace it with your existing tool).

## Build

```bash
catkin_make
source devel/setup.bash
```
