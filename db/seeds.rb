# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

# Clear existing data
Asset.destroy_all

# Create manufacturing assets with automation recommendations
assets_data = [
  {
    name: "Centrifugal Compressor",
    category: "Compressors",
    description: "High-speed centrifugal compressor for air or gas compression",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Vibration-Based Maintenance",
        description: "Monitor vibration levels to predict bearing and impeller failures before they cause unplanned downtime.",
        value_benefit: "Prevents catastrophic failures, reduces maintenance costs by 40%, extends equipment life by 25%",
        scada_tags: ["Vibration_X", "Vibration_Y", "Vibration_Z", "Temperature_Bearing", "Speed_RPM"],
        maintenance_frequency: "Continuous monitoring with alerts"
      },
      {
        automation_type: "usage_based",
        title: "Operating Hours Maintenance",
        description: "Schedule maintenance based on actual operating hours rather than calendar time.",
        value_benefit: "Optimizes maintenance intervals, reduces unnecessary maintenance by 30%, improves reliability",
        scada_tags: ["Operating_Hours", "Start_Stop_Status", "Load_Percentage"],
        maintenance_frequency: "Every 2,000 operating hours"
      },
      {
        automation_type: "predictive",
        title: "Performance Degradation Monitoring",
        description: "Track efficiency metrics to predict when cleaning or overhaul is needed.",
        value_benefit: "Maintains optimal efficiency, reduces energy costs by 15%, prevents performance degradation",
        scada_tags: ["Efficiency_Ratio", "Pressure_Ratio", "Flow_Rate", "Power_Consumption"],
        maintenance_frequency: "Monthly analysis with quarterly actions"
      }
    ]
  },
  {
    name: "Centrifugal Pump",
    category: "Pumps",
    description: "High-efficiency centrifugal pump for liquid transfer",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Cavitation Detection",
        description: "Monitor for cavitation conditions that can damage impellers and reduce efficiency.",
        value_benefit: "Prevents impeller damage, maintains efficiency, reduces energy consumption by 20%",
        scada_tags: ["Suction_Pressure", "Discharge_Pressure", "Flow_Rate", "Vibration_Levels", "NPSH_Available"],
        maintenance_frequency: "Real-time monitoring with immediate alerts"
      },
      {
        automation_type: "usage_based",
        title: "Bearing Lubrication Schedule",
        description: "Schedule bearing maintenance based on operating hours and load conditions.",
        value_benefit: "Extends bearing life by 50%, reduces unplanned downtime, optimizes lubrication costs",
        scada_tags: ["Operating_Hours", "Bearing_Temperature", "Load_Percentage", "Lubrication_Level"],
        maintenance_frequency: "Every 1,500 operating hours"
      },
      {
        automation_type: "predictive",
        title: "Seal Wear Monitoring",
        description: "Monitor seal performance indicators to predict when replacement is needed.",
        value_benefit: "Prevents leaks, reduces environmental risks, avoids emergency shutdowns",
        scada_tags: ["Seal_Leak_Rate", "Seal_Temperature", "Pressure_Differential", "Flow_Rate"],
        maintenance_frequency: "Weekly analysis with monthly actions"
      }
    ]
  },
  {
    name: "Electric Motor",
    category: "Motors",
    description: "High-efficiency electric motor for driving various equipment",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Thermal Monitoring",
        description: "Monitor motor temperature to prevent overheating and insulation failure.",
        value_benefit: "Prevents motor burnout, reduces replacement costs by 60%, maintains efficiency",
        scada_tags: ["Motor_Temperature", "Ambient_Temperature", "Current_Draw", "Voltage_Level"],
        maintenance_frequency: "Continuous monitoring with temperature alerts"
      },
      {
        automation_type: "predictive",
        title: "Insulation Resistance Monitoring",
        description: "Track insulation resistance to predict motor winding failures.",
        value_benefit: "Prevents catastrophic failures, enables planned replacement, reduces downtime",
        scada_tags: ["Insulation_Resistance", "Humidity_Level", "Operating_Hours", "Load_Cycle"],
        maintenance_frequency: "Monthly testing with quarterly analysis"
      },
      {
        automation_type: "usage_based",
        title: "Bearing Maintenance Schedule",
        description: "Schedule bearing replacement based on operating hours and load conditions.",
        value_benefit: "Prevents bearing failures, reduces vibration, extends motor life",
        scada_tags: ["Operating_Hours", "Bearing_Temperature", "Vibration_Levels", "Load_Percentage"],
        maintenance_frequency: "Every 3,000 operating hours"
      }
    ]
  },
  {
    name: "Heat Exchanger",
    category: "Heat Transfer",
    description: "Shell and tube heat exchanger for process heating/cooling",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Fouling Detection",
        description: "Monitor heat transfer efficiency to detect fouling buildup.",
        value_benefit: "Maintains heat transfer efficiency, reduces energy costs by 25%, prevents capacity loss",
        scada_tags: ["Heat_Transfer_Coefficient", "Temperature_Differential", "Flow_Rate_Hot", "Flow_Rate_Cold", "Pressure_Drop"],
        maintenance_frequency: "Daily monitoring with weekly analysis"
      },
      {
        automation_type: "predictive",
        title: "Cleaning Schedule Optimization",
        description: "Predict optimal cleaning intervals based on fouling rate and process requirements.",
        value_benefit: "Optimizes cleaning frequency, reduces maintenance costs by 35%, maintains process efficiency",
        scada_tags: ["Fouling_Factor", "Process_Demand", "Energy_Consumption", "Cleaning_History"],
        maintenance_frequency: "Monthly analysis with quarterly cleaning"
      }
    ]
  },
  {
    name: "Conveyor Belt",
    category: "Material Handling",
    description: "Industrial conveyor belt for material transport",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Belt Wear Monitoring",
        description: "Monitor belt condition to predict replacement needs and prevent failures.",
        value_benefit: "Prevents belt breaks, reduces material spillage, optimizes replacement timing",
        scada_tags: ["Belt_Speed", "Load_Weight", "Motor_Current", "Belt_Tension", "Wear_Sensors"],
        maintenance_frequency: "Continuous monitoring with monthly inspections"
      },
      {
        automation_type: "usage_based",
        title: "Roller Bearing Maintenance",
        description: "Schedule roller bearing maintenance based on operating hours and load.",
        value_benefit: "Prevents bearing failures, reduces friction, extends belt life",
        scada_tags: ["Operating_Hours", "Load_Weight", "Bearing_Temperature", "Vibration_Levels"],
        maintenance_frequency: "Every 2,500 operating hours"
      }
    ]
  },
  {
    name: "Boiler",
    category: "Steam Generation",
    description: "Industrial boiler for steam generation",
    recommendations: [
      {
        automation_type: "condition_based",
        title: "Water Quality Monitoring",
        description: "Monitor water chemistry to prevent scale buildup and corrosion.",
        value_benefit: "Prevents scale buildup, reduces energy consumption by 20%, extends boiler life",
        scada_tags: ["pH_Level", "Conductivity", "Dissolved_Oxygen", "Total_Dissolved_Solids", "Blowdown_Rate"],
        maintenance_frequency: "Continuous monitoring with daily analysis"
      },
      {
        automation_type: "predictive",
        title: "Efficiency Monitoring",
        description: "Track boiler efficiency to optimize combustion and identify maintenance needs.",
        value_benefit: "Maintains optimal efficiency, reduces fuel costs by 15%, prevents performance degradation",
        scada_tags: ["Steam_Flow", "Fuel_Flow", "O2_Level", "CO_Level", "Stack_Temperature", "Steam_Pressure"],
        maintenance_frequency: "Daily monitoring with weekly optimization"
      },
      {
        automation_type: "usage_based",
        title: "Tube Cleaning Schedule",
        description: "Schedule tube cleaning based on operating hours and efficiency trends.",
        value_benefit: "Maintains heat transfer efficiency, prevents tube failures, reduces maintenance costs",
        scada_tags: ["Operating_Hours", "Efficiency_Ratio", "Pressure_Drop", "Tube_Temperature"],
        maintenance_frequency: "Every 1,000 operating hours"
      }
    ]
  }
]

# Create assets and their recommendations
assets_data.each do |asset_data|
  asset = Asset.create!(
    name: asset_data[:name],
    category: asset_data[:category],
    description: asset_data[:description]
  )
  
  asset_data[:recommendations].each do |rec_data|
    asset.automation_recommendations.create!(
      automation_type: rec_data[:automation_type],
      title: rec_data[:title],
      description: rec_data[:description],
      value_benefit: rec_data[:value_benefit],
      scada_tags: rec_data[:scada_tags].to_json,
      maintenance_frequency: rec_data[:maintenance_frequency]
    )
  end
end

puts "Created #{Asset.count} assets with #{AutomationRecommendation.count} automation recommendations"
