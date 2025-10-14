import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "submitBtn", "loading", "results", "error", "errorMessage"]

  async getRecommendations(event) {
    event.preventDefault()
    
    const assetName = this.inputTarget.value.trim()
    
    if (!assetName) {
      this.showError("Please enter an asset name")
      return
    }

    this.showLoading()
    this.hideError()
    this.hideResults()

    try {
      const response = await fetch(`/api/recommendations?asset_name=${encodeURIComponent(assetName)}`)
      const data = await response.json()

      if (!response.ok) {
        throw new Error(data.error || 'Failed to get recommendations')
      }

      this.showResults(data)
    } catch (error) {
      this.showError(error.message)
    } finally {
      this.hideLoading()
    }
  }

  showLoading() {
    this.loadingTarget.classList.remove('hidden')
    this.submitBtnTarget.disabled = true
    this.submitBtnTarget.textContent = 'Getting Recommendations...'
  }

  hideLoading() {
    this.loadingTarget.classList.add('hidden')
    this.submitBtnTarget.disabled = false
    this.submitBtnTarget.textContent = 'Get Automation Recommendations'
  }

  showResults(data) {
    this.resultsTarget.classList.remove('hidden')
    
    // Dispatch event to recommendations controller
    const event = new CustomEvent('recommendations:show', {
      detail: data,
      bubbles: true
    })
    this.resultsTarget.dispatchEvent(event)
  }

  hideResults() {
    this.resultsTarget.classList.add('hidden')
  }

  showError(message) {
    this.errorMessageTarget.textContent = message
    this.errorTarget.classList.remove('hidden')
  }

  hideError() {
    this.errorTarget.classList.add('hidden')
  }
}
