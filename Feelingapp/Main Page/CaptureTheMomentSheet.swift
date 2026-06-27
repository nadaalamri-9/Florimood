import SwiftUI
import UIKit

struct CaptureTheMomentSheet: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var moodStore: MoodStore

    let date: Date

    @State private var diaryText: String = ""
    @State private var selectedImage: UIImage? = nil

    @State private var showPicker = false
    @State private var showSourceDialog = false
    @State private var pickerSource: UIImagePickerController.SourceType = .camera


    var body: some View {
        NavigationStack {
            ScrollView(showsIndicators: false) {
                VStack(alignment: .leading, spacing: 18) {

                    Text("A Memory worth keeping")
                        .font(.system(size: 16, weight: .semibold))
                        .padding(.top, 4)

                    Button {
                        showSourceDialog = true
                    } label: {
                        ZStack {
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(Color.gray.opacity(0.12))

                            if let img = selectedImage {
                                Image(uiImage: img)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(height: 270)
                                    .clipped()
                                    .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
                            } else {
                                Image(systemName: "camera")
                                    .font(.system(size: 20, weight: .regular))
                                    .foregroundStyle(.secondary)
                            }
                        }
                        .frame(height: 270)
                    }
                    .buttonStyle(.plain)
                    .confirmationDialog("Add a photo", isPresented: $showSourceDialog, titleVisibility: .visible) {

                        Button("Take Photo") {
                            pickerSource = .camera
                            showPicker = true
                        }

                        Button("Choose from Library") {
                            pickerSource = .photoLibrary
                            showPicker = true
                        }

                        Button("Cancel", role: .cancel) {}
                    }

                    Text("What made today special?")
                        .font(.system(size: 16, weight: .semibold))
                        .padding(.top, 4)

                    ZStack(alignment: .topLeading) {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(Color.gray.opacity(0.35), lineWidth: 1)

                        if diaryText.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty {
                            Text("Dear diary...")
                                .foregroundStyle(.secondary)
                                .padding(.top, 12)
                                .padding(.leading, 12)
                        }

                        TextEditor(text: $diaryText)
                            .scrollContentBackground(.hidden)
                            .padding(.horizontal, 10)
                            .padding(.vertical, 8)
                            .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .topLeading)
                    }
                    .frame(height: 100)

                    HStack {
                        Spacer()
                        Button {
                            saveAndClose()
                        } label: {
                            Text("Save The Memory")
                                .font(.headline)
                                .foregroundColor(.gray)
                                .frame(width: 200, height: 44)
                                .background(Color.white)
                                .cornerRadius(16)
                                .shadow(color: .black.opacity(0.15), radius: 10, x: 0, y: 6)
                        }
                        Spacer()
                    }
                    .padding(.top, 40)

                    Spacer(minLength: 0)
                }
                .padding(.horizontal, 22)
                .padding(.top, 6)
                .padding(.bottom, 18)
            }
            .scrollDismissesKeyboard(.interactively)
            .contentShape(Rectangle())
            .onTapGesture { UIApplication.shared.endEditing() }

            .sheet(isPresented: $showPicker) {
                CameraPicker(image: $selectedImage, sourceType: pickerSource)
            }
            .onAppear {
                diaryText = moodStore.diary(for: date)
                selectedImage = moodStore.image(for: date)
            }
            .navigationTitle("Capture the moment")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarLeading) {
                    Button { dismiss() } label: {
                        Image(systemName: "xmark")
                            .font(.system(size: 16, weight: .bold))
                    }
                }
            }
        }
    }

    private func saveAndClose() {
        moodStore.setDiary(diaryText, for: date)
        moodStore.setImage(selectedImage, for: date)
        dismiss()
    }
}

// Hide Keyboard helper
extension UIApplication {
    func endEditing() {
        sendAction(#selector(UIResponder.resignFirstResponder), to: nil, from: nil, for: nil)
    }
}
