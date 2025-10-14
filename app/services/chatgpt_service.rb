class ChatgptService
  include HTTParty
  
  base_uri 'https://api.openai.com/v1'
  
  def initialize(api_key = nil)
    @api_key = api_key || ENV['OPENAI_API_KEY']
    
    @headers = {
      'Authorization' => "Bearer #{@api_key}",
      'Content-Type' => 'application/json'
    }
  end
  
  def get_automation_recommendations(asset_name)
    if @api_key.blank?
      raise StandardError, "OpenAI API key is not configured. Please set OPENAI_API_KEY in your environment variables."
    end
    
    prompt = build_automation_prompt(asset_name)
    
    response = self.class.post('/chat/completions', {
      headers: @headers,
      body: {
        model: 'gpt-4',
        messages: [
          {
            role: 'system',
            content: 'You are an expert in industrial maintenance automation and SCADA systems. Provide detailed, practical recommendations for maintenance automation based on asset types.'
          },
          {
            role: 'user',
            content: prompt
          }
        ],
        temperature: 0.7,
        max_tokens: 2000
      }.to_json
    })
    
    if response.success?
      parse_automation_response(response.parsed_response['choices'][0]['message']['content'])
    else
      error_message = response.parsed_response&.dig('error', 'message') || response.message
      raise StandardError, "Failed to get recommendations: #{error_message}"
    end
  end
  
  private
  
  def build_automation_prompt(asset_name)
    <<~PROMPT
      For a #{asset_name} in a manufacturing/industrial setting, provide 3-4 specific automation recommendations for MaintainX maintenance management system. 
      
      For each recommendation, provide:
      1. Automation type (MUST be one of: "status_monitoring", "usage_based", or "condition_based")
      2. Title (specific work order title, e.g., "1,000-Hour PM", "Bearing Temperature Alert")
      3. Description (detailed explanation of what specific automation to create and how it works)
      4. Value/Benefit (specific benefits like cost savings, downtime reduction, efficiency gains)
      5. SCADA Tags (5-8 realistic tag names that would exist in systems like Ignition, Wonderware, or similar)
      6. Maintenance Frequency (specific trigger points and intervals based on industry best practices)
      
      IMPORTANT: Use ONLY these three automation types with SPECIFIC details:
      
      - "status_monitoring": 
        * Monitor ONLY equipment online/offline status (Running/Stopped, On/Off)
        * Simple binary status monitoring for equipment availability
        * NO fault codes, alarms, or complex status monitoring
        * When equipment goes offline, set the Asset Status in MaintainX to "Offline"
        * Include descriptions like "Set Asset Status to Offline when equipment stops" or "Update Asset Status to Online when equipment starts"
      
      - "usage_based": 
        * Runtime hours, cycles, load percentage, operating time
        * Include SPECIFIC trigger points based on industry standards (e.g., "1,000 hours", "500 cycles")
        * Specify exact work order titles (e.g., "1,000-Hour PM", "500-Cycle Inspection")
        * Include what specific maintenance tasks to perform
      
      - "condition_based": 
        * Temperature, pressure, vibration thresholds, performance metrics, efficiency values
        * Include SPECIFIC threshold values (e.g., "Temperature > 85°C", "Vibration > 4.5 mm/s", "Pressure < 2.5 bar")
        * Monitor continuous analog values and compare against thresholds
        * Specify exact work order titles (e.g., "High Temperature Alert", "Vibration Threshold Exceeded", "Low Pressure Warning")
        * Include what specific actions to take when thresholds are exceeded
      
      Format the response as JSON with this structure:
      {
        "recommendations": [
          {
            "automation_type": "usage_based",
            "title": "1,000-Hour PM",
            "description": "Create automation to generate work order when pump runtime reaches 1,000 hours. Include tasks: oil change, bearing inspection, seal check, alignment verification.",
            "value_benefit": "Prevents bearing failures, reduces maintenance costs by 40%, extends pump life by 25%",
            "scada_tags": ["Runtime_Hours", "Pump_Status", "Start_Stop_Cycles", "Load_Percentage"],
            "maintenance_frequency": "Trigger work order at 1,000 runtime hours"
          }
        ]
      }
      
      Focus on practical, implementable automations that would provide real value in a manufacturing environment.
    PROMPT
  end
  
  def parse_automation_response(content)
    # Try to extract JSON from the response
    json_match = content.match(/\{.*\}/m)
    
    if json_match
      JSON.parse(json_match[0])
    else
      # Fallback: create a structured response from the text
      {
        recommendations: [
          {
            automation_type: "condition_based",
            title: "AI-Generated Recommendation",
            description: content,
            value_benefit: "Generated by AI - please review for accuracy",
            scada_tags: ["Tag_1", "Tag_2", "Tag_3"],
            maintenance_frequency: "As recommended by AI analysis"
          }
        ]
      }
    end
  rescue JSON::ParserError
    {
      error: "Failed to parse AI response",
      raw_content: content
    }
  end
end
