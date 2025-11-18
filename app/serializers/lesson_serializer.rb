class LessonSerializer
  include JSONAPI::Serializer
  attributes :id, :title, :content, :position, :created_at, :updated_at
end
