import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container"]

  connect() {
    this.element.addEventListener('recommendations:show', this.showRecommendations.bind(this))
  }

  showRecommendations(event) {
    const data = event.detail
    this.renderRecommendations(data)
  }

  renderRecommendations(data) {
    const container = this.containerTarget
    container.innerHTML = ''

    if (!data.recommendations || data.recommendations.length === 0) {
      container.innerHTML = `
        <div class="text-center py-12">
          <p class="text-gray-500 text-lg">No recommendations found for this asset.</p>
        </div>
      `
      return
    }

    // Show demo mode indicator if applicable
    if (data.demo_mode) {
      const demoBanner = document.createElement('div')
      demoBanner.className = 'bg-yellow-50 border-2 border-yellow-200 rounded-xl p-6 mb-8'
      demoBanner.innerHTML = `
        <div class="flex items-center">
          <svg class="w-6 h-6 text-yellow-600 mr-3" fill="none" stroke="currentColor" viewBox="0 0 24 24">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 9v2m0 4h.01m-6.938 4h13.856c1.54 0 2.502-1.667 1.732-2.5L13.732 4c-.77-.833-1.964-.833-2.732 0L3.732 16.5c-.77.833.192 2.5 1.732 2.5z"></path>
          </svg>
          <div>
            <h3 class="text-lg font-semibold text-yellow-800">Demo Mode</h3>
            <p class="text-yellow-700">Showing sample recommendations. To get AI-powered recommendations for your specific asset, please configure your OpenAI API key in the .env file.</p>
          </div>
        </div>
      `
      container.appendChild(demoBanner)
    }

    data.recommendations.forEach((rec, index) => {
      const card = this.createRecommendationCard(rec, index)
      container.appendChild(card)
    })
  }

  createRecommendationCard(recommendation, index) {
    const card = document.createElement('div')
    card.className = 'bg-white rounded-xl shadow-lg border border-gray-200 hover:shadow-xl transition-all duration-200'
    
    const automationTypeColor = this.getAutomationTypeColor(recommendation.automation_type)
    const automationTypeIcon = this.getAutomationTypeIcon(recommendation.automation_type)
    const scadaDataTypes = this.getScadaDataTypes(recommendation.scada_tags)
    
    card.innerHTML = `
      <!-- Accordion Header -->
      <div class="accordion-header cursor-pointer p-6 hover:bg-gray-50 transition-colors duration-200" data-accordion-target="header">
        <div class="flex items-center justify-between">
          <div class="flex items-center space-x-4">
            <div class="flex-shrink-0">
              ${automationTypeIcon}
            </div>
            <div class="flex-1">
              <div class="flex items-center space-x-3 mb-1">
                <span class="inline-flex items-center px-3 py-1 rounded-full text-sm font-medium ${automationTypeColor}">
                  ${this.formatAutomationType(recommendation.automation_type)}
                </span>
                <span class="text-gray-400">•</span>
                <h3 class="text-lg font-semibold text-gray-900">${recommendation.title}</h3>
              </div>
              <p class="text-sm text-gray-600">${scadaDataTypes}</p>
            </div>
          </div>
          <div class="flex-shrink-0">
            <svg class="w-5 h-5 text-gray-400 transform transition-transform duration-200 accordion-arrow" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7"></path>
            </svg>
          </div>
        </div>
      </div>

      <!-- Accordion Content -->
      <div class="accordion-content hidden border-t border-gray-100">
        <div class="p-6 space-y-6">
          <!-- Description -->
          <div>
            <h4 class="font-semibold text-gray-800 mb-2">Description</h4>
            <p class="text-gray-700 leading-relaxed">${recommendation.description}</p>
          </div>

          <!-- Value/Benefit -->
          <div class="bg-green-50 rounded-lg p-4 border border-green-200">
            <h4 class="font-semibold text-green-800 mb-2 flex items-center">
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1"></path>
              </svg>
              Value & Benefits
            </h4>
            <p class="text-green-700 text-sm leading-relaxed">${recommendation.value_benefit}</p>
          </div>

          <!-- Maintenance Frequency -->
          <div class="bg-blue-50 rounded-lg p-4 border border-blue-200">
            <h4 class="font-semibold text-blue-800 mb-2 flex items-center">
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
              </svg>
              Maintenance Frequency
            </h4>
            <p class="text-blue-700 text-sm leading-relaxed">${recommendation.maintenance_frequency}</p>
          </div>

          <!-- SCADA Tags -->
          <div>
            <h4 class="font-semibold text-gray-800 mb-3 flex items-center">
              <svg class="w-4 h-4 mr-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M7 7h.01M7 3h5c.512 0 1.024.195 1.414.586l7 7a2 2 0 010 2.828l-7 7a2 2 0 01-2.828 0l-7-7A1.994 1.994 0 013 12V7a4 4 0 014-4z"></path>
              </svg>
              Required SCADA Tags
            </h4>
            <div class="flex flex-wrap gap-2">
              ${this.renderScadaTags(recommendation.scada_tags)}
            </div>
          </div>
        </div>
      </div>
    `
    
    // Add click handler for accordion functionality
    const header = card.querySelector('.accordion-header')
    const content = card.querySelector('.accordion-content')
    const arrow = card.querySelector('.accordion-arrow')
    
    header.addEventListener('click', () => {
      const isOpen = !content.classList.contains('hidden')
      
      if (isOpen) {
        content.classList.add('hidden')
        arrow.style.transform = 'rotate(0deg)'
      } else {
        content.classList.remove('hidden')
        arrow.style.transform = 'rotate(180deg)'
      }
    })
    
    return card
  }

  getScadaDataTypes(tags) {
    if (!tags || tags.length === 0) {
      return 'No specific tags identified'
    }
    
    // Extract key data types from tag names
    const dataTypes = new Set()
    tags.forEach(tag => {
      const tagLower = tag.toLowerCase()
      if (tagLower.includes('temperature') || tagLower.includes('temp')) {
        dataTypes.add('Temperature')
      } else if (tagLower.includes('pressure')) {
        dataTypes.add('Pressure')
      } else if (tagLower.includes('vibration')) {
        dataTypes.add('Vibration')
      } else if (tagLower.includes('runtime') || tagLower.includes('hours')) {
        dataTypes.add('Runtime')
      } else if (tagLower.includes('status') || tagLower.includes('fault')) {
        dataTypes.add('Status')
      } else if (tagLower.includes('cycle') || tagLower.includes('count')) {
        dataTypes.add('Cycles')
      } else if (tagLower.includes('current') || tagLower.includes('voltage') || tagLower.includes('power')) {
        dataTypes.add('Electrical')
      } else if (tagLower.includes('flow') || tagLower.includes('level')) {
        dataTypes.add('Process')
      }
    })
    
    return Array.from(dataTypes).join(', ') || 'SCADA Data'
  }

  renderScadaTags(tags) {
    if (!tags || tags.length === 0) {
      return '<span class="text-gray-500 text-sm">No specific tags identified</span>'
    }
    
    return tags.map(tag => 
      `<span class="inline-flex items-center px-3 py-1 rounded-md text-xs font-medium bg-gray-100 text-gray-800 border border-gray-300 hover:bg-gray-200 transition-colors">
        ${tag}
      </span>`
    ).join('')
  }

  getAutomationTypeColor(type) {
    const colors = {
      'status_monitoring': 'bg-orange-100 text-orange-800',
      'usage_based': 'bg-blue-100 text-blue-800',
      'condition_based': 'bg-green-100 text-green-800',
      'predictive': 'bg-purple-100 text-purple-800',
      'time_based': 'bg-yellow-100 text-yellow-800'
    }
    return colors[type] || 'bg-gray-100 text-gray-800'
  }

  getAutomationTypeIcon(type) {
    const icons = {
      'status_monitoring': `
        <svg class="w-6 h-6 text-orange-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m5.618-4.016A11.955 11.955 0 0112 2.944a11.955 11.955 0 01-8.618 3.04A12.02 12.02 0 003 9c0 5.591 3.824 10.29 9 11.622 5.176-1.332 9-6.03 9-11.622 0-1.042-.133-2.052-.382-3.016z"></path>
        </svg>
      `,
      'usage_based': `
        <svg class="w-6 h-6 text-blue-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path>
        </svg>
      `,
      'condition_based': `
        <svg class="w-6 h-6 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12l2 2 4-4m6 2a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
      `,
      'predictive': `
        <svg class="w-6 h-6 text-purple-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 10V3L4 14h7v7l9-11h-7z"></path>
        </svg>
      `,
      'time_based': `
        <svg class="w-6 h-6 text-yellow-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8v4l3 3m6-3a9 9 0 11-18 0 9 9 0 0118 0z"></path>
        </svg>
      `
    }
    return icons[type] || `
      <svg class="w-6 h-6 text-gray-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v10a2 2 0 002 2h8a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path>
      </svg>
    `
  }

  formatAutomationType(type) {
    const types = {
      'status_monitoring': 'Status Monitoring',
      'usage_based': 'Usage-Based',
      'condition_based': 'Condition-Based',
      'predictive': 'Predictive',
      'time_based': 'Time-Based'
    }
    return types[type] || type.replace('_', ' ').replace(/\b\w/g, l => l.toUpperCase())
  }
}
