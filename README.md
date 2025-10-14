# MaintainX SCADA Advisor

A Rails 8 SPA that helps MaintainX customers understand which data from their SCADA systems can be used to automate maintenance processes like usage-based and condition-based maintenance.

## Features

- **AI-Powered Recommendations**: Uses ChatGPT API to generate automation recommendations for any manufacturing asset
- **Dynamic Asset Support**: Handles any type of manufacturing equipment (pumps, motors, compressors, etc.)
- **SCADA Tag Suggestions**: Provides specific tag names for systems like Ignition, Wonderware, etc.
- **Value Calculations**: Shows ROI and benefits for each automation recommendation
- **Modern UI**: Built with Tailwind CSS and Stimulus for a responsive, interactive experience

## Setup

1. **Clone and install dependencies**:
   ```bash
   git clone <repository-url>
   cd maintainx_scada_advisor
   bundle install
   ```

2. **Set up environment variables**:
   ```bash
   cp .env.example .env
   # Edit .env and add your OpenAI API key
   ```

3. **Set up the database**:
   ```bash
   rails db:create
   rails db:migrate
   rails db:seed  # Optional: adds sample data
   ```

4. **Start the development server**:
   ```bash
   bin/dev
   ```

5. **Visit the application**:
   Open http://localhost:3000 in your browser

## Usage

1. Enter the name of any manufacturing asset (e.g., "Centrifugal Pump", "Electric Motor", "Heat Exchanger")
2. Click "Get Automation Recommendations"
3. Review the AI-generated recommendations including:
   - Automation type (usage-based, condition-based, predictive, time-based)
   - Description and benefits
   - Required SCADA tags
   - Maintenance frequency

## API Endpoints

- `GET /api/recommendations?asset_name=<name>` - Get automation recommendations for an asset

## Technology Stack

- **Backend**: Rails 8 with Ruby 3.3+
- **Frontend**: Stimulus + Tailwind CSS
- **AI Integration**: OpenAI ChatGPT API
- **Database**: SQLite (development)
- **HTTP Client**: HTTParty

## Environment Variables

- `OPENAI_API_KEY` - Your OpenAI API key for ChatGPT integration

## Development

The application uses:
- **Stimulus controllers** for frontend interactivity
- **Tailwind CSS** for styling
- **HTTParty** for API calls to OpenAI
- **Rails 8** with modern defaults

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.