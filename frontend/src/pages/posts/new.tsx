import { useState } from "react";
import { useRouter } from "next/router";
import { useAuth } from "../../contexts/AuthContext";
import ProtectedRoute from "../../components/ProtectedRoute";

function NewPostContent() {
  const [content, setContent] = useState("");
  const [imageFile, setImageFile] = useState<File | null>(null);
  const [imagePreview, setImagePreview] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);
  const router = useRouter();
  const { token } = useAuth();

  function handleImageChange(e: React.ChangeEvent<HTMLInputElement>) {
  const file = e.target.files?.[0];
  if (file) {
    setImageFile(file);
    setImagePreview(URL.createObjectURL(file));
  }
}

async function handleSubmit(e: React.FormEvent) {
  e.preventDefault();
  if (!content.trim()) return;
  setIsSubmitting(true);

  try {
    let imagePath: string | undefined;

    if (imageFile) {
      // Get presigned URL
      const presignedResponse = await fetch("http://localhost:3000/s3/presigned-url", {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Authorization: `Bearer ${token}`,
        },
        body: JSON.stringify({
          fileExtension: imageFile.name.split('.').pop(),
          contentType: imageFile.type,
        }),
      });

      const { uploadUrl, imagePath: returnedPath } = await presignedResponse.json();

      // Upload file to S3
      const uploadResponse = await fetch(uploadUrl, {
        method: "PUT",
        headers: { "Content-Type": imageFile.type },
        body: imageFile,
      });

      if (!uploadResponse.ok) throw new Error("Failed to upload image");

      imagePath = returnedPath;
    }

    // Create post
    const response = await fetch("http://localhost:3000/posts", {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${token}`,
      },
      body: JSON.stringify({ content, imagePath }),
    });

    if (response.ok) router.push("/");
    else throw new Error("Error creating post");
  } catch (err) {
    alert((err as Error).message);
  } finally {
    setIsSubmitting(false);
  }
}
}

export default function NewPost() {
  return (
    <ProtectedRoute>
      <NewPostContent />
    </ProtectedRoute>
  );
}
