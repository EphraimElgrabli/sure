import { Controller } from "@hotwired/stimulus"

export default class AttachmentUploadController extends Controller {
  static targets = ["fileInput", "submitButton", "fileName", "uploadText"]
  static values = {
    maxFiles: Number,
    maxSize: Number,
    tooManyFilesTemplate: { type: String, default: "Too many files (max {max})" },
    fileTooLargeTemplate: { type: String, default: "File too large (max {size}MB)" },
    uploadOneLabel: { type: String, default: "Upload 1 file" },
    uploadManyTemplate: { type: String, default: "Upload {number} files" },
    uploadLabel: { type: String, default: "Upload" }
  }

  connect() {
    this.updateSubmitButton()
  }

  triggerFileInput() {
    this.fileInputTarget.click()
  }

  updateSubmitButton() {
    const files = Array.from(this.fileInputTarget.files)
    const hasFiles = files.length > 0

    // Basic validation hints (server validates definitively)
    let isValid = hasFiles
    let errorMessage = ""

    if (hasFiles) {
      if (this.hasUploadTextTarget) this.uploadTextTarget.classList.add("hidden")
      if (this.hasFileNameTarget) {
        const filenames = files.map(f => f.name).join(", ")
        const textElement = this.fileNameTarget.querySelector("p")
        if (textElement) textElement.textContent = filenames
        this.fileNameTarget.classList.remove("hidden")
      }

      // Check file count
      if (files.length > this.maxFilesValue) {
        isValid = false
        errorMessage = this.tooManyFilesTemplateValue.replace("{max}", this.maxFilesValue)
      }

      // Check file sizes
      const oversizedFiles = files.filter(file => file.size > this.maxSizeValue)
      if (oversizedFiles.length > 0) {
        isValid = false
        errorMessage = this.fileTooLargeTemplateValue.replace("{size}", Math.round(this.maxSizeValue / 1024 / 1024))
      }
    } else {
      if (this.hasUploadTextTarget) this.uploadTextTarget.classList.remove("hidden")
      if (this.hasFileNameTarget) this.fileNameTarget.classList.add("hidden")
    }

    this.submitButtonTarget.disabled = !isValid

    if (hasFiles && isValid) {
      const count = files.length
      this.submitButtonTarget.textContent = count === 1
        ? this.uploadOneLabelValue
        : this.uploadManyTemplateValue.replace("{number}", count)
    } else if (errorMessage) {
      this.submitButtonTarget.textContent = errorMessage
    } else {
      this.submitButtonTarget.textContent = this.uploadLabelValue
    }
  }
}
