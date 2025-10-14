class Api::AssetsController < ApplicationController
  def recommendations
    asset_name = params[:asset_name]
    
    if asset_name.blank?
      render json: { error: "Asset name is required" }, status: :bad_request
      return
    end
    
    begin
      chatgpt_service = ChatgptService.new
      result = chatgpt_service.get_automation_recommendations(asset_name)
      
      if result[:error]
        render json: { error: result[:error] }, status: :unprocessable_entity
      else
        render json: {
          asset_name: asset_name,
          recommendations: result['recommendations'] || result[:recommendations] || []
        }
      end
    rescue => e
      # If API key is missing or invalid, show demo data
      if e.message.include?("API key is not configured") || e.message.include?("Unauthorized") || e.message.include?("Incorrect API key")
        demo_data = generate_demo_recommendations(asset_name)
        render json: {
          asset_name: asset_name,
          recommendations: demo_data,
          demo_mode: true
        }
      else
        render json: { error: "Failed to get recommendations: #{e.message}" }, status: :internal_server_error
      end
    end
  end

  private

  def generate_demo_recommendations(asset_name)
    # Generate asset-specific recommendations based on the asset type
    case asset_name.downcase
    when /pump/
      [
        {
          automation_type: "status_monitoring",
          title: "Pump Status & Fault Monitoring",
          description: "Monitor pump operational status, start/stop cycles, and fault codes to track equipment health and identify issues early.",
          value_benefit: "Reduces unplanned downtime by 60%, enables proactive maintenance scheduling, improves equipment reliability",
          scada_tags: ["Pump_Status", "Start_Stop_Cycles", "Fault_Codes", "Alarm_Status", "Run_Time"],
          maintenance_frequency: "Real-time monitoring with immediate alerts"
        },
        {
          automation_type: "usage_based",
          title: "Runtime-Based Maintenance",
          description: "Schedule maintenance based on actual pump runtime hours rather than calendar intervals.",
          value_benefit: "Optimizes maintenance intervals, reduces unnecessary maintenance by 35%, extends pump life",
          scada_tags: ["Runtime_Hours", "Start_Stop_Cycles", "Load_Percentage", "Operating_Mode"],
          maintenance_frequency: "Every 1,500 runtime hours"
        },
        {
          automation_type: "condition_based",
          title: "Vibration & Temperature Monitoring",
          description: "Monitor vibration levels and bearing temperatures to predict bearing failures and cavitation conditions.",
          value_benefit: "Prevents bearing failures, reduces energy consumption by 20%, prevents cavitation damage",
          scada_tags: ["Vibration_X", "Vibration_Y", "Bearing_Temperature", "Suction_Pressure", "Discharge_Pressure"],
          maintenance_frequency: "Continuous monitoring with threshold alerts"
        }
      ]
    when /motor/
      [
        {
          automation_type: "status_monitoring",
          title: "Motor Status & Performance Monitoring",
          description: "Track motor operational status, start/stop cycles, and performance indicators to monitor equipment health.",
          value_benefit: "Reduces motor failures by 50%, enables predictive maintenance, improves energy efficiency",
          scada_tags: ["Motor_Status", "Start_Stop_Cycles", "Fault_Codes", "Current_Draw", "Power_Factor"],
          maintenance_frequency: "Real-time monitoring with performance alerts"
        },
        {
          automation_type: "usage_based",
          title: "Operating Hours Maintenance",
          description: "Schedule maintenance based on actual motor operating hours and load cycles.",
          value_benefit: "Optimizes maintenance timing, reduces unnecessary maintenance by 40%, extends motor life",
          scada_tags: ["Operating_Hours", "Start_Stop_Cycles", "Load_Percentage", "Duty_Cycle"],
          maintenance_frequency: "Every 3,000 operating hours"
        },
        {
          automation_type: "condition_based",
          title: "Thermal & Insulation Monitoring",
          description: "Monitor motor temperature and insulation resistance to predict winding failures and overheating conditions.",
          value_benefit: "Prevents motor burnout, reduces replacement costs by 60%, maintains efficiency",
          scada_tags: ["Motor_Temperature", "Winding_Temperature", "Insulation_Resistance", "Ambient_Temperature"],
          maintenance_frequency: "Continuous monitoring with temperature alerts"
        }
      ]
    when /compressor/
      [
        {
          automation_type: "status_monitoring",
          title: "Compressor Status & Cycle Monitoring",
          description: "Monitor compressor operational status, start/stop cycles, and performance indicators to track equipment health.",
          value_benefit: "Reduces unplanned shutdowns by 55%, enables proactive maintenance, improves efficiency",
          scada_tags: ["Compressor_Status", "Start_Stop_Cycles", "Fault_Codes", "Load_Status", "Efficiency_Ratio"],
          maintenance_frequency: "Real-time monitoring with performance alerts"
        },
        {
          automation_type: "usage_based",
          title: "Runtime & Cycle-Based Maintenance",
          description: "Schedule maintenance based on actual compressor runtime and compression cycles.",
          value_benefit: "Optimizes maintenance intervals, reduces unnecessary maintenance by 30%, extends equipment life",
          scada_tags: ["Runtime_Hours", "Compression_Cycles", "Load_Percentage", "Operating_Mode"],
          maintenance_frequency: "Every 2,500 runtime hours"
        },
        {
          automation_type: "condition_based",
          title: "Pressure & Vibration Monitoring",
          description: "Monitor discharge pressure, vibration levels, and bearing temperatures to predict failures and efficiency loss.",
          value_benefit: "Prevents catastrophic failures, maintains optimal pressure, reduces energy costs by 25%",
          scada_tags: ["Discharge_Pressure", "Vibration_Levels", "Bearing_Temperature", "Pressure_Ratio", "Flow_Rate"],
          maintenance_frequency: "Continuous monitoring with threshold alerts"
        }
      ]
    else
      # Generic recommendations for other assets
      [
        {
          automation_type: "status_monitoring",
          title: "Equipment Status & Fault Monitoring",
          description: "Monitor equipment operational status, start/stop cycles, and fault codes to track equipment health and identify issues early.",
          value_benefit: "Reduces unplanned downtime by 50%, enables proactive maintenance scheduling, improves equipment reliability",
          scada_tags: ["Equipment_Status", "Start_Stop_Cycles", "Fault_Codes", "Alarm_Status", "Run_Time"],
          maintenance_frequency: "Real-time monitoring with immediate alerts"
        },
        {
          automation_type: "usage_based",
          title: "Runtime-Based Maintenance",
          description: "Schedule maintenance based on actual equipment runtime hours rather than calendar intervals.",
          value_benefit: "Optimizes maintenance intervals, reduces unnecessary maintenance by 30%, extends equipment life",
          scada_tags: ["Runtime_Hours", "Start_Stop_Cycles", "Load_Percentage", "Operating_Mode"],
          maintenance_frequency: "Every 2,000 runtime hours"
        },
        {
          automation_type: "condition_based",
          title: "Temperature & Vibration Monitoring",
          description: "Monitor temperature and vibration levels to predict component failures and performance degradation.",
          value_benefit: "Prevents component failures, reduces maintenance costs by 40%, maintains optimal performance",
          scada_tags: ["Temperature", "Vibration_Levels", "Pressure", "Speed_RPM", "Load_Indicator"],
          maintenance_frequency: "Continuous monitoring with threshold alerts"
        }
      ]
    end
  end
end
